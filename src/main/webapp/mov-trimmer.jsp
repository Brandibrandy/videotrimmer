<!DOCTYPE html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MOV Cutter - Trim MOV Videos Online | Video Cutter</title>
    <style>
        /* Same CSS as mp4-trimmer.jsp - keeping consistency */
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; color: #333; }
        .container { max-width: 1400px; margin: 0 auto; padding: 20px; }
        .header { text-align: center; padding: 30px 20px; background: rgba(255, 255, 255, 0.95); border-radius: 20px; margin-bottom: 30px; }
        .header h1 { font-size: 2.5em; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); -webkit-background-clip: text; -webkit-text-fill-color: transparent; }
        .format-badge { display: inline-block; background: #ff6b6b; color: white; padding: 5px 15px; border-radius: 20px; font-size: 14px; margin-top: 10px; }
        .format-nav { display: flex; justify-content: center; gap: 15px; margin-bottom: 30px; flex-wrap: wrap; }
        .format-btn { padding: 12px 24px; background: rgba(255, 255, 255, 0.9); border: none; border-radius: 10px; cursor: pointer; font-size: 16px; font-weight: 600; text-decoration: none; display: inline-block; color: #667eea; }
        .format-btn.active { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; }
        .upload-area { background: rgba(255, 255, 255, 0.95); border-radius: 20px; padding: 40px; text-align: center; border: 3px dashed #667eea; cursor: pointer; margin-bottom: 30px; }
        .upload-btn { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 12px 30px; border: none; border-radius: 25px; cursor: pointer; margin-top: 20px; }
        .info-panel, .video-container, .timeline-container { background: rgba(255, 255, 255, 0.95); border-radius: 20px; padding: 25px; margin-bottom: 30px; display: none; }
        .info-panel.show, .video-container.show, .timeline-container.show { display: block; }
        .info-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 20px; }
        .info-card { background: #f8f9fa; padding: 15px; border-radius: 10px; text-align: center; }
        video { width: 100%; max-height: 500px; border-radius: 10px; background: black; }
        .player-controls, .trim-actions { display: flex; justify-content: center; gap: 15px; margin-top: 20px; flex-wrap: wrap; }
        .control-btn, .trim-btn { padding: 10px 20px; background: #667eea; color: white; border: none; border-radius: 8px; cursor: pointer; font-weight: 600; }
        .trim-btn { padding: 15px 30px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); }
        .clear-btn { background: #f44336; }
        .timeline-wrapper { position: relative; margin: 30px 0; }
        .timeline { background: #e0e0e0; height: 60px; border-radius: 10px; position: relative; cursor: pointer; overflow: hidden; }
        .timeline-progress { background: linear-gradient(90deg, #667eea, #764ba2); height: 100%; width: 0%; }
        .timeline-handle { position: absolute; top: -10px; width: 20px; height: 80px; border-radius: 10px; cursor: ew-resize; z-index: 10; box-shadow: 0 2px 10px rgba(0,0,0,0.2); }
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
        .footer { text-align: center; padding: 20px; background: rgba(255, 255, 255, 0.95); border-radius: 20px; margin-top: 30px; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🎬 MOV Video Cutter</h1>
            <p>Trim and cut MOV videos with precision</p>
            <span class="format-badge">MOV Format</span>
        </div>
        
        <div class="format-nav">
            <a href="mp4-trimmer.jsp" class="format-btn">MP4 Cutter</a>
            <a href="mov-trimmer.jsp" class="format-btn active">MOV Cutter</a>
            <a href="avi-trimmer.jsp" class="format-btn">AVI Cutter</a>
            <a href="mkv-trimmer.jsp" class="format-btn">MKV Cutter</a>
            <a href="webm-trimmer.jsp" class="format-btn">WEBM Cutter</a>
        </div>
        
        <div class="upload-area" id="uploadArea">
            <div class="upload-icon">🎥</div>
            <h3>Upload MOV Video</h3>
            <p>Drag & drop or click to upload (Max: 500MB)</p>
            <input type="file" id="videoInput" accept="video/quicktime,.mov" style="display: none;">
            <button class="upload-btn" onclick="document.getElementById('videoInput').click()">Choose MOV File</button>
        </div>
        
        <div class="info-panel" id="infoPanel">
            <div class="info-title">📊 MOV Video Information</div>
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
            <div class="info-title">✂️ Trim MOV Video</div>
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
                <button class="trim-btn" onclick="trimVideo()">✂️ EXTRACT MOV</button>
                <button class="trim-btn clear-btn" onclick="clearSession()">🗑️ Clear Session</button>
            </div>
        </div>
        
        <div class="footer">
            <p>© 2024 MOV Cutter - Professional Video Trimming Tool</p>
        </div>
    </div>
    
    <div class="status" id="status"></div>
    <div class="loading-overlay" id="loadingOverlay">
        <div class="spinner"></div>
        <div class="loading-text">Processing MOV video...</div>
    </div>
    
    <script>
        // Same JavaScript as mp4-trimmer.jsp but with MOV-specific messaging
        let currentVideoInfo = null, videoBlobUrl = null, isDraggingStart = false, isDraggingEnd = false;
        let currentStartPercent = 0, currentEndPercent = 100;
        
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
            if (files.length > 0 && (files[0].type === 'video/quicktime' || files[0].name.endsWith('.mov'))) {
                handleFile(files[0]);
            } else { showStatus('Please upload a MOV file', 'error'); }
        });
        uploadArea.addEventListener('click', () => { videoInput.click(); });
        
        async function handleFileUpload(event) {
            const file = event.target.files[0];
            if (file && (file.type === 'video/quicktime' || file.name.endsWith('.mov'))) {
                await handleFile(file);
            } else if (file) { showStatus('Please upload a valid MOV file', 'error'); }
        }
        
        async function handleFile(file) {
            if (file.size > 500 * 1024 * 1024) { showStatus('File too large. Max 500MB.', 'error'); return; }
            showLoading(true);
            const formData = new FormData();
            formData.append('videoFile', file);
            try {
                const response = await fetch('upload', { method: 'POST', body: formData });
                const result = await response.json();
                if (result.success) {
                    currentVideoInfo = result.data;
                    showStatus('MOV uploaded successfully!', 'success');
                    displayVideoInfo(currentVideoInfo);
                    setupVideoPlayer(file);
                } else { showStatus('Upload failed: ' + result.error, 'error'); }
            } catch (error) { showStatus('Upload error: ' + error.message, 'error');
            } finally { showLoading(false); }
        }
        
        function displayVideoInfo(info) {
            const infoGrid = document.getElementById('infoGrid');
            infoGrid.innerHTML = `
                <div class="info-card"><div class="info-label">Filename</div><div class="info-value">${escapeHtml(info.fileName)}</div></div>
                <div class="info-card"><div class="info-label">Duration</div><div class="info-value">${formatDuration(info.duration)}</div></div>
                <div class="info-card"><div class="info-label">Resolution</div><div class="info-value">${info.width || '?'}x${info.height || '?'}</div></div>
                <div class="info-card"><div class="info-label">File Size</div><div class="info-value">${formatFileSize(info.fileSize)}</div></div>
                <div class="info-card"><div class="info-label">Codec</div><div class="info-value">${info.videoCodec || 'ProRes/H.264'}</div></div>
            `;
            document.getElementById('infoPanel').classList.add('show');
            document.getElementById('endMarker').textContent = formatDuration(info.duration);
            document.getElementById('midMarker').textContent = formatDuration(info.duration / 2);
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
            if (endTime - startTime < 0.5) { showStatus('Selected segment too short', 'error'); return; }
            showLoading(true);
            const formData = new FormData();
            formData.append('startTime', startTime);
            formData.append('endTime', endTime);
            try {
                const response = await fetch('trim', { method: 'POST', body: formData });
                const result = await response.json();
                if (result.success) {
                    showStatus('MOV trimmed successfully!', 'success');
                    showDownloadOption();
                } else { showStatus('Trim failed: ' + result.error, 'error'); }
            } catch (error) { showStatus('Trim error: ' + error.message, 'error');
            } finally { showLoading(false); }
        }
        
        function showDownloadOption() {
            const trimActions = document.querySelector('.trim-actions');
            if (!document.getElementById('downloadBtn')) {
                const downloadBtn = document.createElement('button');
                downloadBtn.id = 'downloadBtn';
                downloadBtn.className = 'trim-btn';
                downloadBtn.style.background = '#4caf50';
                downloadBtn.innerHTML = '📥 DOWNLOAD TRIMMED MOV';
                downloadBtn.onclick = () => window.location.href = 'download';
                trimActions.appendChild(downloadBtn);
            }
        }
        
        async function clearSession() {
            showLoading(true);
            try {
                await fetch('clear', { method: 'POST' });
                currentVideoInfo = null;
                videoPlayer.src = '';
                document.getElementById('videoContainer').classList.remove('show');
                document.getElementById('timelineContainer').classList.remove('show');
                document.getElementById('infoPanel').classList.remove('show');
                const btn = document.getElementById('downloadBtn');
                if (btn) btn.remove();
                videoInput.value = '';
                showStatus('Session cleared!', 'success');
            } catch (error) { showStatus('Clear failed', 'error');
            } finally { showLoading(false); }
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