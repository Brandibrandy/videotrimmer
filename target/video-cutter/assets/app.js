(function () {
    'use strict';

    const app = document.getElementById('video-cutter-app');
    if (!app) return;

    const contextPath = app.getAttribute('data-context-path') || '';
    const fileInput = document.getElementById('video-input');
    const uploadArea = document.getElementById('upload-area');
    const chooseButton = document.getElementById('choose-video');
    const workspace = document.getElementById('video-workspace');
    const videoPlayer = document.getElementById('video-player');
    const videoDetails = document.getElementById('video-details');
    const previewNote = document.getElementById('preview-note');
    const startRange = document.getElementById('start-range');
    const endRange = document.getElementById('end-range');
    const startTime = document.getElementById('start-time');
    const endTime = document.getElementById('end-time');
    const trimButton = document.getElementById('trim-button');
    const downloadButton = document.getElementById('download-button');
    const clearButton = document.getElementById('clear-button');
    const loadingOverlay = document.getElementById('loading-overlay');
    const loadingMessage = document.getElementById('loading-message');
    const uploadProgressContainer = document.getElementById('upload-progress-container');
    const uploadProgress = document.getElementById('upload-progress');
    const uploadProgressLabel = document.getElementById('upload-progress-label');
    const toastContainer = document.getElementById('toast-container');
    const filmstripCanvas = document.getElementById('video-timeline');
    const filmstripContext = filmstripCanvas.getContext('2d');
    const filmstripStatus = document.getElementById('filmstrip-status');
    const filmstripEndTime = document.getElementById('filmstrip-end-time');
    const filmstripFrameCount = 12;
    const allowedExtensions = ['mp4', 'mov', 'avi', 'mkv', 'webm', 'flv', 'wmv', 'm4v', 'mpg', 'mpeg'];
    const maxFileSize = 2_000_000_000;
    const minimumClipLength = 1;

    let videoInfo = null;
    let videoObjectUrl = null;
    let filmstripImage = null;
    let filmstripObjectUrl = null;
    let filmstripDragSource = null;
    let previewEndTime = null;
    let previewErrorShown = false;
    let autoPreviewStarting = false;
    let autoPreviewBlocked = false;
    let autoPreviewPending = false;
    let videoFrameCallbackId = null;

    function showToast(message, type) {
        const toast = document.createElement('div');
        const messageNode = document.createElement('span');
        const closeButton = document.createElement('button');
        const toastType = type === 'success' || type === 'warning' ? type : 'error';

        toast.className = 'toast toast-' + toastType;
        toast.setAttribute('role', toastType === 'error' ? 'alert' : 'status');
        messageNode.className = 'toast-message';
        messageNode.textContent = message;
        closeButton.className = 'toast-close';
        closeButton.type = 'button';
        closeButton.setAttribute('aria-label', 'Dismiss notification');
        closeButton.textContent = '×';
        closeButton.addEventListener('click', function () {
            removeToast(toast);
        });

        toast.appendChild(messageNode);
        toast.appendChild(closeButton);
        toastContainer.appendChild(toast);
        toast.dismissTimer = window.setTimeout(function () {
            removeToast(toast);
        }, 6500);
    }

    function removeToast(toast) {
        window.clearTimeout(toast.dismissTimer);
        toast.remove();
    }

    async function requestJson(url, options) {
        let response;
        try {
            response = await fetch(url, options);
        } catch (error) {
            throw new Error('Could not connect to the video service. Check that the server is running and try again.');
        }

        let result;
        try {
            result = await response.json();
        } catch (error) {
            throw new Error('The server could not complete this request. Please try again.');
        }

        if (!response.ok || !result || result.success === false) {
            const fallback = response.status === 413
                ? 'The file is too large. Choose a video up to 2 GB.'
                : 'The request could not be completed. Please try again.';
            throw new Error(result && result.error ? result.error : fallback);
        }
        return result;
    }

    function setLoading(isLoading, message) {
        loadingMessage.textContent = message || 'Working on your video…';
        loadingOverlay.hidden = !isLoading;
        if (!isLoading) {
            uploadProgressContainer.hidden = true;
            uploadProgress.value = 0;
        }
        chooseButton.disabled = isLoading;
        const selectedDuration = parseTimeInput(endTime.value) - parseTimeInput(startTime.value);
        trimButton.disabled = isLoading || !videoInfo ||
            !Number.isFinite(selectedDuration) || selectedDuration < minimumClipLength;
        clearButton.disabled = isLoading || !videoInfo;
    }

    function uploadVideo(formData, fileSize) {
        return new Promise(function (resolve, reject) {
            const request = new XMLHttpRequest();
            request.open('POST', contextPath + '/api/upload');
            request.upload.addEventListener('progress', function (event) {
                if (!event.lengthComputable || event.total === 0) return;
                const percent = Math.min(100, Math.round(event.loaded / event.total * 100));
                uploadProgress.value = percent;
                uploadProgressLabel.textContent =
                    percent + '% · ' + formatFileSize(Math.min(event.loaded, fileSize)) +
                    ' of ' + formatFileSize(fileSize);
                uploadProgressContainer.hidden = false;
                loadingMessage.textContent = percent === 100
                    ? 'Upload complete. Checking your video…'
                    : 'Uploading video…';
            });
            request.addEventListener('load', function () {
                let result;
                try {
                    result = JSON.parse(request.responseText);
                } catch (error) {
                    reject(new Error(request.status === 413
                        ? 'The file is too large. Choose a video up to 2 GB.'
                        : 'The server could not complete this request. Please try again.'));
                    return;
                }
                if (request.status < 200 || request.status >= 300 || !result || result.success === false) {
                    reject(new Error(result && result.error
                        ? result.error
                        : request.status === 413
                            ? 'The file is too large. Choose a video up to 2 GB.'
                            : 'The request could not be completed. Please try again.'));
                    return;
                }
                resolve(result);
            });
            request.addEventListener('error', function () {
                reject(new Error('Could not connect to the video service. Check that the server is running and try again.'));
            });
            request.addEventListener('abort', function () {
                reject(new Error('The upload was interrupted. Please choose the video again and retry.'));
            });
            uploadProgress.value = 0;
            uploadProgressLabel.textContent = '0%';
            uploadProgressContainer.hidden = false;
            request.send(formData);
        });
    }

    function formatDuration(seconds) {
        const value = Number(seconds);
        const safeSeconds = Math.floor(Number.isFinite(value) ? Math.max(0, value) : 0);
        const hours = Math.floor(safeSeconds / 3600);
        const minutes = Math.floor((safeSeconds % 3600) / 60);
        const remainder = safeSeconds % 60;
        const twoDigits = function (value) {
            return String(value).padStart(2, '0');
        };
        const secondsText = twoDigits(remainder);
        if (hours > 0) {
            return twoDigits(hours) + ':' + twoDigits(minutes) + ':' + secondsText;
        }
        return twoDigits(minutes) + ':' + secondsText;
    }

    function formatTimeInput(seconds) {
        const value = Number(seconds);
        const wholeSeconds = Math.floor(Number.isFinite(value) ? Math.max(0, value) : 0);
        const hours = Math.floor(wholeSeconds / 3600);
        const minutes = Math.floor((wholeSeconds % 3600) / 60);
        const remainder = wholeSeconds % 60;
        const twoDigits = function (part) {
            return String(part).padStart(2, '0');
        };
        const secondsText = twoDigits(remainder);
        if (hours > 0) return twoDigits(hours) + ':' + twoDigits(minutes) + ':' + secondsText;
        if (minutes > 0) return twoDigits(minutes) + ':' + secondsText;
        return String(remainder);
    }

    function parseTimeInput(value) {
        const text = String(value).trim();
        if (!text) return NaN;
        if (text.indexOf(':') === -1) {
            if (!/^\d+$/.test(text)) return NaN;
            const seconds = Number(text);
            return Number.isInteger(seconds) && seconds >= 0 ? seconds : NaN;
        }

        const parts = text.split(':');
        if ((parts.length !== 2 && parts.length !== 3) || parts.some(function (part) {
            return !/^\d+$/.test(part.trim());
        })) {
            return NaN;
        }

        const seconds = Number(parts[parts.length - 1]);
        const minutes = Number(parts[parts.length - 2]);
        if (!Number.isInteger(seconds) || seconds < 0 || seconds >= 60 ||
            !Number.isInteger(minutes) || minutes < 0) {
            return NaN;
        }
        if (parts.length === 2) return minutes * 60 + seconds;

        const hours = Number(parts[0]);
        if (!Number.isInteger(hours) || hours < 0 || minutes >= 60) return NaN;
        return hours * 3600 + minutes * 60 + seconds;
    }

    function formatFileSize(bytes) {
        const size = Number(bytes) || 0;
        if (size >= 1024 * 1024 * 1024) return (size / (1024 * 1024 * 1024)).toFixed(2) + ' GB';
        if (size >= 1024 * 1024) return (size / (1024 * 1024)).toFixed(2) + ' MB';
        if (size >= 1024) return (size / 1024).toFixed(1) + ' KB';
        return size + ' B';
    }

    function addDetail(label, value) {
        const card = document.createElement('div');
        const labelNode = document.createElement('span');
        const valueNode = document.createElement('span');
        card.className = 'detail-card';
        labelNode.className = 'detail-label';
        labelNode.textContent = label;
        valueNode.className = 'detail-value';
        valueNode.textContent = value || 'Not available';
        card.appendChild(labelNode);
        card.appendChild(valueNode);
        videoDetails.appendChild(card);
    }

    function showVideoDetails(info) {
        videoDetails.replaceChildren();
        addDetail('File name', info.fileName);
        addDetail('Duration', formatDuration(info.duration));
        addDetail('Resolution', info.width && info.height ? info.width + ' × ' + info.height : '');
        addDetail('File size', formatFileSize(info.fileSize));
        addDetail('Format', String(info.format || '').toUpperCase());
        addDetail('Video codec', info.videoCodec || '');
    }

    function syncSelection(source) {
        if (!videoInfo) return;

        const duration = Math.floor(Number(videoInfo.duration));
        const requiredGap = Math.min(minimumClipLength, duration);
        let start = parseTimeInput(startTime.value);
        let end = parseTimeInput(endTime.value);

        if (!Number.isFinite(start)) start = 0;
        if (!Number.isFinite(end)) end = duration;
        start = Math.min(Math.max(0, start), duration);
        end = Math.min(Math.max(0, end), duration);

        if (source === 'start' && start > end - requiredGap) start = Math.max(0, end - requiredGap);
        if (source === 'end' && end < start + requiredGap) end = Math.min(duration, start + requiredGap);
        if (end < start + requiredGap) {
            start = 0;
            end = duration;
        }

        start = Math.round(start);
        end = Math.round(end);
        startRange.value = String(start);
        endRange.value = String(end);
        startTime.value = formatTimeInput(start);
        endTime.value = formatTimeInput(end);

        const selectedDuration = Math.max(0, end - start);
        document.getElementById('selection-duration').textContent =
            formatDuration(selectedDuration) + ' selected';
        trimButton.disabled = selectedDuration < minimumClipLength;
        if (previewEndTime !== null) {
            previewEndTime = end;
            if (videoPlayer.readyState > 0 &&
                (videoPlayer.currentTime < start || videoPlayer.currentTime >= end)) {
                videoPlayer.currentTime = start;
            }
            watchPlaybackBoundary();
        }
        renderFilmstrip();
        if (source !== 'initialize') autoPreviewSelection();
    }

    function initializeSelection(info) {
        const duration = Math.floor(Number(info.duration));
        filmstripEndTime.textContent = formatDuration(duration);
        startRange.max = String(Math.max(0, duration - minimumClipLength));
        endRange.min = String(Math.min(minimumClipLength, duration));
        endRange.max = String(duration);
        startTime.value = formatTimeInput(0);
        endTime.value = formatTimeInput(duration);
        startRange.value = '0';
        endRange.value = String(duration);
        syncSelection('initialize');
    }

    function renderFilmstrip() {
        const width = filmstripCanvas.clientWidth;
        const height = filmstripCanvas.clientHeight;
        if (!filmstripImage || !videoInfo || width === 0 || height === 0) return;

        const pixelRatio = window.devicePixelRatio || 1;
        filmstripCanvas.width = Math.round(width * pixelRatio);
        filmstripCanvas.height = Math.round(height * pixelRatio);
        filmstripContext.setTransform(pixelRatio, 0, 0, pixelRatio, 0, 0);
        filmstripContext.clearRect(0, 0, width, height);

        const visibleFrames = Math.min(filmstripFrameCount, Math.max(2, Math.floor(width / 110)));
        const sourceFrameWidth = filmstripImage.naturalWidth / filmstripFrameCount;
        const sourceFrameHeight = filmstripImage.naturalHeight;
        const frameWidth = width / visibleFrames;
        const frameHeight = Math.min(height - 8, frameWidth * sourceFrameHeight / sourceFrameWidth);
        const frameY = (height - frameHeight) / 2;
        for (let i = 0; i < visibleFrames; i++) {
            const sourceIndex = Math.round(i * (filmstripFrameCount - 1) / (visibleFrames - 1));
            filmstripContext.drawImage(
                filmstripImage,
                sourceIndex * sourceFrameWidth,
                0,
                sourceFrameWidth,
                sourceFrameHeight,
                i * frameWidth,
                frameY,
                frameWidth,
                frameHeight
            );
        }

        const duration = Number(videoInfo.duration);
        const startX = parseTimeInput(startTime.value) / duration * width;
        const endX = parseTimeInput(endTime.value) / duration * width;
        filmstripContext.fillStyle = 'rgba(27, 39, 35, 0.58)';
        filmstripContext.fillRect(0, 0, startX, height);
        filmstripContext.fillRect(endX, 0, width - endX, height);
        filmstripContext.fillStyle = 'rgba(15, 118, 110, 0.12)';
        filmstripContext.fillRect(startX, 0, endX - startX, height);

        [startX, endX].forEach(function (x) {
            filmstripContext.fillStyle = '#0f766e';
            filmstripContext.fillRect(x - 1.5, 0, 3, height);
            filmstripContext.fillRect(Math.max(2, Math.min(width - 14, x - 6)), height / 2 - 15, 12, 30);
        });

        if (!videoPlayer.paused && Number.isFinite(videoPlayer.currentTime)) {
            const playheadX = videoPlayer.currentTime / duration * width;
            filmstripContext.fillStyle = '#b45309';
            filmstripContext.fillRect(playheadX - 1, 0, 2, height);
        }
    }

    function clearFilmstrip() {
        filmstripImage = null;
        if (filmstripObjectUrl) {
            URL.revokeObjectURL(filmstripObjectUrl);
            filmstripObjectUrl = null;
        }
        filmstripContext.setTransform(1, 0, 0, 1, 0, 0);
        filmstripContext.clearRect(0, 0, filmstripCanvas.width, filmstripCanvas.height);
        filmstripStatus.textContent = '';
        filmstripStatus.hidden = true;
    }

    async function loadFilmstrip() {
        clearFilmstrip();
        filmstripStatus.textContent = 'Preparing video preview frames…';
        filmstripStatus.hidden = false;
        try {
            const response = await fetch(contextPath + '/api/filmstrip');
            if (!response.ok) throw new Error('filmstrip unavailable');
            const imageUrl = URL.createObjectURL(await response.blob());
            const image = new Image();
            await new Promise(function (resolve, reject) {
                image.onload = resolve;
                image.onerror = reject;
                image.src = imageUrl;
            });
            filmstripObjectUrl = imageUrl;
            filmstripImage = image;
            filmstripStatus.hidden = true;
            renderFilmstrip();
        } catch (error) {
            filmstripStatus.textContent =
                'Video preview frames are unavailable. You can still set the range with the sliders below.';
        }
    }

    function clearVideoPreview() {
        stopSelectionPreview();
        videoPlayer.pause();
        videoPlayer.removeAttribute('src');
        videoPlayer.load();
        if (videoObjectUrl) {
            URL.revokeObjectURL(videoObjectUrl);
            videoObjectUrl = null;
        }
    }

    function showPreviewUnavailable() {
        if (previewErrorShown) return;
        previewErrorShown = true;
        const message = 'Your browser cannot preview this format. You can still set the time range and extract the clip.';
        previewNote.textContent = message;
        previewNote.hidden = false;
        showToast(message, 'warning');
    }

    function setupVideoPreview(file) {
        clearVideoPreview();
        previewErrorShown = false;
        previewNote.hidden = true;
        videoObjectUrl = URL.createObjectURL(file);
        videoPlayer.src = videoObjectUrl;
        videoPlayer.onerror = showPreviewUnavailable;
        autoPreviewBlocked = false;
    }

    async function handleFile(file) {
        if (!file) return;
        const extension = file.name.includes('.') ? file.name.split('.').pop().toLowerCase() : '';
        if (allowedExtensions.indexOf(extension) === -1) {
            showToast('This video format is not supported. Choose one of the formats listed below the upload area.', 'error');
            return;
        }
        if (file.size > maxFileSize) {
            showToast('This file is larger than 2 GB. Choose a smaller video and try again.', 'error');
            return;
        }
        if (file.size === 0) {
            showToast('This file is empty. Choose a video with content and try again.', 'error');
            return;
        }

        setLoading(true, 'Uploading video…');
        try {
            const formData = new FormData();
            formData.append('videoFile', file);
            const result = await uploadVideo(formData, file.size);
            if (!result.data || !Number.isFinite(Number(result.data.duration)) || Number(result.data.duration) <= 0) {
                throw new Error('We could not read this video. Check that it is a valid, uncorrupted video file.');
            }

            videoInfo = result.data;
            document.getElementById('file-summary').textContent =
                videoInfo.fileName + ' · ' + formatDuration(videoInfo.duration);
            showVideoDetails(videoInfo);
            initializeSelection(videoInfo);
            setupVideoPreview(file);
            workspace.hidden = false;
            downloadButton.hidden = true;
            loadFilmstrip();
            showToast('Video is ready. Set your start and end points.', 'success');
        } catch (error) {
            showToast(error.message || 'We could not upload this video. Please try again.', 'error');
        } finally {
            setLoading(false);
            fileInput.value = '';
        }
    }

    async function trimVideo() {
        if (!videoInfo) {
            showToast('Choose a video before extracting a clip.', 'error');
            return;
        }

        const start = parseTimeInput(startTime.value);
        const end = parseTimeInput(endTime.value);
        if (!Number.isFinite(start) || !Number.isFinite(end) ||
            start < 0 || end > Number(videoInfo.duration) || end - start < minimumClipLength) {
            showToast('Choose a valid range of at least 1 second.', 'error');
            return;
        }

        stopSelectionPreview();
        setLoading(true, 'Extracting your clip…');
        try {
            const formData = new FormData();
            formData.append('startTime', String(start));
            formData.append('endTime', String(end));
            await requestJson(contextPath + '/api/trim', {
                method: 'POST',
                body: formData
            });
            downloadButton.hidden = false;
            showToast('Your clip is ready to download.', 'success');
        } catch (error) {
            showToast(error.message || 'We could not extract this clip. Check the selected range and try again.', 'error');
        } finally {
            setLoading(false);
        }
    }

    async function clearSession() {
        if (!videoInfo) return;
        setLoading(true, 'Clearing this session…');
        try {
            await requestJson(contextPath + '/api/clear', { method: 'POST' });
            clearVideoPreview();
            clearFilmstrip();
            videoInfo = null;
            previewEndTime = null;
            workspace.hidden = true;
            videoDetails.replaceChildren();
            downloadButton.hidden = true;
            showToast('Session cleared. Your uploaded and trimmed files were removed.', 'success');
        } catch (error) {
            showToast(error.message || 'We could not clear this session. Please try again.', 'error');
        } finally {
            setLoading(false);
        }
    }

    chooseButton.addEventListener('click', function () {
        fileInput.click();
    });
    fileInput.addEventListener('change', function () {
        if (fileInput.files.length > 0) handleFile(fileInput.files[0]);
    });
    uploadArea.addEventListener('dragover', function (event) {
        event.preventDefault();
        uploadArea.classList.add('is-dragging');
    });
    uploadArea.addEventListener('dragleave', function (event) {
        if (!uploadArea.contains(event.relatedTarget)) uploadArea.classList.remove('is-dragging');
    });
    uploadArea.addEventListener('drop', function (event) {
        event.preventDefault();
        uploadArea.classList.remove('is-dragging');
        if (event.dataTransfer.files.length > 0) handleFile(event.dataTransfer.files[0]);
    });

    startRange.addEventListener('input', function () {
        startTime.value = startRange.value;
        syncSelection('start');
    });
    endRange.addEventListener('input', function () {
        endTime.value = endRange.value;
        syncSelection('end');
    });
    startTime.addEventListener('change', function () {
        if (!Number.isFinite(parseTimeInput(startTime.value))) {
            showToast('Enter whole seconds, MM:SS, or HH:MM:SS.', 'error');
            startTime.value = formatTimeInput(startRange.value);
            return;
        }
        syncSelection('start');
    });
    endTime.addEventListener('change', function () {
        if (!Number.isFinite(parseTimeInput(endTime.value))) {
            showToast('Enter whole seconds, MM:SS, or HH:MM:SS.', 'error');
            endTime.value = formatTimeInput(endRange.value);
            return;
        }
        syncSelection('end');
    });
    filmstripCanvas.addEventListener('pointerdown', function (event) {
        if (!filmstripImage || !videoInfo || event.button > 0) return;
        event.preventDefault();
        const bounds = filmstripCanvas.getBoundingClientRect();
        const ratio = Math.max(0, Math.min(1, (event.clientX - bounds.left) / bounds.width));
        const time = ratio * Number(videoInfo.duration);
        const start = parseTimeInput(startTime.value);
        const end = parseTimeInput(endTime.value);
        filmstripDragSource = Math.abs(time - start) <= Math.abs(time - end) ? 'start' : 'end';
        filmstripCanvas.setPointerCapture(event.pointerId);
        updateFilmstripSelection(event, bounds);
    });
    filmstripCanvas.addEventListener('pointermove', function (event) {
        if (filmstripDragSource) updateFilmstripSelection(event, filmstripCanvas.getBoundingClientRect());
    });
    filmstripCanvas.addEventListener('pointerup', function () {
        filmstripDragSource = null;
    });
    filmstripCanvas.addEventListener('pointercancel', function () {
        filmstripDragSource = null;
    });
    trimButton.addEventListener('click', trimVideo);
    clearButton.addEventListener('click', clearSession);
    downloadButton.addEventListener('click', function () {
        window.location.href = contextPath + '/api/download';
    });
    async function autoPreviewSelection() {
        if (!videoInfo || !videoPlayer.paused || autoPreviewStarting) return;
        if (videoPlayer.error) {
            showPreviewUnavailable();
            return;
        }
        const start = parseTimeInput(startTime.value);
        const end = parseTimeInput(endTime.value);
        if (!Number.isFinite(start) || !Number.isFinite(end) || end - start < minimumClipLength) return;
        if (videoPlayer.readyState === 0) {
            autoPreviewPending = true;
            return;
        }

        autoPreviewPending = false;
        autoPreviewStarting = true;
        videoPlayer.currentTime = start;
        try {
            await videoPlayer.play();
            autoPreviewBlocked = false;
        } catch (error) {
            if (!autoPreviewBlocked) {
                showToast('Your browser blocked automatic playback. Use Play in the video player to preview the selected range.', 'warning');
                autoPreviewBlocked = true;
            }
        } finally {
            autoPreviewStarting = false;
        }
    }

    videoPlayer.addEventListener('play', function () {
        if (!videoInfo) return;
        const start = parseTimeInput(startTime.value);
        const end = parseTimeInput(endTime.value);
        if (!Number.isFinite(start) || !Number.isFinite(end) || end - start < minimumClipLength) {
            videoPlayer.pause();
            return;
        }
        previewEndTime = end;
        if (videoPlayer.readyState > 0 &&
            (videoPlayer.currentTime < start || videoPlayer.currentTime >= end)) {
            videoPlayer.currentTime = start;
        }
    });
    videoPlayer.addEventListener('loadedmetadata', function () {
        if (previewEndTime !== null && !videoPlayer.paused && videoInfo) {
            const start = parseTimeInput(startTime.value);
            const end = parseTimeInput(endTime.value);
            if (videoPlayer.currentTime < start || videoPlayer.currentTime >= end) {
                videoPlayer.currentTime = start;
            }
        } else if (autoPreviewPending) {
            autoPreviewSelection();
        }
    });
    videoPlayer.addEventListener('timeupdate', function () {
        renderFilmstrip();
        if (typeof videoPlayer.requestVideoFrameCallback !== 'function' &&
            previewEndTime !== null && videoPlayer.currentTime >= previewEndTime) {
            stopSelectionPreview();
        }
    });
    videoPlayer.addEventListener('play', renderFilmstrip);
    videoPlayer.addEventListener('pause', function () {
        renderFilmstrip();
        if (previewEndTime !== null) stopSelectionPreview();
    });
    videoPlayer.addEventListener('seeking', function () {
        if (previewEndTime === null || videoPlayer.paused || !videoInfo) return;
        const start = parseTimeInput(startTime.value);
        const end = parseTimeInput(endTime.value);
        if (videoPlayer.currentTime < start || videoPlayer.currentTime >= end) {
            videoPlayer.currentTime = start;
        }
    });
    window.addEventListener('resize', renderFilmstrip);
    window.addEventListener('unhandledrejection', function () {
        showToast('Something unexpected happened. Please retry the action or reload the page.', 'error');
    });

    function updateFilmstripSelection(event, bounds) {
        const ratio = Math.max(0, Math.min(1, (event.clientX - bounds.left) / bounds.width));
        const time = Math.round(ratio * Math.floor(Number(videoInfo.duration)));
        if (filmstripDragSource === 'start') {
            startTime.value = String(time);
            syncSelection('start');
        } else {
            endTime.value = String(time);
            syncSelection('end');
        }
    }

    function stopSelectionPreview() {
        previewEndTime = null;
        if (!videoPlayer.paused) videoPlayer.pause();
    }

    function watchPlaybackBoundary() {
        if (previewEndTime === null || videoPlayer.paused || videoFrameCallbackId !== null) return;
        if (typeof videoPlayer.requestVideoFrameCallback !== 'function') return;

        videoFrameCallbackId = videoPlayer.requestVideoFrameCallback(function (now, metadata) {
            videoFrameCallbackId = null;
            if (previewEndTime === null || videoPlayer.paused) return;
            const frameTime = metadata && Number.isFinite(metadata.mediaTime)
                ? metadata.mediaTime
                : videoPlayer.currentTime;
            if (frameTime >= previewEndTime) {
                stopSelectionPreview();
                return;
            }
            watchPlaybackBoundary();
        });
    }
}());
