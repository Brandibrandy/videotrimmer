<!DOCTYPE html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes, viewport-fit=cover">
    <title>MP4 Video Cutter - Trim MP4 Videos Online | Professional Video Trimmer</title>
    <meta name="description" content="Free online MP4 video cutter. Trim, cut, and extract MP4 video segments with precise frame accuracy. No watermark, fast processing.">
    <meta name="theme-color" content="#667eea">
    
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            color: #333;
        }
        
        /* Modern Container */
        .video-container-wrapper {
            max-width: 1400px;
            margin: 0 auto;
            padding: 20px;
        }
        
        /* Format Badge */
        .format-badge {
            display: inline-block;
            background: linear-gradient(135deg, #ff6b6b, #ee5a24);
            color: white;
            padding: 8px 24px;
            border-radius: 40px;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 25px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            letter-spacing: 1px;
        }
        
        /* Upload Section */
        .upload-section {
            background: rgba(255,255,255,0.98);
            border-radius: 28px;
            padding: 50px;
            text-align: center;
            border: 3px dashed #667eea;
            cursor: pointer;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            margin-bottom: 30px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.1);
        }
        
        .upload-section:hover {
            border-color: #764ba2;
            background: white;
            transform: translateY(-5px);
            box-shadow: 0 20px 50px rgba(0,0,0,0.15);
        }
        
        .upload-section.hidden {
            display: none;
        }
        
        .upload-icon {
            font-size: 80px;
            margin-bottom: 20px;
            animation: float 3s ease-in-out infinite;
        }
        
        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-10px); }
        }
        
        .upload-section h3 {
            background: linear-gradient(135deg, #667eea, #764ba2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 10px;
            font-size: 28px;
        }
        
        .upload-section p {
            color: #666;
            margin-bottom: 25px;
        }
        
        .upload-btn {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 14px 40px;
            border: none;
            border-radius: 50px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 600;
            transition: all 0.3s;
            box-shadow: 0 4px 15px rgba(102,126,234,0.4);
        }
        
        .upload-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(102,126,234,0.5);
        }
        
        /* Info Panel */
        .info-panel {
            background: rgba(255,255,255,0.98);
            border-radius: 24px;
            padding: 25px;
            margin-bottom: 30px;
            display: none;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            animation: slideUp 0.5s ease;
        }
        
        .info-panel.show {
            display: block;
        }
        
        @keyframes slideUp {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .info-title {
            font-size: 1.4em;
            font-weight: 700;
            margin-bottom: 20px;
            color: #667eea;
            border-left: 4px solid #667eea;
            padding-left: 15px;
        }
        
        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
        }
        
        .info-card {
            background: linear-gradient(135deg, #f8f9fa, #fff);
            padding: 18px;
            border-radius: 16px;
            text-align: center;
            transition: all 0.3s;
            border: 1px solid rgba(102,126,234,0.1);
        }
        
        .info-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
            border-color: rgba(102,126,234,0.3);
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
            font-weight: 700;
            color: #333;
            word-break: break-word;
        }
        
        /* Video Player Section */
        .video-player-section {
            background: rgba(0,0,0,0.95);
            border-radius: 24px;
            padding: 20px;
            margin-bottom: 30px;
            display: none;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
        }
        
        .video-player-section.show {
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
            border-radius: 16px;
            background: black;
            box-shadow: 0 5px 20px rgba(0,0,0,0.3);
        }
        
        .player-controls {
            display: flex;
            justify-content: center;
            gap: 12px;
            margin-top: 20px;
            flex-wrap: wrap;
        }
        
        .control-btn {
            padding: 10px 24px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
            border: none;
            border-radius: 40px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
            transition: all 0.3s;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            min-width: 80px;
        }
        
        .control-btn:active {
            transform: scale(0.96);
        }
        
        /* Timeline Section - Mobile Optimized */
        .timeline-section {
            background: rgba(255,255,255,0.98);
            border-radius: 24px;
            padding: 20px;
            margin-bottom: 30px;
            display: none;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }
        
        .timeline-section.show {
            display: block;
            animation: slideUp 0.5s ease;
        }
        
        .timeline-wrapper {
            position: relative;
            margin: 20px 0;
        }
        
        .timeline {
            background: #e8e8e8;
            height: 60px;
            border-radius: 40px;
            position: relative;
            cursor: pointer;
            overflow: hidden;
            box-shadow: inset 0 2px 5px rgba(0,0,0,0.1);
            touch-action: none;
        }
        
        .timeline-progress {
            background: linear-gradient(90deg, #667eea, #764ba2);
            height: 100%;
            width: 0%;
            transition: width 0.05s linear;
            position: relative;
            border-radius: 40px;
        }
        
        .timeline-handle {
            position: absolute;
            top: -12px;
            width: 32px;
            height: 84px;
            background: white;
            border-radius: 20px;
            cursor: ew-resize;
            touch-action: none;
            z-index: 10;
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
            border: 2px solid;
            transition: box-shadow 0.2s;
        }
        
        /* Larger touch targets for mobile */
        .timeline-handle::after {
            content: '';
            position: absolute;
            top: -20px;
            left: -20px;
            right: -20px;
            bottom: -20px;
            background: transparent;
        }
        
        .timeline-handle.start {
            left: 0%;
            background: #4caf50;
            border-color: #388e3c;
        }
        
        .timeline-handle.end {
            right: 0%;
            background: #f44336;
            border-color: #d32f2f;
        }
        
        .timeline-handle.start::before {
            content: '◀';
            position: absolute;
            left: 10px;
            top: 50%;
            transform: translateY(-50%);
            color: white;
            font-size: 14px;
        }
        
        .timeline-handle.end::before {
            content: '▶';
            position: absolute;
            right: 10px;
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
            font-size: 12px;
            font-weight: 500;
            padding: 0 5px;
        }
        
        /* Time Inputs - Mobile Optimized */
        .time-inputs {
            display: flex;
            gap: 12px;
            justify-content: center;
            margin: 20px 0;
            flex-wrap: wrap;
        }
        
        .time-input-group {
            display: flex;
            flex-direction: column;
            gap: 6px;
            text-align: center;
            flex: 1;
            min-width: 70px;
        }
        
        .time-input-group label {
            font-weight: 700;
            color: #667eea;
            font-size: 10px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        
        .time-input-group input {
            padding: 10px 8px;
            border: 2px solid #e0e0e0;
            border-radius: 12px;
            font-size: 14px;
            width: 100%;
            min-width: 80px;
            text-align: center;
            font-family: monospace;
            font-weight: 600;
            background: #f8f9fa;
            transition: all 0.3s;
        }
        
        /* Action Buttons */
        .trim-actions {
            display: flex;
            gap: 12px;
            justify-content: center;
            margin-top: 20px;
            flex-wrap: wrap;
        }
        
        .trim-btn {
            padding: 14px 28px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 50px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 700;
            transition: all 0.3s;
            box-shadow: 0 4px 15px rgba(102,126,234,0.4);
            flex: 1;
            min-width: 140px;
        }
        
        .trim-btn:active {
            transform: scale(0.96);
        }
        
        .clear-btn {
            background: linear-gradient(135deg, #f44336, #d32f2f);
            box-shadow: 0 4px 15px rgba(244,67,54,0.3);
        }
        
        .download-btn {
            background: linear-gradient(135deg, #4caf50, #45a049);
            box-shadow: 0 4px 15px rgba(76,175,80,0.3);
        }
        
        /* Status Message */
        .status {
            position: fixed;
            bottom: 20px;
            left: 20px;
            right: 20px;
            padding: 14px 20px;
            border-radius: 50px;
            color: white;
            font-weight: 600;
            z-index: 1000;
            animation: slideInUp 0.3s ease;
            display: none;
            box-shadow: 0 5px 20px rgba(0,0,0,0.2);
            text-align: center;
            font-size: 14px;
        }
        
        @keyframes slideInUp {
            from { transform: translateY(100%); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }
        
        .status.success { background: linear-gradient(135deg, #4caf50, #45a049); }
        .status.error { background: linear-gradient(135deg, #f44336, #d32f2f); }
        .status.info { background: linear-gradient(135deg, #2196f3, #1976d2); }
        
        /* Loading Overlay */
        .loading-overlay {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0,0,0,0.9);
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
            border: 4px solid rgba(255,255,255,0.2);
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
            margin-top: 15px;
            font-size: 16px;
            font-weight: 500;
        }
        
        /* Uploaded File Info Bar */
        .uploaded-file-bar {
            background: linear-gradient(135deg, #667eea, #764ba2);
            border-radius: 60px;
            padding: 12px 20px;
            margin-bottom: 25px;
            display: none;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 12px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }
        
        .uploaded-file-bar.show {
            display: flex;
            animation: slideDown 0.4s ease;
        }
        
        @keyframes slideDown {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .file-info-text {
            color: white;
            font-size: 13px;
            display: flex;
            align-items: center;
            gap: 8px;
            flex-wrap: wrap;
            word-break: break-all;
        }
        
        .file-name {
            font-weight: 700;
            background: rgba(255,255,255,0.2);
            padding: 4px 10px;
            border-radius: 30px;
            font-size: 12px;
            max-width: 200px;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
        }
        
        .new-upload-btn {
            background: white;
            color: #667eea;
            padding: 8px 18px;
            border-radius: 40px;
            border: none;
            cursor: pointer;
            font-weight: 600;
            font-size: 12px;
            transition: all 0.3s;
        }
        
        .new-upload-btn:active {
            transform: scale(0.95);
        }
        
        /* Mobile Specific Styles */
        @media (max-width: 768px) {
            .video-container-wrapper {
                padding: 12px;
            }
            
            .upload-section {
                padding: 30px 20px;
            }
            
            .upload-icon {
                font-size: 60px;
            }
            
            .upload-section h3 {
                font-size: 22px;
            }
            
            .upload-btn {
                padding: 12px 30px;
                font-size: 14px;
            }
            
            .info-grid {
                grid-template-columns: repeat(2, 1fr);
                gap: 10px;
            }
            
            .info-card {
                padding: 12px;
            }
            
            .info-value {
                font-size: 13px;
            }
            
            .info-label {
                font-size: 9px;
            }
            
            .timeline {
                height: 50px;
            }
            
            .timeline-handle {
                width: 28px;
                height: 74px;
                top: -12px;
            }
            
            .timeline-handle.start::before,
            .timeline-handle.end::before {
                font-size: 12px;
            }
            
            .time-inputs {
                gap: 8px;
            }
            
            .time-input-group input {
                font-size: 12px;
                padding: 8px 4px;
                min-width: 65px;
            }
            
            .time-input-group label {
                font-size: 9px;
            }
            
            .control-btn {
                padding: 8px 16px;
                font-size: 12px;
                min-width: 65px;
            }
            
            .trim-btn {
                padding: 12px 20px;
                font-size: 13px;
                min-width: 120px;
            }
            
            .player-controls {
                gap: 8px;
            }
            
            .file-name {
                max-width: 150px;
                font-size: 11px;
            }
            
            .file-info-text {
                font-size: 11px;
            }
            
            .status {
                left: 15px;
                right: 15px;
                bottom: 15px;
                padding: 12px 18px;
                font-size: 13px;
            }
        }
        
        /* Small phones */
        @media (max-width: 480px) {
            .info-grid {
                grid-template-columns: 1fr;
            }
            
            .time-inputs {
                flex-direction: row;
                flex-wrap: wrap;
            }
            
            .time-input-group {
                min-width: calc(50% - 8px);
            }
            
            .trim-actions {
                flex-direction: column;
            }
            
            .trim-btn {
                width: 100%;
            }
            
            .player-controls {
                flex-direction: row;
                flex-wrap: wrap;
            }
            
            .control-btn {
                flex: 1;
                text-align: center;
            }
            
            .uploaded-file-bar {
                flex-direction: column;
                text-align: center;
                border-radius: 20px;
            }
            
            .file-info-text {
                justify-content: center;
            }
            
            .file-name {
                max-width: none;
                white-space: normal;
                word-break: break-all;
            }
        }
        
        /* Touch-friendly adjustments */
        @media (hover: none) and (pointer: coarse) {
            .timeline-handle {
                width: 36px;
                height: 80px;
            }
            
            .control-btn, .trim-btn, .upload-btn, .new-upload-btn {
                -webkit-tap-highlight-color: transparent;
            }
        }
    </style>
</head>
<body>

<%@ include file="header.jsp" %>

<div class="video-container-wrapper">
    <div style="text-align: center;">
        <span class="format-badge">🎥 MP4 FORMAT</span>
    </div>
    
    <!-- Upload Section -->
    <div class="upload-section" id="uploadSection">
        <div class="upload-icon">📹</div>
        <h3>Upload MP4 Video</h3>
        <p>Tap or drag & drop to upload (Max: 500MB)</p>
        <p style="font-size: 12px; color: #999;">Supported: MP4 (H.264/H.265)</p>
        
        <label for="videoInput" class="upload-btn" style="display: inline-block; cursor: pointer;">Choose MP4 File</label>
        <input type="file" id="videoInput" name="videoFile" accept="video/mp4" style="display: none;">
    </div>
    
    <!-- Uploaded File Info Bar -->
    <div class="uploaded-file-bar" id="uploadedFileBar">
        <div class="file-info-text">
            <span>✅ Uploaded:</span>
            <span class="file-name" id="uploadedFileName"></span>
            <span id="uploadedFileSize"></span>
        </div>
        <button class="new-upload-btn" onclick="showUploadSectionAgain()">➕ Upload New Video</button>
    </div>
    
    <!-- Video Info Panel -->
    <div class="info-panel" id="infoPanel">
        <div class="info-title">📊 MP4 Video Information</div>
        <div class="info-grid" id="infoGrid"></div>
    </div>
    
    <!-- Video Player Section -->
    <div class="video-player-section" id="videoPlayerSection">
        <video id="videoPlayer" controls playsinline></video>
        <div class="player-controls">
            <button type="button" class="control-btn" onclick="playVideo()">▶ Play</button>
            <button type="button" class="control-btn" onclick="pauseVideo()">⏸ Pause</button>
            <button type="button" class="control-btn" onclick="resetVideo()">🔄 Reset</button>
            <button type="button" class="control-btn" onclick="previewCut()">🎨 Preview</button>
        </div>
    </div>
    
    <!-- Timeline Section -->
    <div class="timeline-section" id="timelineSection">
        <div class="info-title">✂️ Trim MP4 Video</div>
        <div class="timeline-wrapper">
            <div class="timeline" id="timeline" onclick="seekToPosition(event)" ontouchstart="seekToPositionTouch(event)">
                <div class="timeline-progress" id="timelineProgress"></div>
                <div class="timeline-handle start" id="startHandle" 
                     onmousedown="startDragStart(event)" 
                     ontouchstart="startDragStartTouch(event)"></div>
                <div class="timeline-handle end" id="endHandle" 
                     onmousedown="startDragEnd(event)" 
                     ontouchstart="startDragEndTouch(event)"></div>
            </div>
            <div class="timeline-markers">
                <span>00:00</span>
                <span id="midMarker">00:00</span>
                <span id="endMarker">00:00</span>
            </div>
        </div>
        
        <div class="time-inputs">
            <div class="time-input-group">
                <label for="startTime">🎚️ Start</label>
                <input type="text" id="startTime" readonly>
            </div>
            <div class="time-input-group">
                <label for="currentTime">⏵ Current</label>
                <input type="text" id="currentTime" readonly>
            </div>
            <div class="time-input-group">
                <label for="endTime">⏹️ End</label>
                <input type="text" id="endTime" readonly>
            </div>
            <div class="time-input-group">
                <label for="selectedDuration">⏱️ Duration</label>
                <input type="text" id="selectedDuration" readonly>
            </div>
        </div>
        
        <div class="trim-actions" id="trimActions">
            <button type="button" class="trim-btn" onclick="trimVideo()">✂️ EXTRACT MP4</button>
            <button type="button" class="trim-btn clear-btn" onclick="clearSession()">🗑️ Clear</button>
        </div>
    </div>
</div>

<div class="status" id="status"></div>
<div class="loading-overlay" id="loadingOverlay">
    <div class="spinner"></div>
    <div class="loading-text">Processing your MP4 video...</div>
</div>

<%@ include file="footer.jsp" %>

<script>
// <![CDATA[
    var currentVideoInfo = null;
    var currentFile = null;
    var videoBlobUrl = null;
    var isDraggingStart = false;
    var isDraggingEnd = false;
    var currentStartPercent = 0;
    var currentEndPercent = 100;
    
    var videoInput = document.getElementById('videoInput');
    var uploadSection = document.getElementById('uploadSection');
    var uploadedFileBar = document.getElementById('uploadedFileBar');
    var uploadedFileNameSpan = document.getElementById('uploadedFileName');
    var uploadedFileSizeSpan = document.getElementById('uploadedFileSize');
    var videoPlayer = document.getElementById('videoPlayer');
    var infoPanel = document.getElementById('infoPanel');
    var videoPlayerSection = document.getElementById('videoPlayerSection');
    var timelineSection = document.getElementById('timelineSection');
    
    function showUploadSectionAgain() {
        uploadSection.classList.remove('hidden');
        uploadedFileBar.classList.remove('show');
        videoInput.value = '';
        clearSession();
    }
    
    videoInput.addEventListener('change', function(event) {
        var file = event.target.files[0];
        if (file) {
            uploadFile(file);
        }
    });
    
    var uploadArea = document.getElementById('uploadSection');
    uploadArea.addEventListener('dragover', function(e) {
        e.preventDefault();
        uploadArea.style.borderColor = '#764ba2';
    });
    
    uploadArea.addEventListener('dragleave', function() {
        uploadArea.style.borderColor = '#667eea';
    });
    
    uploadArea.addEventListener('drop', function(e) {
        e.preventDefault();
        uploadArea.style.borderColor = '#667eea';
        var files = e.dataTransfer.files;
        if (files.length > 0) {
            uploadFile(files[0]);
        }
    });
    
    uploadArea.addEventListener('click', function() {
        videoInput.click();
    });
    
    var startHandle = document.getElementById('startHandle');
    var endHandle = document.getElementById('endHandle');
    var timeline = document.getElementById('timeline');
    
    // Mouse events
    startHandle.onmousedown = function(e) {
        isDraggingStart = true;
        e.preventDefault();
    };
    
    endHandle.onmousedown = function(e) {
        isDraggingEnd = true;
        e.preventDefault();
    };
    
    // Touch events for mobile
    function startDragStartTouch(e) {
        isDraggingStart = true;
        e.preventDefault();
        var touch = e.touches[0];
        onTouchMove(touch);
    }
    
    function startDragEndTouch(e) {
        isDraggingEnd = true;
        e.preventDefault();
        var touch = e.touches[0];
        onTouchMove(touch);
    }
    
    function onTouchMove(touch) {
        if (!currentVideoInfo) return;
        var rect = timeline.getBoundingClientRect();
        var percent = ((touch.clientX - rect.left) / rect.width) * 100;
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
    
    document.addEventListener('touchmove', function(e) {
        if (isDraggingStart || isDraggingEnd) {
            e.preventDefault();
            var touch = e.touches[0];
            onTouchMove(touch);
        }
    });
    
    document.onmousemove = function(e) {
        if (!currentVideoInfo) return;
        var rect = timeline.getBoundingClientRect();
        var percent = ((e.clientX - rect.left) / rect.width) * 100;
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
    };
    
    document.onmouseup = function() {
        isDraggingStart = false;
        isDraggingEnd = false;
    };
    
    document.addEventListener('touchend', function() {
        isDraggingStart = false;
        isDraggingEnd = false;
    });
    
    timeline.onclick = function(e) {
        if (!currentVideoInfo) return;
        var rect = timeline.getBoundingClientRect();
        var percent = (e.clientX - rect.left) / rect.width;
        videoPlayer.currentTime = percent * currentVideoInfo.duration;
    };
    
    function seekToPositionTouch(e) {
        if (!currentVideoInfo) return;
        e.preventDefault();
        var touch = e.touches[0];
        var rect = timeline.getBoundingClientRect();
        var percent = (touch.clientX - rect.left) / rect.width;
        videoPlayer.currentTime = percent * currentVideoInfo.duration;
    }
    
    function seekToPosition(event) {
        if (!currentVideoInfo) return;
        var rect = timeline.getBoundingClientRect();
        var percent = (event.clientX - rect.left) / rect.width;
        videoPlayer.currentTime = percent * currentVideoInfo.duration;
    }
    
    function startDragStart(event) {
        isDraggingStart = true;
        event.preventDefault();
    }
    
    function startDragEnd(event) {
        isDraggingEnd = true;
        event.preventDefault();
    }
    
    async function uploadFile(file) {
        if (!file.type.includes('mp4') && !file.name.toLowerCase().endsWith('.mp4')) {
            showStatus('Please upload a valid MP4 file', 'error');
            return;
        }
        
        if (file.size > 500 * 1024 * 1024) {
            showStatus('File too large. Maximum size is 500MB.', 'error');
            return;
        }
        
        showLoading(true);
        
        var formData = new FormData();
        formData.append('videoFile', file);
        
        try {
            var response = await fetch('/api/upload', {
                method: 'POST',
                body: formData
            });
            
            var result = await response.json();
            
            if (result.success) {
                currentVideoInfo = result.data;
                currentFile = file;
                
                uploadSection.classList.add('hidden');
                uploadedFileNameSpan.textContent = file.name;
                uploadedFileSizeSpan.textContent = formatFileSize(file.size);
                uploadedFileBar.classList.add('show');
                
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
    
    function displayVideoInfo(info) {
        var infoGrid = document.getElementById('infoGrid');
        var html = '';
        html += '<div class="info-card"><div class="info-label">Filename</div><div class="info-value">' + escapeHtml(info.fileName) + '</div></div>';
        html += '<div class="info-card"><div class="info-label">Duration</div><div class="info-value">' + formatDuration(info.duration) + '</div></div>';
        html += '<div class="info-card"><div class="info-label">Resolution</div><div class="info-value">' + (info.width || '?') + 'x' + (info.height || '?') + '</div></div>';
        html += '<div class="info-card"><div class="info-label">File Size</div><div class="info-value">' + formatFileSize(info.fileSize) + '</div></div>';
        html += '<div class="info-card"><div class="info-label">Format</div><div class="info-value">' + (info.format || 'MP4') + '</div></div>';
        html += '<div class="info-card"><div class="info-label">Codec</div><div class="info-value">' + (info.videoCodec || 'H.264') + '</div></div>';
        infoGrid.innerHTML = html;
        
        infoPanel.classList.add('show');
        document.getElementById('endMarker').textContent = formatDuration(info.duration);
        document.getElementById('midMarker').textContent = formatDuration(info.duration / 2);
        document.getElementById('endTime').value = formatDuration(info.duration);
        
        currentStartPercent = 0;
        currentEndPercent = 100;
        updateHandles();
        updateTimeInputs();
    }
    
    function setupVideoPlayer(file) {
        if (videoBlobUrl) URL.revokeObjectURL(videoBlobUrl);
        videoBlobUrl = URL.createObjectURL(file);
        videoPlayer.src = videoBlobUrl;
        
        videoPlayer.onloadedmetadata = function() {
            videoPlayerSection.classList.add('show');
            timelineSection.classList.add('show');
        };
        
        videoPlayer.ontimeupdate = function() {
            document.getElementById('currentTime').value = formatDuration(videoPlayer.currentTime);
            updateTimelineProgress();
        };
    }
    
    function updateTimelineProgress() {
        if (!videoPlayer.duration) return;
        var percent = (videoPlayer.currentTime / videoPlayer.duration) * 100;
        document.getElementById('timelineProgress').style.width = percent + '%';
    }
    
    function updateHandles() {
        startHandle.style.left = currentStartPercent + '%';
        endHandle.style.right = (100 - currentEndPercent) + '%';
    }
    
    function updateTimeInputs() {
        if (!currentVideoInfo) return;
        var duration = currentVideoInfo.duration;
        var startTime = (currentStartPercent / 100) * duration;
        var endTime = (currentEndPercent / 100) * duration;
        var selectedDur = endTime - startTime;
        
        document.getElementById('startTime').value = formatDuration(startTime);
        document.getElementById('endTime').value = formatDuration(endTime);
        document.getElementById('selectedDuration').value = formatDuration(selectedDur);
    }
    
    function playVideo() { videoPlayer.play(); }
    function pauseVideo() { videoPlayer.pause(); }
    function resetVideo() { videoPlayer.currentTime = 0; videoPlayer.play(); }
    
    function previewCut() {
        if (!currentVideoInfo) { showStatus('Please upload a video first', 'error'); return; }
        var startTime = (currentStartPercent / 100) * currentVideoInfo.duration;
        var endTime = (currentEndPercent / 100) * currentVideoInfo.duration;
        videoPlayer.currentTime = startTime;
        videoPlayer.play();
        var checkInterval = setInterval(function() {
            if (videoPlayer.currentTime >= endTime) {
                videoPlayer.pause();
                clearInterval(checkInterval);
            }
        }, 100);
    }
    
    async function trimVideo() {
        if (!currentVideoInfo) { showStatus('Please upload a video first', 'error'); return; }
        
        var startTime = (currentStartPercent / 100) * currentVideoInfo.duration;
        var endTime = (currentEndPercent / 100) * currentVideoInfo.duration;
        
        if (endTime - startTime < 0.5) {
            showStatus('Selected segment too short. Minimum 0.5 seconds.', 'error');
            return;
        }
        
        showLoading(true);
        
        var formData = new FormData();
        formData.append('startTime', startTime);
        formData.append('endTime', endTime);
        
        try {
            var response = await fetch('/api/trim', { method: 'POST', body: formData });
            var result = await response.json();
            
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
    
    function showDownloadButton() {
        var trimActions = document.getElementById('trimActions');
        if (!document.getElementById('downloadBtn')) {
            var downloadBtn = document.createElement('button');
            downloadBtn.id = 'downloadBtn';
            downloadBtn.className = 'trim-btn download-btn';
            downloadBtn.innerHTML = '📥 DOWNLOAD TRIMMED MP4';
            downloadBtn.onclick = function() { window.location.href = '/api/download'; };
            trimActions.appendChild(downloadBtn);
        }
    }
    
    async function clearSession() {
        showLoading(true);
        try {
            await fetch('/api/clear', { method: 'POST' });
            currentVideoInfo = null;
            videoPlayer.src = '';
            videoPlayerSection.classList.remove('show');
            timelineSection.classList.remove('show');
            infoPanel.classList.remove('show');
            var btn = document.getElementById('downloadBtn');
            if (btn) btn.remove();
            videoInput.value = '';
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
    
    function formatDuration(seconds) {
        if (isNaN(seconds)) return '00:00';
        var mins = Math.floor(seconds / 60);
        var secs = Math.floor(seconds % 60);
        return mins.toString().padStart(2, '0') + ':' + secs.toString().padStart(2, '0');
    }
    
    function formatFileSize(bytes) {
        if (bytes >= 1024 * 1024 * 1024) return (bytes / (1024 * 1024 * 1024)).toFixed(2) + ' GB';
        if (bytes >= 1024 * 1024) return (bytes / (1024 * 1024)).toFixed(2) + ' MB';
        if (bytes >= 1024) return (bytes / 1024).toFixed(2) + ' KB';
        return bytes + ' B';
    }
    
    function escapeHtml(text) { 
        var div = document.createElement('div'); 
        div.textContent = text; 
        return div.innerHTML; 
    }
    
    function showStatus(message, type) {
        var statusDiv = document.getElementById('status');
        statusDiv.textContent = message;
        statusDiv.className = 'status ' + type;
        statusDiv.style.display = 'block';
        setTimeout(function() { 
            statusDiv.style.display = 'none'; 
        }, 3000);
    }
    
    function showLoading(show) {
        var overlay = document.getElementById('loadingOverlay');
        if (show) overlay.classList.add('show');
        else overlay.classList.remove('show');
    }
// ]]>
</script>
</body>
</html>