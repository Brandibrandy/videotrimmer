<!DOCTYPE html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes, viewport-fit=cover">
    <title>AVI Video Cutter - Trim AVI Videos Online | Professional Video Trimmer</title>
    <meta name="description" content="Free online AVI video cutter. Trim, cut, and extract AVI video segments with precise frame accuracy. No watermark, fast processing.">
    <meta name="theme-color" content="#667eea">
    
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            color: #333;
        }
        
        .video-container-wrapper {
            max-width: 1400px;
            margin: 0 auto;
            padding: 20px;
        }
        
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
        
        .upload-section {
            background: rgba(255,255,255,0.98);
            border-radius: 28px;
            padding: 50px;
            text-align: center;
            border: 3px dashed #667eea;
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
        
        .timeline-section {
            background: rgba(255,255,255,0.98);
            border-radius: 24px;
            padding: 0;
            margin-bottom: 30px;
            display: none;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        
        .timeline-section.show {
            display: block;
            animation: slideUp 0.5s ease;
        }
        
        @keyframes slideUp {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .video-info-header {
            background: rgba(102,126,234,0.08);
            padding: 10px 20px;
            border-bottom: 1px solid rgba(102,126,234,0.15);
        }
        
        .video-info-header h3 {
            font-size: 0.8em;
            font-weight: 600;
            margin-bottom: 6px;
            color: #667eea;
            display: flex;
            align-items: center;
            gap: 6px;
        }
        
        .video-info-header h3::before {
            content: '🎬';
            font-size: 0.9em;
        }
        
        .info-stats {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            row-gap: 5px;
        }
        
        .info-stat {
            display: flex;
            align-items: center;
            gap: 4px;
            font-size: 11px;
            color: #555;
            background: rgba(102,126,234,0.05);
            padding: 3px 10px;
            border-radius: 20px;
        }
        
        .info-stat .stat-label {
            font-weight: 500;
            opacity: 0.7;
        }
        
        .info-stat .stat-value {
            font-weight: 600;
            color: #333;
        }
        
        .trim-content {
            padding: 20px;
        }
        
        .trim-title {
            font-size: 1.1em;
            font-weight: 700;
            margin-bottom: 15px;
            color: #667eea;
            border-left: 4px solid #667eea;
            padding-left: 12px;
            display: flex;
            align-items: center;
            gap: 6px;
        }
        
        .trim-title::before {
            content: '✂️';
        }
        
        .timeline-wrapper {
            position: relative;
            margin: 15px 0;
        }
        
        .timeline {
            background: #e8e8e8;
            height: 55px;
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
            top: -10px;
            width: 30px;
            height: 75px;
            background: white;
            border-radius: 20px;
            cursor: ew-resize;
            touch-action: none;
            z-index: 10;
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
            border: 2px solid;
            transition: box-shadow 0.2s;
        }
        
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
            left: 9px;
            top: 50%;
            transform: translateY(-50%);
            color: white;
            font-size: 12px;
        }
        
        .timeline-handle.end::before {
            content: '▶';
            position: absolute;
            right: 9px;
            top: 50%;
            transform: translateY(-50%);
            color: white;
            font-size: 12px;
        }
        
        .timeline-markers {
            display: flex;
            justify-content: space-between;
            margin-top: 12px;
            color: #666;
            font-size: 11px;
            font-weight: 500;
            padding: 0 5px;
        }
        
        .time-inputs {
            display: flex;
            gap: 10px;
            justify-content: center;
            margin: 15px 0;
            flex-wrap: wrap;
        }
        
        .time-input-group {
            display: flex;
            flex-direction: column;
            gap: 4px;
            text-align: center;
            flex: 1;
            min-width: 65px;
        }
        
        .time-input-group label {
            font-weight: 700;
            color: #667eea;
            font-size: 9px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        
        .time-input-group input {
            padding: 8px 6px;
            border: 2px solid #e0e0e0;
            border-radius: 12px;
            font-size: 13px;
            width: 100%;
            min-width: 70px;
            text-align: center;
            font-family: monospace;
            font-weight: 600;
            background: #f8f9fa;
        }
        
        .trim-actions {
            display: flex;
            gap: 12px;
            justify-content: center;
            margin-top: 15px;
            flex-wrap: wrap;
        }
        
        .trim-btn {
            padding: 12px 24px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 50px;
            cursor: pointer;
            font-size: 13px;
            font-weight: 700;
            transition: all 0.3s;
            box-shadow: 0 4px 15px rgba(102,126,234,0.4);
            flex: 1;
            min-width: 130px;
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
        
        .status {
            position: fixed;
            bottom: 20px;
            left: 20px;
            right: 20px;
            padding: 12px 20px;
            border-radius: 50px;
            color: white;
            font-weight: 600;
            z-index: 1000;
            animation: slideInUp 0.3s ease;
            display: none;
            box-shadow: 0 5px 20px rgba(0,0,0,0.2);
            text-align: center;
            font-size: 13px;
        }
        
        @keyframes slideInUp {
            from { transform: translateY(100%); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }
        
        .status.success { background: linear-gradient(135deg, #4caf50, #45a049); }
        .status.error { background: linear-gradient(135deg, #f44336, #d32f2f); }
        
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
            width: 45px;
            height: 45px;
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
            margin-top: 12px;
            font-size: 14px;
            font-weight: 500;
        }
        
        .uploaded-file-bar {
            background: linear-gradient(135deg, #667eea, #764ba2);
            border-radius: 60px;
            padding: 10px 18px;
            margin-bottom: 25px;
            display: none;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 10px;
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
            font-size: 12px;
            display: flex;
            align-items: center;
            gap: 6px;
            flex-wrap: wrap;
            word-break: break-all;
        }
        
        .file-name {
            font-weight: 700;
            background: rgba(255,255,255,0.2);
            padding: 3px 8px;
            border-radius: 30px;
            font-size: 11px;
            max-width: 180px;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
        }
        
        .new-upload-btn {
            background: white;
            color: #667eea;
            padding: 6px 16px;
            border-radius: 40px;
            border: none;
            cursor: pointer;
            font-weight: 600;
            font-size: 11px;
            transition: all 0.3s;
        }
        
        .new-upload-btn:active {
            transform: scale(0.95);
        }
        
        .avi-badge {
            background: linear-gradient(135deg, #e91e63, #c2185b);
        }
        
        @media (max-width: 768px) {
            .video-container-wrapper { padding: 12px; }
            .upload-section { padding: 30px 20px; }
            .upload-icon { font-size: 60px; }
            .upload-section h3 { font-size: 22px; }
            .upload-btn { padding: 12px 30px; font-size: 14px; }
            .timeline { height: 48px; }
            .timeline-handle { width: 28px; height: 68px; top: -10px; }
            .control-btn { padding: 8px 16px; font-size: 12px; min-width: 65px; }
            .trim-btn { padding: 10px 18px; font-size: 12px; min-width: 110px; }
            .file-name { max-width: 130px; font-size: 10px; }
            .info-stat { font-size: 10px; padding: 2px 8px; }
            .time-input-group input { font-size: 12px; min-width: 60px; }
        }
        
        @media (max-width: 480px) {
            .time-inputs { flex-direction: row; flex-wrap: wrap; }
            .time-input-group { min-width: calc(50% - 6px); }
            .trim-actions { flex-direction: column; }
            .trim-btn { width: 100%; }
            .player-controls { flex-direction: row; flex-wrap: wrap; }
            .control-btn { flex: 1; text-align: center; }
            .uploaded-file-bar { flex-direction: column; text-align: center; border-radius: 20px; }
            .file-info-text { justify-content: center; }
            .file-name { max-width: none; white-space: normal; word-break: break-all; }
            .info-stats { justify-content: center; }
        }
        
        @media (hover: none) and (pointer: coarse) {
            .timeline-handle { width: 36px; height: 72px; }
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
        <span class="format-badge avi-badge">🎥 AVI FORMAT</span>
    </div>
    
    <div class="upload-section" id="uploadSection">
        <div class="upload-icon">🎞️</div>
        <h3>Upload AVI Video</h3>
        <p>Tap or drag & drop to upload (Max: 500MB)</p>
        <p style="font-size: 12px; color: #999;">Supported: AVI (Audio Video Interleave)</p>
        
        <input type="file" id="videoInput" name="videoFile" accept="video/x-msvideo,.avi" style="display: none;">
        <button class="upload-btn" id="manualUploadBtn" type="button">Choose AVI File</button>
    </div>
    
    <div class="uploaded-file-bar" id="uploadedFileBar">
        <div class="file-info-text">
            <span>✅ Uploaded:</span>
            <span class="file-name" id="uploadedFileName"></span>
            <span id="uploadedFileSize"></span>
        </div>
        <button class="new-upload-btn" id="newUploadBtn">➕ Upload New Video</button>
    </div>
    
    <div class="video-player-section" id="videoPlayerSection">
        <video id="videoPlayer" controls playsinline></video>
        <div class="player-controls">
            <button type="button" class="control-btn" id="playBtn">▶ Play</button>
            <button type="button" class="control-btn" id="pauseBtn">⏸ Pause</button>
            <button type="button" class="control-btn" id="resetBtn">🔄 Reset</button>
            <button type="button" class="control-btn" id="previewBtn">🎨 Preview</button>
        </div>
    </div>
    
    <div class="timeline-section" id="timelineSection">
        <div class="video-info-header" id="videoInfoHeader" style="display: none;">
            <h3>Video Information</h3>
            <div class="info-stats" id="infoStats"></div>
        </div>
        
        <div class="trim-content">
            <div class="trim-title">Trim AVI Video</div>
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
                <button type="button" class="trim-btn" id="extractBtn">✂️ EXTRACT AVI</button>
                <button type="button" class="trim-btn clear-btn" id="clearSessionBtn">🗑️ Clear</button>
            </div>
        </div>
    </div>
</div>

<div class="status" id="status"></div>
<div class="loading-overlay" id="loadingOverlay">
    <div class="spinner"></div>
    <div class="loading-text">Processing your AVI video...</div>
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
    var manualUploadBtn = document.getElementById('manualUploadBtn');
    var newUploadBtn = document.getElementById('newUploadBtn');
    var uploadedFileBar = document.getElementById('uploadedFileBar');
    var uploadedFileNameSpan = document.getElementById('uploadedFileName');
    var uploadedFileSizeSpan = document.getElementById('uploadedFileSize');
    var videoPlayer = document.getElementById('videoPlayer');
    var videoPlayerSection = document.getElementById('videoPlayerSection');
    var timelineSection = document.getElementById('timelineSection');
    var videoInfoHeader = document.getElementById('videoInfoHeader');
    var infoStats = document.getElementById('infoStats');
    var extractBtn = document.getElementById('extractBtn');
    var clearSessionBtn = document.getElementById('clearSessionBtn');
    
    // Video control buttons
    var playBtn = document.getElementById('playBtn');
    var pauseBtn = document.getElementById('pauseBtn');
    var resetBtn = document.getElementById('resetBtn');
    var previewBtn = document.getElementById('previewBtn');
    
    // Video control functions
    function playVideo() {
        if (videoPlayer) {
            videoPlayer.play();
            console.log('Play clicked');
        }
    }
    
    function pauseVideo() {
        if (videoPlayer) {
            videoPlayer.pause();
            console.log('Pause clicked');
        }
    }
    
    function resetVideo() {
        if (videoPlayer) {
            videoPlayer.currentTime = 0;
            videoPlayer.play();
            console.log('Reset clicked');
        }
    }
    
    // Attach button event listeners
    if (playBtn) {
        playBtn.addEventListener('click', playVideo);
    }
    if (pauseBtn) {
        pauseBtn.addEventListener('click', pauseVideo);
    }
    if (resetBtn) {
        resetBtn.addEventListener('click', resetVideo);
    }
    
    function openFilePicker() {
        videoInput.click();
    }
    
    manualUploadBtn.addEventListener('click', function(e) {
        e.stopPropagation();
        openFilePicker();
    });
    
    uploadSection.addEventListener('click', function(e) {
        if (e.target === manualUploadBtn || manualUploadBtn.contains(e.target)) {
            return;
        }
        openFilePicker();
    });
    
    newUploadBtn.addEventListener('click', function() {
        showUploadSectionAgain();
    });
    
    extractBtn.addEventListener('click', function() {
        trimVideo();
    });
    
    clearSessionBtn.addEventListener('click', function() {
        clearSession();
    });
    
    videoInput.addEventListener('change', function(event) {
        var file = event.target.files[0];
        if (file) {
            uploadFile(file);
        }
    });
    
    uploadSection.addEventListener('dragover', function(e) {
        e.preventDefault();
        uploadSection.style.borderColor = '#764ba2';
    });
    
    uploadSection.addEventListener('dragleave', function() {
        uploadSection.style.borderColor = '#667eea';
    });
    
    uploadSection.addEventListener('drop', function(e) {
        e.preventDefault();
        uploadSection.style.borderColor = '#667eea';
        var files = e.dataTransfer.files;
        if (files.length > 0) {
            uploadFile(files[0]);
        }
    });
    
    function showUploadSectionAgain() {
        uploadSection.classList.remove('hidden');
        uploadedFileBar.classList.remove('show');
        videoInput.value = '';
        clearSession();
    }
    
    var startHandle = document.getElementById('startHandle');
    var endHandle = document.getElementById('endHandle');
    var timeline = document.getElementById('timeline');
    
    startHandle.onmousedown = function(e) {
        isDraggingStart = true;
        e.preventDefault();
    };
    
    endHandle.onmousedown = function(e) {
        isDraggingEnd = true;
        e.preventDefault();
    };
    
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
        var isValidAvi = file.type.includes('x-msvideo') || 
                         file.name.toLowerCase().endsWith('.avi') ||
                         file.type === 'video/x-msvideo';
        
        if (!isValidAvi) {
            showStatus('Please upload a valid AVI file', 'error');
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
                uploadedFileNameSpan.textContent = file.name.length > 35 ? file.name.substring(0, 32) + '...' : file.name;
                uploadedFileSizeSpan.textContent = formatFileSize(file.size);
                uploadedFileBar.classList.add('show');
                
                showStatus('AVI uploaded successfully!', 'success');
                displayVideoInfoInHeader(currentVideoInfo);
                setupVideoPlayer(file);
                
                // Show the sections
                videoPlayerSection.classList.add('show');
                timelineSection.classList.add('show');
                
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
    
    function displayVideoInfoInHeader(info) {
        var html = '';
        html += '<div class="info-stat"><span class="stat-label">📹</span><span class="stat-value">' + escapeHtml(info.fileName.length > 25 ? info.fileName.substring(0, 22) + '...' : info.fileName) + '</span></div>';
        html += '<div class="info-stat"><span class="stat-label">⏱️</span><span class="stat-value">' + formatDuration(info.duration) + '</span></div>';
        html += '<div class="info-stat"><span class="stat-label">📐</span><span class="stat-value">' + (info.width || '?') + 'x' + (info.height || '?') + '</span></div>';
        html += '<div class="info-stat"><span class="stat-label">💾</span><span class="stat-value">' + formatFileSize(info.fileSize) + '</span></div>';
        html += '<div class="info-stat"><span class="stat-label">🎞️</span><span class="stat-value">' + (info.format || 'AVI') + '</span></div>';
        
        infoStats.innerHTML = html;
        videoInfoHeader.style.display = 'block';
        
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
            console.log('Video metadata loaded');
            videoPlayerSection.classList.add('show');
            timelineSection.classList.add('show');
        };
        
        videoPlayer.ontimeupdate = function() {
            document.getElementById('currentTime').value = formatDuration(videoPlayer.currentTime);
            updateTimelineProgress();
        };
        
        videoPlayer.onerror = function(e) {
            console.error('Video error:', e);
            showStatus('Error loading video', 'error');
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
    
    // Preview cut function
    function previewCut() {
        if (!currentVideoInfo) { 
            showStatus('Please upload a video first', 'error'); 
            return; 
        }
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
        console.log('Preview cut from', startTime, 'to', endTime);
    }
    
    // Attach preview button
    if (previewBtn) {
        previewBtn.addEventListener('click', previewCut);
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
                showStatus('AVI trimmed successfully! Click download to save.', 'success');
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
            downloadBtn.innerHTML = '📥 DOWNLOAD TRIMMED AVI';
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
            videoInfoHeader.style.display = 'none';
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