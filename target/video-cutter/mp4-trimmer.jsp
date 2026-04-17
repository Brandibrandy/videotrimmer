<!DOCTYPE html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>MP4 Video Cutter - Trim MP4 Videos Online</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; }
        
        .main-header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 15px 0; position: sticky; top: 0; z-index: 100; }
        .header-container { max-width: 1400px; margin: 0 auto; padding: 0 20px; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; }
        .logo h2 { color: white; }
        .nav-links { display: flex; list-style: none; gap: 20px; flex-wrap: wrap; }
        .nav-links a { color: white; text-decoration: none; padding: 8px 15px; border-radius: 20px; }
        .nav-links a.active { background: rgba(255,255,255,0.2); }
        
        .container { max-width: 1400px; margin: 0 auto; padding: 20px; }
        .format-badge { display: inline-block; background: #ff6b6b; color: white; padding: 8px 20px; border-radius: 30px; margin-bottom: 20px; }
        
        .upload-area { background: rgba(255,255,255,0.95); border-radius: 20px; padding: 50px; text-align: center; border: 3px dashed #667eea; cursor: pointer; margin-bottom: 30px; }
        .upload-area:hover { border-color: #764ba2; }
        .upload-icon { font-size: 70px; margin-bottom: 20px; }
        .upload-btn { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 14px 35px; border: none; border-radius: 30px; cursor: pointer; font-size: 16px; font-weight: 600; display: inline-block; }
        
        .info-panel, .video-container, .timeline-container { background: rgba(255,255,255,0.95); border-radius: 20px; padding: 25px; margin-bottom: 30px; display: none; }
        .info-panel.show, .video-container.show, .timeline-container.show { display: block; }
        .info-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(180px, 1fr)); gap: 15px; }
        .info-card { background: #f8f9fa; padding: 15px; border-radius: 12px; text-align: center; }
        .info-label { font-size: 11px; color: #999; text-transform: uppercase; }
        .info-value { font-size: 16px; font-weight: 600; }
        
        video { width: 100%; max-height: 500px; border-radius: 12px; background: black; }
        .player-controls, .trim-actions { display: flex; justify-content: center; gap: 15px; margin-top: 20px; flex-wrap: wrap; }
        .control-btn, .trim-btn { padding: 10px 25px; background: #667eea; color: white; border: none; border-radius: 30px; cursor: pointer; }
        .control-btn:hover, .trim-btn:hover { background: #764ba2; }
        .clear-btn { background: #f44336; }
        
        .timeline { background: #e0e0e0; height: 60px; border-radius: 10px; position: relative; cursor: pointer; margin: 30px 0; }
        .timeline-progress { background: linear-gradient(90deg, #667eea, #764ba2); height: 100%; width: 0%; }
        .timeline-handle { position: absolute; top: -10px; width: 24px; height: 80px; border-radius: 12px; cursor: ew-resize; z-index: 10; }
        .timeline-handle.start { left: 0%; background: #4caf50; }
        .timeline-handle.end { right: 0%; background: #f44336; }
        .timeline-markers { display: flex; justify-content: space-between; margin-top: 15px; }
        
        .time-inputs { display: flex; gap: 20px; justify-content: center; margin: 25px 0; flex-wrap: wrap; }
        .time-input-group { display: flex; flex-direction: column; gap: 8px; text-align: center; }
        .time-input-group input { padding: 12px; border: 2px solid #e0e0e0; border-radius: 10px; width: 130px; text-align: center; }
        
        .status { position: fixed; bottom: 20px; right: 20px; padding: 15px 25px; border-radius: 12px; color: white; display: none; z-index: 1000; }
        .status.success { background: #4caf50; }
        .status.error { background: #f44336; }
        
        .loading-overlay { position: fixed; top: 0; left: 0; right: 0; bottom: 0; background: rgba(0,0,0,0.85); display: none; justify-content: center; align-items: center; z-index: 2000; }
        .loading-overlay.show { display: flex; }
        .spinner { width: 60px; height: 60px; border: 5px solid #f3f3f3; border-top: 5px solid #667eea; border-radius: 50%; animation: spin 1s linear infinite; }
        @keyframes spin { 0% { transform: rotate(0deg); } 100% { transform: rotate(360deg); } }
        
        .main-footer { background: #2c3e50; color: white; padding: 40px 0 20px 0; margin-top: 50px; }
        .footer-container { max-width: 1400px; margin: 0 auto; padding: 0 20px; display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 30px; }
        .copyright { text-align: center; padding-top: 30px; border-top: 1px solid #34495e; margin-top: 30px; }
        
        @media (max-width: 768px) { .upload-area { padding: 30px; } .info-grid { grid-template-columns: repeat(2, 1fr); } }
    </style>
</head>
<body>

<header class="main-header">
    <div class="header-container">
        <div class="logo">
            <a href="${pageContext.request.contextPath}/" style="text-decoration: none; color: white;">
                <h2>🎬 VideoCutter</h2>
            </a>
        </div>
        <nav>
            <ul class="nav-links">
                <li><a href="${pageContext.request.contextPath}/">Home</a></li>
                <li><a href="${pageContext.request.contextPath}/trim/mp4" class="active">MP4</a></li>
                <li><a href="${pageContext.request.contextPath}/trim/mov">MOV</a></li>
                <li><a href="${pageContext.request.contextPath}/trim/avi">AVI</a></li>
                <li><a href="${pageContext.request.contextPath}/trim/mkv">MKV</a></li>
                <li><a href="${pageContext.request.contextPath}/trim/webm">WEBM</a></li>
            </ul>
        </nav>
    </div>
</header>

<div class="container">
    <div style="text-align: center;">
        <span class="format-badge">🎥 MP4 FORMAT</span>
    </div>
    
    <!-- Upload Area -->
    <div class="upload-area" id="uploadArea">
        <div class="upload-icon">📹</div>
        <h3>Upload MP4 Video</h3>
        <p>Click to upload (Max: 500MB)</p>
        <p style="font-size: 12px; color: #999;">Supported: MP4 (H.264/H.265)</p>
        <input type="file" id="videoInput" accept="video/mp4" style="display: none;">
        <button class="upload-btn" id="uploadButton">Choose MP4 File</button>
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
        <div class="info-title">✂️ Trim Video</div>
        <div class="timeline" id="timeline" onclick="seekToPosition(event)">
            <div class="timeline-progress" id="timelineProgress"></div>
            <div class="timeline-handle start" id="startHandle" onmousedown="startDragStart(event)"></div>
            <div class="timeline-handle end" id="endHandle" onmousedown="startDragEnd(event)"></div>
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
            <div class="time-input-group"><label>Duration</label><input type="text" id="selectedDuration" readonly></div>
        </div>
        
        <div class="trim-actions" id="trimActions">
            <button class="trim-btn" id="trimBtn">✂️ EXTRACT MP4</button>
            <button class="trim-btn clear-btn" id="clearBtn">🗑️ Clear Session</button>
        </div>
    </div>
</div>

<footer class="main-footer">
    <div class="footer-container">
        <div class="footer-section">
            <h4>VideoCutter</h4>
            <p>Professional online video trimming tool.</p>
        </div>
        <div class="footer-section">
            <h4>Quick Links</h4>
            <p><a href="${pageContext.request.contextPath}/" style="color:#bdc3c7;">Home</a></p>
            <p><a href="${pageContext.request.contextPath}/trim/mp4" style="color:#bdc3c7;">MP4 Cutter</a></p>
        </div>
        <div class="footer-section">
            <h4>Supported Formats</h4>
            <p>✓ MP4, MOV, AVI, MKV, WEBM</p>
        </div>
    </div>
    <div class="copyright">
        <p>&copy; 2024 VideoCutter - Professional Video Trimming Tool</p>
    </div>
</footer>

<div class="status" id="status"></div>
<div class="loading-overlay" id="loadingOverlay">
    <div class="spinner"></div>
    <div class="loading-text">Processing your MP4 video...</div>
</div>

<script>
    // ============ SIMPLE WORKING UPLOAD ============
    
    // Get elements
    const uploadBtn = document.getElementById('uploadButton');
    const videoInput = document.getElementById('videoInput');
    const uploadArea = document.getElementById('uploadArea');
    const videoPlayer = document.getElementById('videoPlayer');
    const statusDiv = document.getElementById('status');
    const loadingOverlay = document.getElementById('loadingOverlay');
    
    // When button is clicked, trigger file input
    uploadBtn.onclick = function() {
        console.log('Upload button clicked');
        videoInput.click();
    };
    
    // When area is clicked, trigger file input
    uploadArea.onclick = function() {
        console.log('Upload area clicked');
        videoInput.click();
    };
    
    // When file is selected - THIS IS THE KEY FUNCTION
    videoInput.onchange = function(event) {
        console.log('File selected!');
        const file = event.target.files[0];
        if (file) {
            console.log('File name:', file.name);
            console.log('File size:', file.size);
            uploadFile(file);
        } else {
            console.log('No file selected');
        }
    };
    
    // Upload function
    async function uploadFile(file) {
        console.log('uploadFile() called');
        
        // Show loading
        loadingOverlay.classList.add('show');
        
        // Create form data
        const formData = new FormData();
        formData.append('videoFile', file);
        
        try {
            console.log('Sending POST to /api/upload');
            
            const response = await fetch('/api/upload', {
                method: 'POST',
                body: formData
            });
            
            console.log('Response status:', response.status);
            
            const result = await response.json();
            console.log('Response:', result);
            
            if (result.success) {
                showStatus('✅ Upload successful!', 'success');
                currentVideoInfo = result.data;
                displayVideoInfo(currentVideoInfo);
                setupVideoPlayer(file);
            } else {
                showStatus('❌ Upload failed: ' + (result.error || 'Unknown error'), 'error');
            }
        } catch (error) {
            console.error('Upload error:', error);
            showStatus('❌ Error: ' + error.message, 'error');
        } finally {
            loadingOverlay.classList.remove('show');
        }
    }
    
    // ============ REST OF THE FUNCTIONS ============
    
    let currentVideoInfo = null;
    let videoBlobUrl = null;
    let isDraggingStart = false;
    let isDraggingEnd = false;
    let currentStartPercent = 0;
    let currentEndPercent = 100;
    
    function displayVideoInfo(info) {
        const infoGrid = document.getElementById('infoGrid');
        infoGrid.innerHTML = `
            <div class="info-card"><div class="info-label">Filename</div><div class="info-value">${escapeHtml(info.fileName)}</div></div>
            <div class="info-card"><div class="info-label">Duration</div><div class="info-value">${formatDuration(info.duration)}</div></div>
            <div class="info-card"><div class="info-label">Resolution</div><div class="info-value">${info.width || '?'}x${info.height || '?'}</div></div>
            <div class="info-card"><div class="info-label">File Size</div><div class="info-value">${formatFileSize(info.fileSize)}</div></div>
            <div class="info-card"><div class="info-label">Format</div><div class="info-value">${info.format || 'MP4'}</div></div>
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
        
        videoPlayer.onloadedmetadata = function() {
            document.getElementById('videoContainer').classList.add('show');
            document.getElementById('timelineContainer').classList.add('show');
            initializeTimeline();
        };
        
        videoPlayer.ontimeupdate = function() {
            document.getElementById('currentTime').value = formatDuration(videoPlayer.currentTime);
            updateTimelineProgress();
        };
    }
    
    function initializeTimeline() {
        const startHandle = document.getElementById('startHandle');
        const endHandle = document.getElementById('endHandle');
        const timeline = document.getElementById('timeline');
        
        startHandle.onmousedown = function(e) { isDraggingStart = true; e.preventDefault(); };
        endHandle.onmousedown = function(e) { isDraggingEnd = true; e.preventDefault(); };
        
        document.onmousemove = function(e) {
            if (isDraggingStart || isDraggingEnd) {
                const rect = timeline.getBoundingClientRect();
                let percent = ((e.clientX - rect.left) / rect.width) * 100;
                percent = Math.max(0, Math.min(100, percent));
                
                if (isDraggingStart) {
                    percent = Math.max(0, Math.min(percent, currentEndPercent - 5));
                    currentStartPercent = percent;
                } else if (isDraggingEnd) {
                    percent = Math.max(currentStartPercent + 5, Math.min(100, percent));
                    currentEndPercent = percent;
                }
                updateHandles();
                updateTimeInputs();
            }
        };
        
        document.onmouseup = function() {
            isDraggingStart = false;
            isDraggingEnd = false;
        };
    }
    
    function seekToPosition(event) {
        if (!currentVideoInfo) return;
        const timeline = document.getElementById('timeline');
        const rect = timeline.getBoundingClientRect();
        const percent = (event.clientX - rect.left) / rect.width;
        videoPlayer.currentTime = percent * currentVideoInfo.duration;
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
        if (!currentVideoInfo) return;
        const duration = currentVideoInfo.duration;
        document.getElementById('startTime').value = formatDuration((currentStartPercent / 100) * duration);
        document.getElementById('endTime').value = formatDuration((currentEndPercent / 100) * duration);
        document.getElementById('selectedDuration').value = formatDuration(((currentEndPercent - currentStartPercent) / 100) * duration);
    }
    
    function playVideo() { videoPlayer.play(); }
    function pauseVideo() { videoPlayer.pause(); }
    function resetVideo() { videoPlayer.currentTime = 0; videoPlayer.play(); }
    
    function previewCut() {
        if (!currentVideoInfo) return;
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
    
    document.getElementById('trimBtn').onclick = async function() {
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
        
        loadingOverlay.classList.add('show');
        
        const formData = new FormData();
        formData.append('startTime', startTime);
        formData.append('endTime', endTime);
        
        try {
            const response = await fetch('/api/trim', { method: 'POST', body: formData });
            const result = await response.json();
            if (result.success) {
                showStatus('Trim successful!', 'success');
                if (!document.getElementById('downloadBtn')) {
                    const downloadBtn = document.createElement('button');
                    downloadBtn.id = 'downloadBtn';
                    downloadBtn.className = 'trim-btn';
                    downloadBtn.style.background = '#4caf50';
                    downloadBtn.innerHTML = '📥 DOWNLOAD';
                    downloadBtn.onclick = () => { window.location.href = '/api/download'; };
                    document.getElementById('trimActions').appendChild(downloadBtn);
                }
            } else {
                showStatus('Trim failed', 'error');
            }
        } catch (error) {
            showStatus('Error: ' + error.message, 'error');
        } finally {
            loadingOverlay.classList.remove('show');
        }
    };
    
    document.getElementById('clearBtn').onclick = async function() {
        loadingOverlay.classList.add('show');
        try {
            await fetch('/api/clear', { method: 'POST' });
            currentVideoInfo = null;
            videoPlayer.src = '';
            document.getElementById('videoContainer').classList.remove('show');
            document.getElementById('timelineContainer').classList.remove('show');
            document.getElementById('infoPanel').classList.remove('show');
            const btn = document.getElementById('downloadBtn');
            if (btn) btn.remove();
            videoInput.value = '';
            showStatus('Session cleared', 'success');
        } catch (error) {
            showStatus('Clear failed', 'error');
        } finally {
            loadingOverlay.classList.remove('show');
        }
    };
    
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
        statusDiv.textContent = message;
        statusDiv.className = `status ${type}`;
        statusDiv.style.display = 'block';
        setTimeout(() => { statusDiv.style.display = 'none'; }, 3000);
    }
</script>
</body>
</html>