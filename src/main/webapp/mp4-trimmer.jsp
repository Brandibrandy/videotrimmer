<!DOCTYPE html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MP4 Video Cutter</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; }
        .container { max-width: 1400px; margin: 0 auto; padding: 20px; }
        .header { text-align: center; padding: 30px; background: rgba(255,255,255,0.95); border-radius: 20px; margin-bottom: 30px; }
        .header h1 { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); -webkit-background-clip: text; -webkit-text-fill-color: transparent; }
        .format-badge { display: inline-block; background: #ff6b6b; color: white; padding: 5px 15px; border-radius: 20px; margin-top: 10px; }
        
        .upload-area { background: rgba(255,255,255,0.95); border-radius: 20px; padding: 40px; text-align: center; border: 3px dashed #667eea; cursor: pointer; margin-bottom: 30px; }
        .upload-area:hover { border-color: #764ba2; }
        .upload-icon { font-size: 60px; margin-bottom: 20px; }
        .upload-btn { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 12px 30px; border: none; border-radius: 25px; cursor: pointer; font-size: 16px; margin-top: 20px; }
        
        .info-panel, .video-container, .timeline-container { background: rgba(255,255,255,0.95); border-radius: 20px; padding: 25px; margin-bottom: 30px; display: none; }
        .info-panel.show, .video-container.show, .timeline-container.show { display: block; }
        .info-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 20px; }
        .info-card { background: #f8f9fa; padding: 15px; border-radius: 10px; text-align: center; }
        .info-label { font-size: 12px; color: #999; text-transform: uppercase; }
        .info-value { font-size: 18px; font-weight: 600; color: #333; }
        
        video { width: 100%; max-height: 500px; border-radius: 10px; background: black; }
        .player-controls, .trim-actions { display: flex; justify-content: center; gap: 15px; margin-top: 20px; flex-wrap: wrap; }
        .control-btn, .trim-btn { padding: 10px 20px; background: #667eea; color: white; border: none; border-radius: 8px; cursor: pointer; }
        .control-btn:hover, .trim-btn:hover { background: #764ba2; }
        .clear-btn { background: #f44336; }
        
        .timeline { background: #e0e0e0; height: 60px; border-radius: 10px; position: relative; cursor: pointer; margin: 30px 0; }
        .timeline-progress { background: linear-gradient(90deg, #667eea, #764ba2); height: 100%; width: 0%; }
        .timeline-handle { position: absolute; top: -10px; width: 20px; height: 80px; border-radius: 10px; cursor: ew-resize; z-index: 10; }
        .timeline-handle.start { left: 0%; background: #4caf50; }
        .timeline-handle.end { right: 0%; background: #f44336; }
        .timeline-markers { display: flex; justify-content: space-between; margin-top: 10px; }
        
        .time-inputs { display: flex; gap: 20px; justify-content: center; margin: 20px 0; flex-wrap: wrap; }
        .time-input-group input { padding: 10px; border: 2px solid #e0e0e0; border-radius: 8px; width: 150px; text-align: center; }
        
        .status { position: fixed; bottom: 20px; right: 20px; padding: 15px 25px; border-radius: 10px; color: white; display: none; z-index: 1000; }
        .status.success { background: #4caf50; }
        .status.error { background: #f44336; }
        
        .loading-overlay { position: fixed; top: 0; left: 0; right: 0; bottom: 0; background: rgba(0,0,0,0.8); display: none; justify-content: center; align-items: center; z-index: 2000; }
        .loading-overlay.show { display: flex; }
        .spinner { width: 50px; height: 50px; border: 4px solid #f3f3f3; border-top: 4px solid #667eea; border-radius: 50%; animation: spin 1s linear infinite; }
        @keyframes spin { 0% { transform: rotate(0deg); } 100% { transform: rotate(360deg); } }
        
        .footer { text-align: center; padding: 20px; background: rgba(255,255,255,0.95); border-radius: 20px; margin-top: 30px; color: #666; }
        @media (max-width: 768px) { .info-grid { grid-template-columns: repeat(2, 1fr); } }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🎬 MP4 Video Cutter</h1>
            <p>Trim and cut MP4 videos online - Free & No Watermark</p>
            <span class="format-badge">MP4 Format</span>
        </div>
        
        <div class="upload-area" id="uploadArea">
            <div class="upload-icon">📹</div>
            <h3>Upload MP4 Video</h3>
            <p>Click to upload (Max: 500MB)</p>
            <input type="file" id="videoInput" accept="video/mp4" style="display: none;">
            <button class="upload-btn" id="uploadBtn">Choose MP4 File</button>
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
                <button class="control-btn" onclick="resetVideo()">Reset</button>
                <button class="control-btn" onclick="previewCut()">Preview Cut</button>
            </div>
        </div>
        
        <div class="timeline-container" id="timelineContainer">
            <div class="info-title">Trim Video</div>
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
                <div class="time-input-group"><label>Duration</label><input type="text" id="selectedDuration" readonly></div>
            </div>
            
            <div class="trim-actions">
                <button class="trim-btn" id="trimBtn">Extract MP4</button>
                <button class="trim-btn clear-btn" id="clearBtn">Clear Session</button>
            </div>
        </div>
        
        <div class="footer">
            <p>© 2024 MP4 Cutter - Professional Video Trimming Tool</p>
        </div>
    </div>
    
    <div class="status" id="status"></div>
    <div class="loading-overlay" id="loadingOverlay">
        <div class="spinner"></div>
        <div class="loading-text">Processing...</div>
    </div>
    
    <script>
        // Make sure all functions are defined before they are called
        let currentVideoInfo = null;
        let currentFile = null;
        let videoBlobUrl = null;
        let isDraggingStart = false;
        let isDraggingEnd = false;
        let currentStartPercent = 0;
        let currentEndPercent = 100;
        
        // DOM Elements
        const uploadBtn = document.getElementById('uploadBtn');
        const videoInput = document.getElementById('videoInput');
        const uploadArea = document.getElementById('uploadArea');
        const videoPlayer = document.getElementById('videoPlayer');
        const trimBtn = document.getElementById('trimBtn');
        const clearBtn = document.getElementById('clearBtn');
        const statusDiv = document.getElementById('status');
        const loadingOverlay = document.getElementById('loadingOverlay');
        
        // Initialize event listeners when page loads
        document.addEventListener('DOMContentLoaded', function() {
            console.log('Page loaded');
            
            uploadBtn.onclick = function() {
                console.log('Upload button clicked');
                videoInput.click();
            };
            
            uploadArea.onclick = function() {
                console.log('Upload area clicked');
                videoInput.click();
            };
            
            videoInput.onchange = function(event) {
                console.log('File selected');
                const file = event.target.files[0];
                if (file) {
                    uploadFile(file);
                }
            };
            
            trimBtn.onclick = function() {
                console.log('Trim button clicked');
                trimVideo();
            };
            
            clearBtn.onclick = function() {
                console.log('Clear button clicked');
                clearSession();
            };
            
            // Drag and drop
            uploadArea.ondragover = function(e) {
                e.preventDefault();
                uploadArea.style.borderColor = '#764ba2';
            };
            
            uploadArea.ondragleave = function() {
                uploadArea.style.borderColor = '#667eea';
            };
            
            uploadArea.ondrop = function(e) {
                e.preventDefault();
                uploadArea.style.borderColor = '#667eea';
                const files = e.dataTransfer.files;
                if (files.length > 0) {
                    uploadFile(files[0]);
                }
            };
        });
        
        // Upload file function
        async function uploadFile(file) {
            console.log('uploadFile called:', file.name);
            
            if (!file.type.includes('mp4') && !file.name.toLowerCase().endsWith('.mp4')) {
                showStatus('Please upload a valid MP4 file', 'error');
                return;
            }
            
            if (file.size > 500 * 1024 * 1024) {
                showStatus('File too large. Max 500MB', 'error');
                return;
            }
            
            loadingOverlay.classList.add('show');
            
            const formData = new FormData();
            formData.append('videoFile', file);
            
            try {
                const response = await fetch('/api/upload', {
                    method: 'POST',
                    body: formData
                });
                
                const result = await response.json();
                console.log('Upload response:', result);
                
                if (result.success) {
                    currentVideoInfo = result.data;
                    currentFile = file;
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
                loadingOverlay.classList.remove('show');
            }
        }
        
        function displayVideoInfo(info) {
            const infoGrid = document.getElementById('infoGrid');
            infoGrid.innerHTML = `
                <div class="info-card"><div class="info-label">Filename</div><div class="info-value">${escapeHtml(info.fileName)}</div></div>
                <div class="info-card"><div class="info-label">Duration</div><div class="info-value">${formatDuration(info.duration)}</div></div>
                <div class="info-card"><div class="info-label">Resolution</div><div class="info-value">${info.width || '?'}x${info.height || '?'}</div></div>
                <div class="info-card"><div class="info-label">Size</div><div class="info-value">${formatFileSize(info.fileSize)}</div></div>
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
            
            startHandle.onmousedown = function(e) {
                isDraggingStart = true;
                e.preventDefault();
            };
            
            endHandle.onmousedown = function(e) {
                isDraggingEnd = true;
                e.preventDefault();
            };
            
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
            
            timeline.onclick = function(e) {
                if (!currentVideoInfo) return;
                const rect = timeline.getBoundingClientRect();
                const percent = (e.clientX - rect.left) / rect.width;
                videoPlayer.currentTime = percent * currentVideoInfo.duration;
            };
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
            
            loadingOverlay.classList.add('show');
            
            const formData = new FormData();
            formData.append('startTime', startTime);
            formData.append('endTime', endTime);
            
            try {
                const response = await fetch('/api/trim', { method: 'POST', body: formData });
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
                loadingOverlay.classList.remove('show');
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
                downloadBtn.onclick = function() {
                    window.location.href = '/api/download';
                };
                trimActions.appendChild(downloadBtn);
            }
        }
        
        async function clearSession() {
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
                currentStartPercent = 0;
                currentEndPercent = 100;
                updateHandles();
                showStatus('Session cleared', 'success');
            } catch (error) {
                showStatus('Clear failed', 'error');
            } finally {
                loadingOverlay.classList.remove('show');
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
            statusDiv.textContent = message;
            statusDiv.className = `status ${type}`;
            statusDiv.style.display = 'block';
            setTimeout(function() {
                statusDiv.style.display = 'none';
            }, 3000);
        }
    </script>
</body>
</html>