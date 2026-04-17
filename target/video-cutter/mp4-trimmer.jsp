<!DOCTYPE html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>MP4 Video Cutter - Trim MP4 Videos Online | Professional Video Trimmer</title>
    <meta name="description" content="Free online MP4 video cutter. Trim, cut, and extract MP4 video segments with precise frame accuracy. No watermark, fast processing.">
    <meta name="keywords" content="MP4 cutter, video trimmer, cut MP4 online, MP4 editor">
    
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
        
        /* Header Styles */
        .main-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 15px 0;
            box-shadow: 0 2px 20px rgba(0,0,0,0.1);
            position: sticky;
            top: 0;
            z-index: 100;
        }
        
        .header-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }
        
        .logo h2 {
            color: white;
            margin: 0;
            font-size: 1.8em;
        }
        
        .logo p {
            color: rgba(255,255,255,0.8);
            font-size: 12px;
        }
        
        .nav-links {
            display: flex;
            list-style: none;
            gap: 20px;
            flex-wrap: wrap;
        }
        
        .nav-links a {
            color: white;
            text-decoration: none;
            padding: 8px 15px;
            border-radius: 20px;
            transition: all 0.3s;
            font-weight: 500;
        }
        
        .nav-links a:hover, .nav-links a.active {
            background: rgba(255,255,255,0.2);
            transform: translateY(-2px);
        }
        
        /* Container */
        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 20px;
        }
        
        /* Format Badge */
        .format-badge {
            display: inline-block;
            background: #ff6b6b;
            color: white;
            padding: 8px 20px;
            border-radius: 30px;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 20px;
        }
        
        /* Upload Area */
        .upload-area {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 50px;
            text-align: center;
            border: 3px dashed #667eea;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-bottom: 30px;
        }
        
        .upload-area:hover, .upload-area.drag-over {
            border-color: #764ba2;
            background: rgba(255, 255, 255, 1);
            transform: scale(1.01);
        }
        
        .upload-icon {
            font-size: 70px;
            margin-bottom: 20px;
        }
        
        .upload-area h3 {
            color: #667eea;
            margin-bottom: 10px;
            font-size: 24px;
        }
        
        .upload-area p {
            color: #666;
            margin-bottom: 20px;
        }
        
        .upload-btn {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 14px 35px;
            border: none;
            border-radius: 30px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 600;
            transition: transform 0.3s;
        }
        
        .upload-btn:hover {
            transform: translateY(-2px);
        }
        
        /* Info Panel */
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
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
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
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 15px;
        }
        
        .info-card {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 12px;
            text-align: center;
            transition: transform 0.3s;
        }
        
        .info-card:hover {
            transform: translateY(-3px);
        }
        
        .info-label {
            font-size: 11px;
            color: #999;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 8px;
        }
        
        .info-value {
            font-size: 16px;
            font-weight: 600;
            color: #333;
            word-break: break-word;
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
            border-radius: 12px;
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
            padding: 10px 25px;
            background: #667eea;
            color: white;
            border: none;
            border-radius: 30px;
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
            width: 24px;
            height: 80px;
            background: #667eea;
            border-radius: 12px;
            cursor: ew-resize;
            z-index: 10;
            box-shadow: 0 2px 15px rgba(0,0,0,0.2);
            transition: box-shadow 0.2s;
        }
        
        .timeline-handle:hover {
            box-shadow: 0 2px 20px rgba(0,0,0,0.3);
        }
        
        .timeline-handle.start {
            left: 0%;
            background: #4caf50;
        }
        
        .timeline-handle.end {
            right: 0%;
            background: #f44336;
        }
        
        .timeline-handle.start::before {
            content: '◀';
            position: absolute;
            left: 6px;
            top: 50%;
            transform: translateY(-50%);
            color: white;
            font-size: 14px;
        }
        
        .timeline-handle.end::before {
            content: '▶';
            position: absolute;
            right: 6px;
            top: 50%;
            transform: translateY(-50%);
            color: white;
            font-size: 14px;
        }
        
        .timeline-markers {
            display: flex;
            justify-content: space-between;
            margin-top: 15px;
            color: #666;
            font-size: 13px;
            font-weight: 500;
        }
        
        .time-inputs {
            display: flex;
            gap: 20px;
            justify-content: center;
            margin: 25px 0;
            flex-wrap: wrap;
        }
        
        .time-input-group {
            display: flex;
            flex-direction: column;
            gap: 8px;
            text-align: center;
        }
        
        .time-input-group label {
            font-weight: 600;
            color: #667eea;
            font-size: 12px;
        }
        
        .time-input-group input {
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            font-size: 16px;
            width: 130px;
            text-align: center;
            font-family: monospace;
            font-weight: 600;
            background: #f8f9fa;
        }
        
        .trim-actions {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin-top: 25px;
            flex-wrap: wrap;
        }
        
        .trim-btn {
            padding: 14px 35px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 40px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 700;
            transition: all 0.3s;
        }
        
        .trim-btn:hover:not(:disabled) {
            transform: translateY(-2px);
            box-shadow: 0 5px 20px rgba(0,0,0,0.2);
        }
        
        .trim-btn:disabled {
            opacity: 0.5;
            cursor: not-allowed;
        }
        
        .clear-btn {
            background: #f44336;
        }
        
        .clear-btn:hover {
            background: #d32f2f;
        }
        
        .download-btn {
            background: #4caf50;
        }
        
        .download-btn:hover {
            background: #45a049;
        }
        
        /* Status Message */
        .status {
            position: fixed;
            bottom: 20px;
            right: 20px;
            padding: 15px 25px;
            border-radius: 12px;
            color: white;
            font-weight: 600;
            z-index: 1000;
            animation: slideInRight 0.3s ease;
            display: none;
            box-shadow: 0 5px 20px rgba(0,0,0,0.2);
        }
        
        .status.success { background: #4caf50; }
        .status.error { background: #f44336; }
        .status.info { background: #2196f3; }
        
        @keyframes slideInRight {
            from { transform: translateX(100%); opacity: 0; }
            to { transform: translateX(0); opacity: 1; }
        }
        
        /* Loading Overlay */
        .loading-overlay {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0,0,0,0.85);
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
            width: 60px;
            height: 60px;
            border: 5px solid #f3f3f3;
            border-top: 5px solid #667eea;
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
        
        /* Footer */
        .main-footer {
            background: #2c3e50;
            color: white;
            padding: 40px 0 20px 0;
            margin-top: 50px;
        }
        
        .footer-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 20px;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 30px;
        }
        
        .footer-section h4 {
            margin-bottom: 15px;
            color: #667eea;
        }
        
        .footer-section p, .footer-section a {
            color: #bdc3c7;
            text-decoration: none;
            line-height: 1.8;
        }
        
        .footer-section a:hover {
            color: white;
        }
        
        .copyright {
            text-align: center;
            padding-top: 30px;
            margin-top: 30px;
            border-top: 1px solid #34495e;
            color: #bdc3c7;
            font-size: 14px;
        }
        
        /* Responsive */
        @media (max-width: 768px) {
            .container { padding: 15px; }
            .upload-area { padding: 30px; }
            .info-grid { grid-template-columns: repeat(2, 1fr); }
            .timeline-handle { width: 18px; height: 70px; top: -8px; }
            .time-input-group input { width: 100px; font-size: 14px; }
            .header-container { flex-direction: column; text-align: center; }
            .nav-links { justify-content: center; }
        }
    </style>
</head>
<body>

<!-- Header -->
<header class="main-header">
    <div class="header-container">
        <div class="logo">
            <a href="${pageContext.request.contextPath}/" style="text-decoration: none;">
                <h2>🎬 VideoCutter</h2>
            </a>
            <p>Professional Video Trimmer</p>
        </div>
        <nav>
            <ul class="nav-links">
                <li><a href="${pageContext.request.contextPath}/">Home</a></li>
                <li><a href="${pageContext.request.contextPath}/trim/mp4" class="active">MP4</a></li>
                <li><a href="${pageContext.request.contextPath}/trim/mov">MOV</a></li>
                <li><a href="${pageContext.request.contextPath}/trim/avi">AVI</a></li>
                <li><a href="${pageContext.request.contextPath}/trim/mkv">MKV</a></li>
                <li><a href="${pageContext.request.contextPath}/trim/webm">WEBM</a></li>
                <li><a href="${pageContext.request.contextPath}/about">About</a></li>
            </ul>
        </nav>
    </div>
</header>

<div class="container">
    <!-- Format Badge -->
    <div style="text-align: center;">
        <span class="format-badge">🎥 MP4 FORMAT</span>
    </div>
    
    <!-- Upload Area -->
    <div class="upload-area" id="uploadArea" 
         ondragover="event.preventDefault(); document.getElementById('uploadArea').classList.add('drag-over');"
         ondragleave="document.getElementById('uploadArea').classList.remove('drag-over');"
         ondrop="event.preventDefault(); document.getElementById('uploadArea').classList.remove('drag-over'); handleDrop(event);"
         onclick="document.getElementById('videoInput').click();">
        <div class="upload-icon">📹</div>
        <h3>Upload MP4 Video</h3>
        <p>Drag & drop or click to upload (Max: 500MB)</p>
        <p style="font-size: 12px; color: #999;">Supported: MP4 (H.264/H.265)</p>
        <input type="file" id="videoInput" accept="video/mp4" style="display: none;" onchange="handleFileSelect(this)">
        <button class="upload-btn" onclick="document.getElementById('videoInput').click()">Choose MP4 File</button>
    </div>
    
    <!-- Video Info Panel -->
    <div class="info-panel" id="infoPanel">
        <div class="info-title">📊 MP4 Video Information</div>
        <div class="info-grid" id="infoGrid"></div>
    </div>
    
    <!-- Video Player -->
    <div class="video-container" id="videoContainer">
        <video id="videoPlayer" controls></video>
        <div class="player-controls">
            <button class="control-btn" onclick="playVideo()">▶ Play</button>
            <button class="control-btn" onclick="pauseVideo()">⏸ Pause</button>
            <button class="control-btn" onclick="resetVideo()">🔄 Reset</button>
            <button class="control-btn" onclick="previewCut()">🎨 Preview Cut</button>
        </div>
    </div>
    
    <!-- Timeline Editor -->
    <div class="timeline-container" id="timelineContainer">
        <div class="info-title">✂️ Trim MP4 Video</div>
        <div class="timeline-wrapper">
            <div class="timeline" id="timeline" onclick="seekToPosition(event)">
                <div class="timeline-progress" id="timelineProgress"></div>
                <div class="timeline-handle start" id="startHandle" 
                     onmousedown="startDragStart(event)"></div>
                <div class="timeline-handle end" id="endHandle" 
                     onmousedown="startDragEnd(event)"></div>
            </div>
            <div class="timeline-markers">
                <span>00:00</span>
                <span id="midMarker">00:00</span>
                <span id="endMarker">00:00</span>
            </div>
        </div>
        
        <div class="time-inputs">
            <div class="time-input-group">
                <label>🎚️ Start Time</label>
                <input type="text" id="startTime" readonly>
            </div>
            <div class="time-input-group">
                <label>⏵ Current Time</label>
                <input type="text" id="currentTime" readonly>
            </div>
            <div class="time-input-group">
                <label>⏹️ End Time</label>
                <input type="text" id="endTime" readonly>
            </div>
            <div class="time-input-group">
                <label>⏱️ Selected Duration</label>
                <input type="text" id="selectedDuration" readonly>
            </div>
        </div>
        
        <div class="trim-actions" id="trimActions">
            <button class="trim-btn" onclick="trimVideo()">✂️ EXTRACT MP4</button>
            <button class="trim-btn clear-btn" onclick="clearSession()">🗑️ Clear Session</button>
        </div>
    </div>
</div>

<!-- Footer -->
<footer class="main-footer">
    <div class="footer-container">
        <div class="footer-section">
            <h4>VideoCutter</h4>
            <p>Professional online video trimming tool. Cut, trim, and extract video segments with precision.</p>
        </div>
        <div class="footer-section">
            <h4>Quick Links</h4>
            <p><a href="${pageContext.request.contextPath}/">Home</a></p>
            <p><a href="${pageContext.request.contextPath}/trim/mp4">MP4 Cutter</a></p>
            <p><a href="${pageContext.request.contextPath}/about">About Us</a></p>
            <p><a href="${pageContext.request.contextPath}/contact">Contact</a></p>
        </div>
        <div class="footer-section">
            <h4>Supported Formats</h4>
            <p>✓ MP4 (H.264/H.265)</p>
            <p>✓ MOV (QuickTime)</p>
            <p>✓ AVI (Windows Video)</p>
            <p>✓ MKV (Matroska)</p>
            <p>✓ WEBM (Web Video)</p>
        </div>
        <div class="footer-section">
            <h4>Contact</h4>
            <p>📧 support@videocutter.com</p>
            <p>💬 24/7 Live Support</p>
            <p>🌐 www.videocutter.com</p>
        </div>
    </div>
    <div class="copyright">
        <p>&copy; 2024 VideoCutter - Professional Video Trimming Tool. All rights reserved.</p>
    </div>
</footer>

<!-- Status Message -->
<div class="status" id="status"></div>

<!-- Loading Overlay -->
<div class="loading-overlay" id="loadingOverlay">
    <div class="spinner"></div>
    <div class="loading-text">Processing your MP4 video...</div>
</div>

<script>
    // Get base URL for API calls
    const baseUrl = window.location.origin + '${pageContext.request.contextPath}';
    
    // Global variables
    let currentVideoInfo = null;
    let currentFile = null;
    let videoBlobUrl = null;
    let isDraggingStart = false;
    let isDraggingEnd = false;
    let currentStartPercent = 0;
    let currentEndPercent = 100;
    let dragStartX = 0;
    
    // Drag handle functions
    function startDragStart(event) {
        isDraggingStart = true;
        event.preventDefault();
        document.addEventListener('mousemove', onMouseMove);
        document.addEventListener('mouseup', onMouseUp);
    }
    
    function startDragEnd(event) {
        isDraggingEnd = true;
        event.preventDefault();
        document.addEventListener('mousemove', onMouseMove);
        document.addEventListener('mouseup', onMouseUp);
    }
    
    function onMouseMove(event) {
        const timeline = document.getElementById('timeline');
        const rect = timeline.getBoundingClientRect();
        let percent = ((event.clientX - rect.left) / rect.width) * 100;
        percent = Math.max(0, Math.min(100, percent));
        
        if (isDraggingStart) {
            percent = Math.max(0, Math.min(percent, currentEndPercent - 5));
            currentStartPercent = percent;
            updateHandles();
            updateTimeInputs();
        } else if (isDraggingEnd) {
            percent = Math.max(currentStartPercent + 5, Math.min(100, percent));
            currentEndPercent = percent;
            updateHandles();
            updateTimeInputs();
        }
    }
    
    function onMouseUp() {
        isDraggingStart = false;
        isDraggingEnd = false;
        document.removeEventListener('mousemove', onMouseMove);
        document.removeEventListener('mouseup', onMouseUp);
    }
    
    // Seek to position on timeline click
    function seekToPosition(event) {
        if (!currentVideoInfo) return;
        const timeline = document.getElementById('timeline');
        const rect = timeline.getBoundingClientRect();
        const percent = (event.clientX - rect.left) / rect.width;
        const time = percent * currentVideoInfo.duration;
        document.getElementById('videoPlayer').currentTime = time;
    }
    
    // Handle file drop
    function handleDrop(event) {
        const files = event.dataTransfer.files;
        if (files.length > 0) {
            uploadFile(files[0]);
        }
    }
    
    // Handle file select
    async function handleFileSelect(input) {
        const file = input.files[0];
        if (file) {
            await uploadFile(file);
        }
    }
    
    // Upload file function
    async function uploadFile(file) {
        // Validate MP4 format
        if (!file.type.includes('mp4') && !file.name.toLowerCase().endsWith('.mp4')) {
            showStatus('Please upload a valid MP4 file', 'error');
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
            const response = await fetch(baseUrl + '/api/upload', {
                method: 'POST',
                body: formData
            });
            
            const result = await response.json();
            
            if (result.success) {
                currentVideoInfo = result.data;
                currentFile = file;
                showStatus('MP4 uploaded successfully!', 'success');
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
    
    // Display video information
    function displayVideoInfo(info) {
        const infoGrid = document.getElementById('infoGrid');
        infoGrid.innerHTML = `
            <div class="info-card"><div class="info-label">Filename</div><div class="info-value">${escapeHtml(info.fileName)}</div></div>
            <div class="info-card"><div class="info-label">Duration</div><div class="info-value">${formatDuration(info.duration)}</div></div>
            <div class="info-card"><div class="info-label">Resolution</div><div class="info-value">${info.width || '?'}x${info.height || '?'}</div></div>
            <div class="info-card"><div class="info-label">File Size</div><div class="info-value">${formatFileSize(info.fileSize)}</div></div>
            <div class="info-card"><div class="info-label">Format</div><div class="info-value">${info.format || 'MP4'}</div></div>
            <div class="info-card"><div class="info-label">Video Codec</div><div class="info-value">${info.videoCodec || 'H.264'}</div></div>
        `;
        
        document.getElementById('infoPanel').classList.add('show');
        document.getElementById('endMarker').textContent = formatDuration(info.duration);
        document.getElementById('midMarker').textContent = formatDuration(info.duration / 2);
        document.getElementById('endTime').value = formatDuration(info.duration);
        
        // Reset trim handles
        currentStartPercent = 0;
        currentEndPercent = 100;
        updateHandles();
        updateTimeInputs();
    }
    
    // Setup video player
    function setupVideoPlayer(file) {
        if (videoBlobUrl) URL.revokeObjectURL(videoBlobUrl);
        videoBlobUrl = URL.createObjectURL(file);
        const videoPlayer = document.getElementById('videoPlayer');
        videoPlayer.src = videoBlobUrl;
        
        videoPlayer.addEventListener('loadedmetadata', () => {
            document.getElementById('videoContainer').classList.add('show');
            document.getElementById('timelineContainer').classList.add('show');
        });
        
        videoPlayer.addEventListener('timeupdate', () => {
            document.getElementById('currentTime').value = formatDuration(videoPlayer.currentTime);
            updateTimelineProgress();
        });
    }
    
    // Update timeline progress
    function updateTimelineProgress() {
        const videoPlayer = document.getElementById('videoPlayer');
        if (!videoPlayer.duration) return;
        const percent = (videoPlayer.currentTime / videoPlayer.duration) * 100;
        document.getElementById('timelineProgress').style.width = percent + '%';
    }
    
    // Update handle positions
    function updateHandles() {
        document.getElementById('startHandle').style.left = currentStartPercent + '%';
        document.getElementById('endHandle').style.right = (100 - currentEndPercent) + '%';
    }
    
    // Update time inputs
    function updateTimeInputs() {
        if (!currentVideoInfo) return;
        const duration = currentVideoInfo.duration;
        const startTime = (currentStartPercent / 100) * duration;
        const endTime = (currentEndPercent / 100) * duration;
        const selectedDur = endTime - startTime;
        
        document.getElementById('startTime').value = formatDuration(startTime);
        document.getElementById('endTime').value = formatDuration(endTime);
        document.getElementById('selectedDuration').value = formatDuration(selectedDur);
    }
    
    // Video controls
    function playVideo() {
        document.getElementById('videoPlayer').play();
    }
    
    function pauseVideo() {
        document.getElementById('videoPlayer').pause();
    }
    
    function resetVideo() {
        const videoPlayer = document.getElementById('videoPlayer');
        videoPlayer.currentTime = 0;
        videoPlayer.play();
    }
    
    // Preview cut segment
    function previewCut() {
        if (!currentVideoInfo) {
            showStatus('Please upload a video first', 'error');
            return;
        }
        const startTime = (currentStartPercent / 100) * currentVideoInfo.duration;
        const endTime = (currentEndPercent / 100) * currentVideoInfo.duration;
        const videoPlayer = document.getElementById('videoPlayer');
        videoPlayer.currentTime = startTime;
        videoPlayer.play();
        const checkInterval = setInterval(() => {
            if (videoPlayer.currentTime >= endTime) {
                videoPlayer.pause();
                clearInterval(checkInterval);
            }
        }, 100);
    }
    
    // Trim video
    async function trimVideo() {
        if (!currentVideoInfo) {
            showStatus('Please upload a video first', 'error');
            return;
        }
        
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
            const response = await fetch(baseUrl + '/api/trim', {
                method: 'POST',
                body: formData
            });
            
            const result = await response.json();
            
            if (result.success) {
                showStatus('MP4 trimmed successfully! Click download to save.', 'success');
                showDownloadButton();
            } else {
                showStatus('Trim failed: ' + (result.error || 'Unknown error'), 'error');
            }
        } catch (error) {
            showStatus('Trim error: ' + error.message, 'error');
        } finally {
            showLoading(false);
        }
    }
    
    // Show download button
    function showDownloadButton() {
        const trimActions = document.getElementById('trimActions');
        if (!document.getElementById('downloadBtn')) {
            const downloadBtn = document.createElement('button');
            downloadBtn.id = 'downloadBtn';
            downloadBtn.className = 'trim-btn download-btn';
            downloadBtn.innerHTML = '📥 DOWNLOAD TRIMMED MP4';
            downloadBtn.onclick = () => {
                window.location.href = baseUrl + '/api/download';
            };
            trimActions.appendChild(downloadBtn);
        }
    }
    
    // Clear session
    async function clearSession() {
        showLoading(true);
        try {
            await fetch(baseUrl + '/api/clear', { method: 'POST' });
            
            currentVideoInfo = null;
            currentFile = null;
            
            const videoPlayer = document.getElementById('videoPlayer');
            videoPlayer.src = '';
            
            document.getElementById('videoContainer').classList.remove('show');
            document.getElementById('timelineContainer').classList.remove('show');
            document.getElementById('infoPanel').classList.remove('show');
            
            const downloadBtn = document.getElementById('downloadBtn');
            if (downloadBtn) downloadBtn.remove();
            
            document.getElementById('videoInput').value = '';
            
            currentStartPercent = 0;
            currentEndPercent = 100;
            updateHandles();
            updateTimeInputs();
            
            showStatus('Session cleared successfully!', 'success');
        } catch (error) {
            showStatus('Clear failed: ' + error.message, 'error');
        } finally {
            showLoading(false);
        }
    }
    
    // Utility functions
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
        setTimeout(() => {
            statusDiv.style.display = 'none';
        }, 3000);
    }
    
    function showLoading(show) {
        const overlay = document.getElementById('loadingOverlay');
        if (show) {
            overlay.classList.add('show');
        } else {
            overlay.classList.remove('show');
        }
    }
</script>
</body>
</html>