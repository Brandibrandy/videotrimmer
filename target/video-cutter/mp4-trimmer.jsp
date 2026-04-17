<!DOCTYPE html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MP4 Video Cutter</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; }
        .container { max-width: 1400px; margin: 0 auto; padding: 20px; }
        .header { text-align: center; padding: 30px; background: rgba(255,255,255,0.95); border-radius: 20px; margin-bottom: 30px; }
        .upload-area { background: rgba(255,255,255,0.95); border-radius: 20px; padding: 40px; text-align: center; border: 3px dashed #667eea; cursor: pointer; margin-bottom: 30px; }
        .upload-area:hover { border-color: #764ba2; }
        .upload-btn { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 12px 30px; border: none; border-radius: 25px; cursor: pointer; font-size: 16px; }
        .info-panel, .video-container, .timeline-container { background: rgba(255,255,255,0.95); border-radius: 20px; padding: 25px; margin-bottom: 30px; display: none; }
        .info-panel.show, .video-container.show, .timeline-container.show { display: block; }
        .info-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 20px; }
        .info-card { background: #f8f9fa; padding: 15px; border-radius: 10px; text-align: center; }
        video { width: 100%; max-height: 500px; border-radius: 10px; background: black; }
        .player-controls, .trim-actions { display: flex; justify-content: center; gap: 15px; margin-top: 20px; flex-wrap: wrap; }
        .control-btn, .trim-btn { padding: 10px 20px; background: #667eea; color: white; border: none; border-radius: 8px; cursor: pointer; }
        .timeline { background: #e0e0e0; height: 60px; border-radius: 10px; position: relative; cursor: pointer; margin: 30px 0; }
        .timeline-progress { background: linear-gradient(90deg, #667eea, #764ba2); height: 100%; width: 0%; }
        .timeline-handle { position: absolute; top: -10px; width: 20px; height: 80px; border-radius: 10px; cursor: ew-resize; z-index: 10; }
        .timeline-handle.start { left: 0%; background: #4caf50; }
        .timeline-handle.end { right: 0%; background: #f44336; }
        .time-inputs { display: flex; gap: 20px; justify-content: center; margin: 20px 0; flex-wrap: wrap; }
        .time-input-group input { padding: 10px; border: 2px solid #e0e0e0; border-radius: 8px; width: 150px; }
        .status { position: fixed; bottom: 20px; right: 20px; padding: 15px 25px; border-radius: 10px; color: white; display: none; z-index: 1000; }
        .status.success { background: #4caf50; }
        .status.error { background: #f44336; }
        .loading-overlay { position: fixed; top: 0; left: 0; right: 0; bottom: 0; background: rgba(0,0,0,0.8); display: none; justify-content: center; align-items: center; z-index: 2000; }
        .loading-overlay.show { display: flex; }
        .spinner { width: 50px; height: 50px; border: 4px solid #f3f3f3; border-top: 4px solid #667eea; border-radius: 50%; animation: spin 1s linear infinite; }
        @keyframes spin { 0% { transform: rotate(0deg); } 100% { transform: rotate(360deg); } }
        .footer { text-align: center; padding: 20px; background: rgba(255,255,255,0.95); border-radius: 20px; margin-top: 30px; }
        @media (max-width: 768px) { .info-grid { grid-template-columns: repeat(2, 1fr); } }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🎬 MP4 Video Cutter</h1>
            <p>Trim and cut MP4 videos online - Free & No Watermark</p>
        </div>
        
        <div class="upload-area" id="uploadArea">
            <div class="upload-icon">📹</div>
            <h3>Upload MP4 Video</h3>
            <p>Click or drag & drop (Max: 500MB)</p>
            <input type="file" id="videoInput" accept="video/mp4" style="display: none;">
            <button class="upload-btn" id="uploadBtn">Select MP4 File</button>
        </div>
        
        <div class="info-panel" id="infoPanel">
            <div class="info-title">Video Information</div>
            <div class="info-grid" id="infoGrid"></div>
        </div>
        
        <div class="video-container" id="videoContainer">
            <video id="videoPlayer" controls></video>
            <div class="player-controls">
                <button class="control-btn" onclick="playVideo()">Play</button>
                <button class="control-btn" onclick="pauseVideo()">Pause</button>
                <button class="control-btn" onclick="previewCut()">Preview Cut</button>
            </div>
        </div>
        
        <div class="timeline-container" id="timelineContainer">
            <div class="timeline" id="timeline">
                <div class="timeline-progress" id="timelineProgress"></div>
                <div class="timeline-handle start" id="startHandle"></div>
                <div class="timeline-handle end" id="endHandle"></div>
            </div>
            <div class="timeline-markers">
                <span>00:00</span>
                <span id="midMarker">00:00</span>
                <span id="endMarker">00:00</span>
            </div>
            
            <div class="time-inputs">
                <div class="time-input-group"><label>Start</label><input type="text" id="startTime" readonly></div>
                <div class="time-input-group"><label>Current</label><input type="text" id="currentTime" readonly></div>
                <div class="time-input-group"><label>End</label><input type="text" id="endTime" readonly></div>
            </div>
            
            <div class="trim-actions">
                <button class="trim-btn" id="trimBtn">Extract Video</button>
                <button class="trim-btn clear-btn" id="clearBtn">Clear Session</button>
            </div>
        </div>
        
        <div class="footer">
            <p>© 2024 Video Cutter - Professional Video Trimming Tool</p>
        </div>
    </div>
    
    <div class="status" id="status"></div>
    <div class="loading-overlay" id="loadingOverlay">
        <div class="spinner"></div>
        <div class="loading-text">Processing...</div>
    </div>
    
    <script>
        // Get base URL
        const baseUrl = window.location.origin;
        
        let currentVideoInfo = null;
        let videoBlobUrl = null;
        let isDraggingStart = false;
        let isDraggingEnd = false;
        let currentStartPercent = 0;
        let currentEndPercent = 100;
        
        // DOM Elements
        const videoInput = document.getElementById('videoInput');
        const uploadBtn = document.getElementById('uploadBtn');
        const uploadArea = document.getElementById('uploadArea');
        const videoPlayer = document.getElementById('videoPlayer');
        const trimBtn = document.getElementById('trimBtn');
        const clearBtn = document.getElementById('clearBtn');
        
        // Event Listeners
        uploadBtn.addEventListener('click', () => videoInput.click());
        uploadArea.addEventListener('click', () => videoInput.click());
        videoInput.addEventListener('change', handleFileSelect);
        trimBtn.addEventListener('click', trimVideo);
        clearBtn.addEventListener('click', clearSession);
        
        // Drag and drop
        uploadArea.addEventListener('dragover', (e) => { e.preventDefault(); uploadArea.style.borderColor = '#764ba2'; });
        uploadArea.addEventListener('dragleave', () => { uploadArea.style.borderColor = '#667eea'; });
        uploadArea.addEventListener('drop', (e) => {
            e.preventDefault();
            uploadArea.style.borderColor = '#667eea';
            const files = e.dataTransfer.files;
            if (files.length > 0) uploadFile(files[0]);
        });
        
        async function handleFileSelect(event) {
            const file = event.target.files[0];
            if (file) await uploadFile(file);
        }
        
        async function uploadFile(file) {
            if (!file.type.includes('mp4') && !file.name.endsWith('.mp4')) {
                showStatus('Please upload a valid MP4 file', 'error');
                return;
            }
            
            if (file.size > 500 * 1024 * 1024) {
                showStatus('File too large. Max 500MB', 'error');
                return;
            }
            
            showLoading(true);
            
            const formData = new FormData();
            formData.append('videoFile', file);
            
            try {
                console.log('Uploading to:', baseUrl + '/api/upload');
                
                const response = await fetch(baseUrl + '/api/upload', {
                    method: 'POST',
                    body: formData
                });
                
                console.log('Response status:', response.status);
                
                const result = await response.json();
                console.log('Response data:', result);
                
                if (result.success) {
                    currentVideoInfo = result.data;
                    showStatus('Upload successful!', 'success');
                    displayVideoInfo(currentVideoInfo);
                    setupVideoPlayer(file);
                } else {
                    showStatus('Upload failed: ' + (result.error || 'Unknown error'), 'error');
                }
            } catch (error) {
                console.error('Upload error:', error);
                showStatus('Upload error: ' + error.message, 'error');
            } finally {
                showLoading(false);
            }
        }
        
        function displayVideoInfo(info) {
            const infoGrid = document.getElementById('infoGrid');
            infoGrid.innerHTML = `
                <div class="info-card"><div class="info-label">Filename</div><div class="info-value">${escapeHtml(info.fileName)}</div></div>
                <div class="info-card"><div class="info-label">Duration</div><div class="info-value">${formatDuration(info.duration)}</div></div>
                <div class="info-card"><div class="info-label">Resolution</div><div class="info-value">${info.width || '?'}x${info.height || '?'}</div></div>
                <div class="info-card"><div class="info-label">Size</div><div class="info-value">${formatFileSize(info.fileSize)}</div></div>
            `;
            
            document.getElementById('infoPanel').classList.add('show');
            document.getElementById('endMarker').textContent = formatDuration(info.duration);
            document.getElementById('midMarker').textContent = formatDuration(info.duration / 2);
            document.getElementById('endTime').value = formatDuration(info.duration);
        }
        
        function setupVideoPlayer(file) {
            if (videoBlobUrl) URL.revokeObjectURL(videoBlobUrl);
            videoBlobUrl = URL.createObjectURL(file);
            videoPlayer.src = videoBlobUrl;
            
            videoPlayer.addEventListener('loadedmetadata', () => {
                document.getElementById('videoContainer').classList.add('show');
                document.getElementById('timelineContainer').classList.add('show');
                initializeTimeline();
            });
            
            videoPlayer.addEventListener('timeupdate', () => {
                document.getElementById('currentTime').value = formatDuration(videoPlayer.currentTime);
                updateTimelineProgress();
            });
        }
        
        function initializeTimeline() {
            const startHandle = document.getElementById('startHandle');
            const endHandle = document.getElementById('endHandle');
            const timeline = document.getElementById('timeline');
            
            startHandle.addEventListener('mousedown', (e) => { isDraggingStart = true; e.preventDefault(); });
            endHandle.addEventListener('mousedown', (e) => { isDraggingEnd = true; e.preventDefault(); });
            
            document.addEventListener('mousemove', (e) => {
                if (isDraggingStart) {
                    const rect = timeline.getBoundingClientRect();
                    let percent = ((e.clientX - rect.left) / rect.width) * 100;
                    percent = Math.max(0, Math.min(percent, currentEndPercent - 5));
                    currentStartPercent = percent;
                    updateHandles();
                    updateTimeInputs();
                } else if (isDraggingEnd) {
                    const rect = timeline.getBoundingClientRect();
                    let percent = ((e.clientX - rect.left) / rect.width) * 100;
                    percent = Math.max(currentStartPercent + 5, Math.min(100, percent));
                    currentEndPercent = percent;
                    updateHandles();
                    updateTimeInputs();
                }
            });
            
            document.addEventListener('mouseup', () => {
                isDraggingStart = false;
                isDraggingEnd = false;
            });
            
            timeline.addEventListener('click', (e) => {
                const rect = timeline.getBoundingClientRect();
                const percent = (e.clientX - rect.left) / rect.width;
                videoPlayer.currentTime = percent * currentVideoInfo.duration;
            });
        }
        
        function updateHandles() {
            document.getElementById('startHandle').style.left = currentStartPercent + '%';
            document.getElementById('endHandle').style.right = (100 - currentEndPercent) + '%';
        }
        
        function updateTimelineProgress() {
            if (!videoPlayer.duration) return;
            const percent = (videoPlayer.currentTime / videoPlayer.duration) * 100;
            document.getElementById('timelineProgress').style.width = percent + '%';
        }
        
        function updateTimeInputs() {
            const duration = currentVideoInfo.duration;
            document.getElementById('startTime').value = formatDuration((currentStartPercent / 100) * duration);
            document.getElementById('endTime').value = formatDuration((currentEndPercent / 100) * duration);
        }
        
        function playVideo() { videoPlayer.play(); }
        function pauseVideo() { videoPlayer.pause(); }
        
        function previewCut() {
            const startTime = (currentStartPercent / 100) * currentVideoInfo.duration;
            const endTime = (currentEndPercent / 100) * currentVideoInfo.duration;
            videoPlayer.currentTime = startTime;
            videoPlayer.play();
            const interval = setInterval(() => {
                if (videoPlayer.currentTime >= endTime) {
                    videoPlayer.pause();
                    clearInterval(interval);
                }
            }, 100);
        }
        
        async function trimVideo() {
            if (!currentVideoInfo) {
                showStatus('Please upload a video first', 'error');
                return;
            }
            
            const startTime = (currentStartPercent / 100) * currentVideoInfo.duration;
            const endTime = (currentEndPercent / 100) * currentVideoInfo.duration;
            
            if (endTime - startTime < 0.5) {
                showStatus('Selected segment too short', 'error');
                return;
            }
            
            showLoading(true);
            
            const formData = new FormData();
            formData.append('startTime', startTime);
            formData.append('endTime', endTime);
            
            try {
                const response = await fetch(baseUrl + '/api/trim', {
                    method: 'POST',
                    body: formData
                });
                
                const result = await response.json();
                
                if (result.success) {
                    showStatus('Video trimmed successfully!', 'success');
                    showDownloadButton();
                } else {
                    showStatus('Trim failed: ' + result.error, 'error');
                }
            } catch (error) {
                showStatus('Trim error: ' + error.message, 'error');
            } finally {
                showLoading(false);
            }
        }
        
        function showDownloadButton() {
            const trimActions = document.querySelector('.trim-actions');
            if (!document.getElementById('downloadBtn')) {
                const downloadBtn = document.createElement('button');
                downloadBtn.id = 'downloadBtn';
                downloadBtn.className = 'trim-btn';
                downloadBtn.style.background = '#4caf50';
                downloadBtn.innerHTML = '📥 Download Video';
                downloadBtn.onclick = () => {
                    window.location.href = baseUrl + '/api/download';
                };
                trimActions.appendChild(downloadBtn);
            }
        }
        
        async function clearSession() {
            showLoading(true);
            try {
                await fetch(baseUrl + '/api/clear', { method: 'POST' });
                currentVideoInfo = null;
                videoPlayer.src = '';
                document.getElementById('videoContainer').classList.remove('show');
                document.getElementById('timelineContainer').classList.remove('show');
                document.getElementById('infoPanel').classList.remove('show');
                const downloadBtn = document.getElementById('downloadBtn');
                if (downloadBtn) downloadBtn.remove();
                videoInput.value = '';
                currentStartPercent = 0;
                currentEndPercent = 100;
                updateHandles();
                showStatus('Session cleared', 'success');
            } catch (error) {
                showStatus('Clear failed', 'error');
            } finally {
                showLoading(false);
            }
        }
        
        function formatDuration(seconds) {
            if (isNaN(seconds)) return '00:00';
            const mins = Math.floor(seconds / 60);
            const secs = Math.floor(seconds % 60);
            return `${mins.toString().padStart(2, '0')}:${secs.toString().padStart(2, '0')}`;
        }
        
        function formatFileSize(bytes) {
            if (bytes >= 1024 * 1024 * 1024) return (bytes / (1024 * 1024 * 1024)).toFixed(2) + ' GB';
            if (bytes >= 1024 * 1024) return (bytes / (1024 * 1024)).toFixed(2) + ' MB';
            if (bytes >= 1024) return (bytes / 1024).toFixed(2) + ' KB';
            return bytes + ' B';
        }
        
        function escapeHtml(text) {
            const div = document.createElement('div');
            div.textContent = text;
            return div.innerHTML;
        }
        
        function showStatus(message, type) {
            const statusDiv = document.getElementById('status');
            statusDiv.textContent = message;
            statusDiv.className = `status ${type}`;
            statusDiv.style.display = 'block';
            setTimeout(() => { statusDiv.style.display = 'none'; }, 3000);
        }
        
        function showLoading(show) {
            const overlay = document.getElementById('loadingOverlay');
            if (show) overlay.classList.add('show');
            else overlay.classList.remove('show');
        }
    </script>
</body>
</html>