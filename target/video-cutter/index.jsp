<!DOCTYPE html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=no">
    <title>Video Cutter - Professional Video Trimmer & Cutter Online</title>
    <meta name="description" content="Free online video cutter to trim, cut, and extract video segments. Support MP4, MOV, AVI, MKV, WEBM formats.">
    
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; color: #333; }
        .container { max-width: 1400px; margin: 0 auto; padding: 20px; }
        .header { text-align: center; padding: 30px 20px; background: rgba(255, 255, 255, 0.95); border-radius: 20px; margin-bottom: 30px; box-shadow: 0 10px 40px rgba(0,0,0,0.1); }
        .header h1 { font-size: 2.5em; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); -webkit-background-clip: text; -webkit-text-fill-color: transparent; background-clip: text; }
        .format-nav { display: flex; justify-content: center; gap: 15px; margin-bottom: 30px; flex-wrap: wrap; }
        .format-btn { padding: 12px 24px; background: rgba(255, 255, 255, 0.9); border: none; border-radius: 10px; cursor: pointer; font-size: 16px; font-weight: 600; transition: all 0.3s ease; color: #667eea; text-decoration: none; display: inline-block; }
        .format-btn:hover { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; transform: translateY(-2px); }
        .upload-area { background: rgba(255, 255, 255, 0.95); border-radius: 20px; padding: 40px; text-align: center; border: 3px dashed #667eea; cursor: pointer; transition: all 0.3s; margin-bottom: 30px; }
        .upload-area:hover { border-color: #764ba2; transform: scale(1.01); }
        .upload-icon { font-size: 60px; margin-bottom: 20px; }
        .upload-btn { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 12px 30px; border: none; border-radius: 25px; cursor: pointer; font-size: 16px; font-weight: 600; margin-top: 20px; }
        .info-panel, .video-container, .timeline-container { background: rgba(255, 255, 255, 0.95); border-radius: 20px; padding: 25px; margin-bottom: 30px; display: none; }
        .info-panel.show, .video-container.show, .timeline-container.show { display: block; animation: fadeIn 0.5s ease; }
        @keyframes fadeIn { from { opacity: 0; } to { opacity: 1; } }
        .info-title { font-size: 1.3em; font-weight: 600; margin-bottom: 20px; color: #667eea; border-left: 4px solid #667eea; padding-left: 15px; }
        .info-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 20px; }
        .info-card { background: #f8f9fa; padding: 15px; border-radius: 10px; text-align: center; }
        .info-label { font-size: 12px; color: #999; text-transform: uppercase; margin-bottom: 5px; }
        .info-value { font-size: 18px; font-weight: 600; color: #333; }
        video { width: 100%; max-height: 500px; border-radius: 10px; background: black; }
        .player-controls, .trim-actions { display: flex; justify-content: center; gap: 15px; margin-top: 20px; flex-wrap: wrap; }
        .control-btn, .trim-btn { padding: 10px 20px; background: #667eea; color: white; border: none; border-radius: 8px; cursor: pointer; font-weight: 600; transition: all 0.3s; }
        .control-btn:hover, .trim-btn:hover { background: #764ba2; transform: translateY(-2px); }
        .clear-btn { background: #f44336; }
        .timeline-wrapper { position: relative; margin: 30px 0; }
        .timeline { background: #e0e0e0; height: 60px; border-radius: 10px; position: relative; cursor: pointer; overflow: hidden; }
        .timeline-progress { background: linear-gradient(90deg, #667eea, #764ba2); height: 100%; width: 0%; transition: width 0.1s linear; }
        .timeline-handle { position: absolute; top: -10px; width: 20px; height: 80px; border-radius: 10px; cursor: ew-resize; z-index: 10; box-shadow: 0 2px 10px rgba(0,0,0,0.2); }
        .timeline-handle.start { left: 0%; background: #4caf50; }
        .timeline-handle.end { right: 0%; background: #f44336; }
        .time-inputs { display: flex; gap: 20px; justify-content: center; margin: 20px 0; flex-wrap: wrap; }
        .time-input-group input { padding: 10px; border: 2px solid #e0e0e0; border-radius: 8px; width: 150px; background: white; }
        .status { position: fixed; bottom: 20px; right: 20px; padding: 15px 25px; border-radius: 10px; color: white; font-weight: 600; z-index: 1000; display: none; }
        .status.success { background: #4caf50; }
        .status.error { background: #f44336; }
        .loading-overlay { position: fixed; top: 0; left: 0; right: 0; bottom: 0; background: rgba(0,0,0,0.8); display: none; justify-content: center; align-items: center; z-index: 2000; flex-direction: column; }
        .loading-overlay.show { display: flex; }
        .spinner { width: 50px; height: 50px; border: 4px solid #f3f3f3; border-top: 4px solid #667eea; border-radius: 50%; animation: spin 1s linear infinite; }
        @keyframes spin { 0% { transform: rotate(0deg); } 100% { transform: rotate(360deg); } }
        .footer { text-align: center; padding: 20px; background: rgba(255, 255, 255, 0.95); border-radius: 20px; margin-top: 30px; color: #666; }
        @media (max-width: 768px) { .container { padding: 10px; } .header h1 { font-size: 1.8em; } .info-grid { grid-template-columns: repeat(2, 1fr); } }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🎬 Video Cutter - Professional Video Trimmer</h1>
            <p>Cut, trim, and extract video segments online. Free, fast, and no watermarks!</p>
        </div>
        
        <div class="format-nav">
            <a href="${pageContext.request.contextPath}/trim/mp4" class="format-btn">MP4 Cutter</a>
            <a href="${pageContext.request.contextPath}/trim/mov" class="format-btn">MOV Cutter</a>
            <a href="${pageContext.request.contextPath}/trim/avi" class="format-btn">AVI Cutter</a>
            <a href="${pageContext.request.contextPath}/trim/mkv" class="format-btn">MKV Cutter</a>
            <a href="${pageContext.request.contextPath}/trim/webm" class="format-btn">WEBM Cutter</a>
        </div>
        
        <div class="upload-area" id="uploadArea">
            <div class="upload-icon">📹</div>
            <h3>Upload Your Video</h3>
            <p>Drag & drop or click to upload (Max: 500MB)</p>
            <p style="font-size: 12px; color: #999;">Supported: MP4, MOV, AVI, MKV, WEBM</p>
            <input type="file" id="videoInput" accept="video/*" style="display: none;">
            <button class="upload-btn" onclick="document.getElementById('videoInput').click()">Choose Video</button>
        </div>
        
        <div class="info-panel" id="infoPanel">
            <div class="info-title">📊 Video Information</div>
            <div class="info-grid" id="infoGrid"></div>
        </div>
        
        <div class="video-container" id="videoContainer">
            <video id="videoPlayer" controls></video>
            <div class="player-controls">
                <button class="control-btn" onclick="playVideo()">▶ Play</button>
                <button class="control-btn" onclick="pauseVideo()">⏸ Pause</button>
                <button class="control-btn" onclick="resetVideo()">🔄 Reset</button>
                <button class="control-btn" onclick="previewCut()">🎨 Preview Cut</button>
            </div>
        </div>
        
        <div class="timeline-container" id="timelineContainer">
            <div class="info-title">✂️ Trim Editor</div>
            <div class="timeline-wrapper">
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
            </div>
            
            <div class="time-inputs">
                <div class="time-input-group"><label>Start Time</label><input type="text" id="startTime" readonly></div>
                <div class="time-input-group"><label>Current Time</label><input type="text" id="currentTime" readonly></div>
                <div class="time-input-group"><label>End Time</label><input type="text" id="endTime" readonly></div>
                <div class="time-input-group"><label>Duration</label><input type="text" id="selectedDuration" readonly></div>
            </div>
            
            <div class="trim-actions">
                <button class="trim-btn" id="trimBtn" onclick="trimVideo()">✂️ EXTRACT VIDEO</button>
                <button class="trim-btn clear-btn" onclick="clearSession()">🗑️ Clear Session</button>
            </div>
        </div>
        
        <div class="footer">
            <p>© 2024 Video Cutter - Professional Video Trimming Tool</p>
        </div>
    </div>
    
    <div class="status" id="status"></div>
    <div class="loading-overlay" id="loadingOverlay">
        <div class="spinner"></div>
        <div class="loading-text">Processing your video...</div>
    </div>
    
    <script>
        // Get context path for correct URL resolution
        const contextPath = '${pageContext.request.contextPath}';
        
        let currentVideoInfo = null;
        let videoBlobUrl = null;
        let isDraggingStart = false;
        let isDraggingEnd = false;
        let currentStartPercent = 0;
        let currentEndPercent = 100;
        
        const videoInput = document.getElementById('videoInput');
        const uploadArea = document.getElementById('uploadArea');
        const videoPlayer = document.getElementById('videoPlayer');
        
        videoInput.addEventListener('change', handleFileUpload);
        
        uploadArea.addEventListener('dragover', (e) => { e.preventDefault(); uploadArea.classList.add('drag-over'); });
        uploadArea.addEventListener('dragleave', () => { uploadArea.classList.remove('drag-over'); });
        uploadArea.addEventListener('drop', (e) => {
            e.preventDefault();
            uploadArea.classList.remove('drag-over');
            const files = e.dataTransfer.files;
            if (files.length > 0) handleFile(files[0]);
        });
        uploadArea.addEventListener('click', () => { videoInput.click(); });
        
        async function handleFileUpload(event) {
            const file = event.target.files[0];
            if (file) await handleFile(file);
        }
        
        async function handleFile(file) {
            const validTypes = ['video/mp4', 'video/quicktime', 'video/x-msvideo', 'video/x-matroska', 'video/webm'];
            if (!validTypes.includes(file.type) && !file.name.match(/\.(mp4|mov|avi|mkv|webm)$/i)) {
                showStatus('Invalid video format. Please upload MP4, MOV, AVI, MKV, or WEBM.', 'error');
                return;
            }
            if (file.size > 500 * 1024 * 1024) {
                showStatus('File too large. Maximum size is 500MB.', 'error');
                return;
            }
            
            showLoading(true);
            const formData = new FormData();
            formData.append('videoFile', file);
            
            try {
                const response = await fetch(contextPath + '/api/upload', { method: 'POST', body: formData });
                const result = await response.json();
                if (result.success) {
                    currentVideoInfo = result.data;
                    showStatus('Video uploaded successfully!', 'success');
                    displayVideoInfo(currentVideoInfo);
                    setupVideoPlayer(file);
                } else {
                    showStatus('Upload failed: ' + result.error, 'error');
                }
            } catch (error) {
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
                <div class="info-card"><div class="info-label">File Size</div><div class="info-value">${formatFileSize(info.fileSize)}</div></div>
                <div class="info-card"><div class="info-label">Format</div><div class="info-value">${info.format || 'Unknown'}</div></div>
                <div class="info-card"><div class="info-label">Codec</div><div class="info-value">${info.videoCodec || 'Unknown'}</div></div>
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
                    updateHandles(); updateTimeInputs();
                } else if (isDraggingEnd) {
                    const rect = timeline.getBoundingClientRect();
                    let percent = ((e.clientX - rect.left) / rect.width) * 100;
                    percent = Math.max(currentStartPercent + 5, Math.min(100, percent));
                    currentEndPercent = percent;
                    updateHandles(); updateTimeInputs();
                }
            });
            document.addEventListener('mouseup', () => { isDraggingStart = false; isDraggingEnd = false; });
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
            document.getElementById('selectedDuration').value = formatDuration(((currentEndPercent - currentStartPercent) / 100) * duration);
        }
        
        function playVideo() { videoPlayer.play(); }
        function pauseVideo() { videoPlayer.pause(); }
        function resetVideo() { videoPlayer.currentTime = 0; videoPlayer.play(); }
        
        function previewCut() {
            const startTime = (currentStartPercent / 100) * currentVideoInfo.duration;
            const endTime = (currentEndPercent / 100) * currentVideoInfo.duration;
            videoPlayer.currentTime = startTime;
            videoPlayer.play();
            const checkInterval = setInterval(() => {
                if (videoPlayer.currentTime >= endTime) { videoPlayer.pause(); clearInterval(checkInterval); }
            }, 100);
        }
        
        async function trimVideo() {
            const startTime = (currentStartPercent / 100) * currentVideoInfo.duration;
            const endTime = (currentEndPercent / 100) * currentVideoInfo.duration;
            if (endTime - startTime < 0.5) {
                showStatus('Selected segment too short. Minimum 0.5 seconds.', 'error');
                return;
            }
            showLoading(true);
            const formData = new FormData();
            formData.append('startTime', startTime);
            formData.append('endTime', endTime);
            try {
                const response = await fetch(contextPath + '/api/trim', { method: 'POST', body: formData });
                const result = await response.json();
                if (result.success) {
                    showStatus('Video trimmed successfully! Click download to save.', 'success');
                    showDownloadOption();
                } else {
                    showStatus('Trim failed: ' + result.error, 'error');
                }
            } catch (error) {
                showStatus('Trim error: ' + error.message, 'error');
            } finally {
                showLoading(false);
            }
        }
        
        function showDownloadOption() {
            const trimActions = document.querySelector('.trim-actions');
            if (!document.getElementById('downloadBtn')) {
                const downloadBtn = document.createElement('button');
                downloadBtn.id = 'downloadBtn';
                downloadBtn.className = 'trim-btn';
                downloadBtn.style.background = '#4caf50';
                downloadBtn.innerHTML = '📥 DOWNLOAD TRIMMED VIDEO';
                downloadBtn.onclick = () => { window.location.href = contextPath + '/api/download'; };
                trimActions.appendChild(downloadBtn);
            }
        }
        
        async function clearSession() {
            showLoading(true);
            try {
                const response = await fetch(contextPath + '/api/clear', { method: 'POST' });
                const result = await response.json();
                if (result.success) {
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
                    showStatus('Session cleared successfully!', 'success');
                }
            } catch (error) {
                showStatus('Clear failed: ' + error.message, 'error');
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
        
        function escapeHtml(text) { const div = document.createElement('div'); div.textContent = text; return div.innerHTML; }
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