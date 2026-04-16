<!DOCTYPE html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="main.java.com.videocutter.model.VideoInfo" %>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=no">
    <title>Video Cutter - Professional Video Trimmer & Cutter Online</title>
    <meta name="description" content="Free online video cutter to trim, cut, and extract video segments. Support MP4, MOV, AVI, MKV, WEBM formats. No watermarks, fast processing.">
    <meta name="keywords" content="video cutter, video trimmer, cut video online, trim video, video editor">
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            color: #333;
        }
        
        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 20px;
        }
        
        /* Header Styles */
        .header {
            text-align: center;
            padding: 30px 20px;
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            margin-bottom: 30px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.1);
        }
        
        .header h1 {
            font-size: 2.5em;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 10px;
        }
        
        .header p {
            color: #666;
            font-size: 1.1em;
        }
        
        /* Format Navigation */
        .format-nav {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-bottom: 30px;
            flex-wrap: wrap;
        }
        
        .format-btn {
            padding: 12px 24px;
            background: rgba(255, 255, 255, 0.9);
            border: none;
            border-radius: 10px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 600;
            transition: all 0.3s ease;
            color: #667eea;
            text-decoration: none;
            display: inline-block;
        }
        
        .format-btn:hover, .format-btn.active {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
        
        /* Upload Area */
        .upload-area {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 40px;
            text-align: center;
            border: 3px dashed #667eea;
            transition: all 0.3s ease;
            cursor: pointer;
            margin-bottom: 30px;
        }
        
        .upload-area:hover, .upload-area.drag-over {
            border-color: #764ba2;
            background: rgba(255, 255, 255, 0.98);
            transform: scale(1.01);
        }
        
        .upload-icon {
            font-size: 60px;
            margin-bottom: 20px;
        }
        
        .upload-area h3 {
            color: #667eea;
            margin-bottom: 10px;
        }
        
        .upload-area p {
            color: #666;
            margin-bottom: 20px;
        }
        
        .upload-btn {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 12px 30px;
            border: none;
            border-radius: 25px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 600;
            transition: transform 0.3s;
        }
        
        .upload-btn:hover {
            transform: translateY(-2px);
        }
        
        /* Video Info Panel */
        .info-panel {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 25px;
            margin-bottom: 30px;
            display: none;
        }
        
        .info-panel.show {
            display: block;
            animation: slideIn 0.5s ease;
        }
        
        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        .info-title {
            font-size: 1.3em;
            font-weight: 600;
            margin-bottom: 20px;
            color: #667eea;
            border-left: 4px solid #667eea;
            padding-left: 15px;
        }
        
        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
        }
        
        .info-card {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 10px;
            text-align: center;
        }
        
        .info-label {
            font-size: 12px;
            color: #999;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 5px;
        }
        
        .info-value {
            font-size: 18px;
            font-weight: 600;
            color: #333;
        }
        
        /* Video Player */
        .video-container {
            background: rgba(0, 0, 0, 0.95);
            border-radius: 20px;
            padding: 20px;
            margin-bottom: 30px;
            display: none;
        }
        
        .video-container.show {
            display: block;
            animation: fadeIn 0.5s ease;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        
        video {
            width: 100%;
            max-height: 500px;
            border-radius: 10px;
            background: black;
        }
        
        .player-controls {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-top: 20px;
            flex-wrap: wrap;
        }
        
        .control-btn {
            padding: 10px 20px;
            background: #667eea;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
            transition: all 0.3s;
        }
        
        .control-btn:hover {
            background: #764ba2;
            transform: translateY(-2px);
        }
        
        /* Timeline Editor */
        .timeline-container {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 25px;
            margin-bottom: 30px;
            display: none;
        }
        
        .timeline-container.show {
            display: block;
        }
        
        .timeline-wrapper {
            position: relative;
            margin: 30px 0;
        }
        
        .timeline {
            background: #e0e0e0;
            height: 60px;
            border-radius: 10px;
            position: relative;
            cursor: pointer;
            overflow: hidden;
        }
        
        .timeline-progress {
            background: linear-gradient(90deg, #667eea, #764ba2);
            height: 100%;
            width: 0%;
            transition: width 0.1s linear;
            position: relative;
        }
        
        .timeline-handle {
            position: absolute;
            top: -10px;
            width: 20px;
            height: 80px;
            background: #667eea;
            border-radius: 10px;
            cursor: ew-resize;
            z-index: 10;
            box-shadow: 0 2px 10px rgba(0,0,0,0.2);
        }
        
        .timeline-handle.start {
            left: 0%;
            background: #4caf50;
        }
        
        .timeline-handle.end {
            right: 0%;
            background: #f44336;
        }
        
        .timeline-handle::before {
            content: '◀';
            position: absolute;
            left: 2px;
            top: 50%;
            transform: translateY(-50%);
            color: white;
            font-size: 12px;
        }
        
        .timeline-handle.end::before {
            content: '▶';
            left: auto;
            right: 2px;
        }
        
        .timeline-markers {
            display: flex;
            justify-content: space-between;
            margin-top: 10px;
            color: #666;
            font-size: 12px;
        }
        
        .time-inputs {
            display: flex;
            gap: 20px;
            justify-content: center;
            margin: 20px 0;
            flex-wrap: wrap;
        }
        
        .time-input-group {
            display: flex;
            flex-direction: column;
            gap: 5px;
        }
        
        .time-input-group label {
            font-weight: 600;
            color: #667eea;
        }
        
        .time-input-group input {
            padding: 10px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 16px;
            width: 150px;
        }
        
        .trim-actions {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin-top: 20px;
        }
        
        .trim-btn {
            padding: 15px 30px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 600;
            transition: all 0.3s;
        }
        
        .trim-btn:hover:not(:disabled) {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
        
        .trim-btn:disabled {
            opacity: 0.5;
            cursor: not-allowed;
        }
        
        .clear-btn {
            background: #f44336;
        }
        
        /* Status Messages */
        .status {
            position: fixed;
            bottom: 20px;
            right: 20px;
            padding: 15px 25px;
            border-radius: 10px;
            color: white;
            font-weight: 600;
            z-index: 1000;
            animation: slideInRight 0.3s ease;
            display: none;
        }
        
        .status.success {
            background: #4caf50;
        }
        
        .status.error {
            background: #f44336;
        }
        
        .status.info {
            background: #2196f3;
        }
        
        @keyframes slideInRight {
            from {
                transform: translateX(100%);
                opacity: 0;
            }
            to {
                transform: translateX(0);
                opacity: 1;
            }
        }
        
        /* Loading Overlay */
        .loading-overlay {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0,0,0,0.8);
            display: none;
            justify-content: center;
            align-items: center;
            z-index: 2000;
            flex-direction: column;
        }
        
        .loading-overlay.show {
            display: flex;
        }
        
        .spinner {
            width: 50px;
            height: 50px;
            border: 4px solid #f3f3f3;
            border-top: 4px solid #667eea;
            border-radius: 50%;
            animation: spin 1s linear infinite;
        }
        
        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }
        
        .loading-text {
            color: white;
            margin-top: 20px;
            font-size: 18px;
        }
        
        /* Responsive */
        @media (max-width: 768px) {
            .container {
                padding: 10px;
            }
            
            .header h1 {
                font-size: 1.8em;
            }
            
            .info-grid {
                grid-template-columns: repeat(2, 1fr);
            }
            
            .timeline-handle {
                width: 15px;
                height: 60px;
                top: -5px;
            }
        }
        
        /* Footer */
        .footer {
            text-align: center;
            padding: 20px;
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            margin-top: 30px;
            color: #666;
        }
        
        .footer a {
            color: #667eea;
            text-decoration: none;
        }
        
        .footer a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Header -->
        <div class="header">
            <h1>🎬 Video Cutter - Professional Video Trimmer</h1>
            <p>Cut, trim, and extract video segments online. Free, fast, and no watermarks!</p>
        </div>
        
        <!-- Format Navigation -->
        <div class="format-nav">
            <a href="mp4-trimmer.jsp" class="format-btn">MP4 Cutter</a>
            <a href="mov-trimmer.jsp" class="format-btn">MOV Cutter</a>
            <a href="avi-trimmer.jsp" class="format-btn">AVI Cutter</a>
            <a href="mkv-trimmer.jsp" class="format-btn">MKV Cutter</a>
            <a href="webm-trimmer.jsp" class="format-btn">WEBM Cutter</a>
        </div>
        
        <!-- Upload Area -->
        <div class="upload-area" id="uploadArea">
            <div class="upload-icon">📹</div>
            <h3>Upload Your Video</h3>
            <p>Drag & drop or click to upload (Max: 500MB)</p>
            <p style="font-size: 12px; color: #999;">Supported: MP4, MOV, AVI, MKV, WEBM, FLV, WMV</p>
            <input type="file" id="videoInput" accept="video/*" style="display: none;">
            <button class="upload-btn" onclick="document.getElementById('videoInput').click()">Choose Video</button>
        </div>
        
        <!-- Video Info Panel -->
        <div class="info-panel" id="infoPanel">
            <div class="info-title">📊 Video Information</div>
            <div class="info-grid" id="infoGrid">
                <!-- Dynamic content -->
            </div>
        </div>
        
        <!-- Video Player -->
        <div class="video-container" id="videoContainer">
            <video id="videoPlayer" controls>
                Your browser does not support the video tag.
            </video>
            <div class="player-controls">
                <button class="control-btn" onclick="playVideo()">▶ Play</button>
                <button class="control-btn" onclick="pauseVideo()">⏸ Pause</button>
                <button class="control-btn" onclick="resetVideo()">🔄 Reset</button>
                <button class="control-btn" onclick="previewCut()">🎨 Preview Cut</button>
            </div>
        </div>
        
        <!-- Timeline Editor -->
        <div class="timeline-container" id="timelineContainer">
            <div class="info-title">✂️ Trim Editor</div>
            <div class="timeline-wrapper">
                <div class="timeline" id="timeline">
                    <div class="timeline-progress" id="timelineProgress"></div>
                    <div class="timeline-handle start" id="startHandle"></div>
                    <div class="timeline-handle end" id="endHandle"></div>
                </div>
                <div class="timeline-markers" id="timelineMarkers">
                    <span>00:00</span>
                    <span id="midMarker">00:00</span>
                    <span id="endMarker">00:00</span>
                </div>
            </div>
            
            <div class="time-inputs">
                <div class="time-input-group">
                    <label>Start Time</label>
                    <input type="text" id="startTime" placeholder="00:00" readonly>
                </div>
                <div class="time-input-group">
                    <label>Current Time</label>
                    <input type="text" id="currentTime" placeholder="00:00" readonly>
                </div>
                <div class="time-input-group">
                    <label>End Time</label>
                    <input type="text" id="endTime" placeholder="00:00" readonly>
                </div>
                <div class="time-input-group">
                    <label>Duration</label>
                    <input type="text" id="selectedDuration" placeholder="00:00" readonly>
                </div>
            </div>
            
            <div class="trim-actions">
                <button class="trim-btn" id="trimBtn" onclick="trimVideo()">✂️ EXTRACT VIDEO</button>
                <button class="trim-btn clear-btn" onclick="clearSession()">🗑️ Clear Session</button>
            </div>
        </div>
        
        <!-- Footer -->
        <div class="footer">
            <p>© 2024 Video Cutter - Professional Video Trimming Tool | <a href="about.jsp">About</a> | <a href="privacy.jsp">Privacy</a> | <a href="terms.jsp">Terms</a></p>
        </div>
    </div>
    
    <!-- Status Message -->
    <div class="status" id="status"></div>
    
    <!-- Loading Overlay -->
    <div class="loading-overlay" id="loadingOverlay">
        <div class="spinner"></div>
        <div class="loading-text">Processing your video...</div>
    </div>
    
    <script>
        let currentVideoInfo = null;
        let currentFile = null;
        let videoBlobUrl = null;
        let isDraggingStart = false;
        let isDraggingEnd = false;
        let currentStartPercent = 0;
        let currentEndPercent = 100;
        
        // DOM Elements
        const videoInput = document.getElementById('videoInput');
        const uploadArea = document.getElementById('uploadArea');
        const videoPlayer = document.getElementById('videoPlayer');
        const videoContainer = document.getElementById('videoContainer');
        const infoPanel = document.getElementById('infoPanel');
        const timelineContainer = document.getElementById('timelineContainer');
        const loadingOverlay = document.getElementById('loadingOverlay');
        const statusDiv = document.getElementById('status');
        
        // Upload handling
        videoInput.addEventListener('change', handleFileUpload);
        
        // Drag and drop
        uploadArea.addEventListener('dragover', (e) => {
            e.preventDefault();
            uploadArea.classList.add('drag-over');
        });
        
        uploadArea.addEventListener('dragleave', () => {
            uploadArea.classList.remove('drag-over');
        });
        
        uploadArea.addEventListener('drop', (e) => {
            e.preventDefault();
            uploadArea.classList.remove('drag-over');
            const files = e.dataTransfer.files;
            if (files.length > 0) {
                handleFile(files[0]);
            }
        });
        
        uploadArea.addEventListener('click', () => {
            videoInput.click();
        });
        
        async function handleFileUpload(event) {
            const file = event.target.files[0];
            if (file) {
                await handleFile(file);
            }
        }
        
        async function handleFile(file) {
            // Validate file type
            const validTypes = ['video/mp4', 'video/quicktime', 'video/x-msvideo', 'video/x-matroska', 'video/webm'];
            if (!validTypes.includes(file.type) && !file.name.match(/\.(mp4|mov|avi|mkv|webm|flv|wmv)$/i)) {
                showStatus('Invalid video format. Please upload MP4, MOV, AVI, MKV, or WEBM.', 'error');
                return;
            }
            
            // Validate file size (500MB max)
            if (file.size > 500 * 1024 * 1024) {
                showStatus('File too large. Maximum size is 500MB.', 'error');
                return;
            }
            
            showLoading(true);
            
            const formData = new FormData();
            formData.append('videoFile', file);
            
            try {
                const response = await fetch('upload', {
                    method: 'POST',
                    body: formData
                });
                
                const result = await response.json();
                
                if (result.success) {
                    currentVideoInfo = result.data;
                    showStatus('Video uploaded successfully!', 'success');
                    displayVideoInfo(currentVideoInfo);
                    setupVideoPlayer(file);
                    showLoading(false);
                } else {
                    showStatus('Upload failed: ' + result.error, 'error');
                    showLoading(false);
                }
            } catch (error) {
                showStatus('Upload error: ' + error.message, 'error');
                showLoading(false);
            }
        }
        
        function displayVideoInfo(info) {
            const infoGrid = document.getElementById('infoGrid');
            infoGrid.innerHTML = `
                <div class="info-card">
                    <div class="info-label">Filename</div>
                    <div class="info-value">${escapeHtml(info.fileName)}</div>
                </div>
                <div class="info-card">
                    <div class="info-label">Duration</div>
                    <div class="info-value">${info.durationFormatted || formatDuration(info.duration)}</div>
                </div>
                <div class="info-card">
                    <div class="info-label">Resolution</div>
                    <div class="info-value">${info.width || '?'}x${info.height || '?'}</div>
                </div>
                <div class="info-card">
                    <div class="info-label">File Size</div>
                    <div class="info-value">${info.fileSizeFormatted || formatFileSize(info.fileSize)}</div>
                </div>
                <div class="info-card">
                    <div class="info-label">Format</div>
                    <div class="info-value">${info.format || 'Unknown'}</div>
                </div>
                <div class="info-card">
                    <div class="info-label">Video Codec</div>
                    <div class="info-value">${info.videoCodec || 'Unknown'}</div>
                </div>
            `;
            
            infoPanel.classList.add('show');
            
            // Update timeline markers
            const duration = info.duration;
            document.getElementById('endMarker').textContent = formatDuration(duration);
            document.getElementById('midMarker').textContent = formatDuration(duration / 2);
            document.getElementById('endTime').value = formatDuration(duration);
        }
        
        function setupVideoPlayer(file) {
            if (videoBlobUrl) {
                URL.revokeObjectURL(videoBlobUrl);
            }
            
            videoBlobUrl = URL.createObjectURL(file);
            videoPlayer.src = videoBlobUrl;
            
            videoPlayer.addEventListener('loadedmetadata', () => {
                videoContainer.classList.add('show');
                timelineContainer.classList.add('show');
                initializeTimeline();
            });
            
            videoPlayer.addEventListener('timeupdate', () => {
                updateCurrentTime();
                updateTimelineProgress();
            });
        }
        
        function initializeTimeline() {
            const duration = currentVideoInfo.duration;
            const startHandle = document.getElementById('startHandle');
            const endHandle = document.getElementById('endHandle');
            const timeline = document.getElementById('timeline');
            
            // Set initial values
            currentStartPercent = 0;
            currentEndPercent = 100;
            updateHandlesPosition();
            
            // Handle drag events
            startHandle.addEventListener('mousedown', (e) => {
                isDraggingStart = true;
                e.preventDefault();
            });
            
            endHandle.addEventListener('mousedown', (e) => {
                isDraggingEnd = true;
                e.preventDefault();
            });
            
            document.addEventListener('mousemove', (e) => {
                if (isDraggingStart) {
                    const rect = timeline.getBoundingClientRect();
                    let percent = ((e.clientX - rect.left) / rect.width) * 100;
                    percent = Math.max(0, Math.min(percent, currentEndPercent - 5));
                    currentStartPercent = percent;
                    updateHandlesPosition();
                    updateTimeInputs();
                } else if (isDraggingEnd) {
                    const rect = timeline.getBoundingClientRect();
                    let percent = ((e.clientX - rect.left) / rect.width) * 100;
                    percent = Math.max(currentStartPercent + 5, Math.min(100, percent));
                    currentEndPercent = percent;
                    updateHandlesPosition();
                    updateTimeInputs();
                }
            });
            
            document.addEventListener('mouseup', () => {
                isDraggingStart = false;
                isDraggingEnd = false;
            });
            
            // Click on timeline to seek
            timeline.addEventListener('click', (e) => {
                const rect = timeline.getBoundingClientRect();
                const percent = (e.clientX - rect.left) / rect.width;
                const time = percent * duration;
                videoPlayer.currentTime = time;
            });
        }
        
        function updateHandlesPosition() {
            const startHandle = document.getElementById('startHandle');
            const endHandle = document.getElementById('endHandle');
            startHandle.style.left = currentStartPercent + '%';
            endHandle.style.right = (100 - currentEndPercent) + '%';
        }
        
        function updateTimelineProgress() {
            if (!videoPlayer.duration) return;
            const percent = (videoPlayer.currentTime / videoPlayer.duration) * 100;
            document.getElementById('timelineProgress').style.width = percent + '%';
        }
        
        function updateCurrentTime() {
            const currentTime = videoPlayer.currentTime;
            document.getElementById('currentTime').value = formatDuration(currentTime);
        }
        
        function updateTimeInputs() {
            const duration = currentVideoInfo.duration;
            const startTime = (currentStartPercent / 100) * duration;
            const endTime = (currentEndPercent / 100) * duration;
            const selectedDur = endTime - startTime;
            
            document.getElementById('startTime').value = formatDuration(startTime);
            document.getElementById('endTime').value = formatDuration(endTime);
            document.getElementById('selectedDuration').value = formatDuration(selectedDur);
        }
        
        function playVideo() {
            videoPlayer.play();
        }
        
        function pauseVideo() {
            videoPlayer.pause();
        }
        
        function resetVideo() {
            videoPlayer.currentTime = 0;
            videoPlayer.play();
        }
        
        function previewCut() {
            const startTime = (currentStartPercent / 100) * currentVideoInfo.duration;
            videoPlayer.currentTime = startTime;
            videoPlayer.play();
            
            const endTime = (currentEndPercent / 100) * currentVideoInfo.duration;
            const checkInterval = setInterval(() => {
                if (videoPlayer.currentTime >= endTime) {
                    videoPlayer.pause();
                    clearInterval(checkInterval);
                }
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
                const response = await fetch('trim', {
                    method: 'POST',
                    body: formData
                });
                
                const result = await response.json();
                
                if (result.success) {
                    showStatus('Video trimmed successfully! Click download to save.', 'success');
                    
                    // Show download button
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
            const existingDownload = document.getElementById('downloadBtn');
            
            if (!existingDownload) {
                const downloadBtn = document.createElement('button');
                downloadBtn.id = 'downloadBtn';
                downloadBtn.className = 'trim-btn';
                downloadBtn.style.background = '#4caf50';
                downloadBtn.innerHTML = '📥 DOWNLOAD TRIMMED VIDEO';
                downloadBtn.onclick = downloadVideo;
                trimActions.appendChild(downloadBtn);
            }
        }
        
        async function downloadVideo() {
            try {
                const response = await fetch('download');
                if (response.ok) {
                    const blob = await response.blob();
                    const url = window.URL.createObjectURL(blob);
                    const a = document.createElement('a');
                    a.href = url;
                    a.download = 'trimmed_video.mp4';
                    document.body.appendChild(a);
                    a.click();
                    document.body.removeChild(a);
                    window.URL.revokeObjectURL(url);
                    showStatus('Download started!', 'success');
                } else {
                    showStatus('Download failed', 'error');
                }
            } catch (error) {
                showStatus('Download error: ' + error.message, 'error');
            }
        }
        
        async function clearSession() {
            showLoading(true);
            try {
                const response = await fetch('clear', {
                    method: 'POST'
                });
                const result = await response.json();
                
                if (result.success) {
                    // Reset UI
                    currentVideoInfo = null;
                    videoPlayer.src = '';
                    videoContainer.classList.remove('show');
                    timelineContainer.classList.remove('show');
                    infoPanel.classList.remove('show');
                    
                    // Remove download button
                    const downloadBtn = document.getElementById('downloadBtn');
                    if (downloadBtn) downloadBtn.remove();
                    
                    // Reset handles
                    currentStartPercent = 0;
                    currentEndPercent = 100;
                    updateHandlesPosition();
                    
                    // Clear file input
                    videoInput.value = '';
                    
                    showStatus('Session cleared successfully!', 'success');
                }
            } catch (error) {
                showStatus('Clear failed: ' + error.message, 'error');
            } finally {
                showLoading(false);
            }
        }
        
        // Utility Functions
        function formatDuration(seconds) {
            if (isNaN(seconds)) return '00:00';
            const hours = Math.floor(seconds / 3600);
            const minutes = Math.floor((seconds % 3600) / 60);
            const secs = Math.floor(seconds % 60);
            
            if (hours > 0) {
                return `${hours.toString().padStart(2, '0')}:${minutes.toString().padStart(2, '0')}:${secs.toString().padStart(2, '0')}`;
            }
            return `${minutes.toString().padStart(2, '0')}:${secs.toString().padStart(2, '0')}`;
        }
        
        function formatFileSize(bytes) {
            if (bytes >= 1024 * 1024 * 1024) {
                return (bytes / (1024 * 1024 * 1024)).toFixed(2) + ' GB';
            } else if (bytes >= 1024 * 1024) {
                return (bytes / (1024 * 1024)).toFixed(2) + ' MB';
            } else if (bytes >= 1024) {
                return (bytes / 1024).toFixed(2) + ' KB';
            }
            return bytes + ' B';
        }
        
        function escapeHtml(text) {
            const div = document.createElement('div');
            div.textContent = text;
            return div.innerHTML;
        }
        
        function showStatus(message, type) {
            statusDiv.textContent = message;
            statusDiv.className = `status ${type}`;
            statusDiv.style.display = 'block';
            
            setTimeout(() => {
                statusDiv.style.display = 'none';
            }, 3000);
        }
        
        function showLoading(show) {
            if (show) {
                loadingOverlay.classList.add('show');
            } else {
                loadingOverlay.classList.remove('show');
            }
        }
    </script>
</body>
</html>