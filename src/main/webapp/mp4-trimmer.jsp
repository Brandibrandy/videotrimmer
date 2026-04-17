<!DOCTYPE html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MP4 Video Cutter - Trim MP4 Videos Online</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; }
        .container { max-width: 1400px; margin: 0 auto; padding: 20px; }
        .header { text-align: center; padding: 30px; background: rgba(255,255,255,0.95); border-radius: 20px; margin-bottom: 30px; }
        .header h1 { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); -webkit-background-clip: text; -webkit-text-fill-color: transparent; }
        .format-badge { display: inline-block; background: #ff6b6b; color: white; padding: 5px 15px; border-radius: 20px; margin-top: 10px; }
        
        /* Upload Form Section - SEPARATED */
        .upload-form-section {
            background: rgba(255,255,255,0.95);
            border-radius: 20px;
            padding: 30px;
            margin-bottom: 30px;
        }
        .upload-form-title {
            font-size: 1.3em;
            font-weight: 600;
            margin-bottom: 20px;
            color: #667eea;
            border-left: 4px solid #667eea;
            padding-left: 15px;
        }
        .upload-area {
            border: 3px dashed #667eea;
            border-radius: 20px;
            padding: 40px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s;
        }
        .upload-area:hover { border-color: #764ba2; transform: scale(1.01); }
        .upload-icon { font-size: 60px; margin-bottom: 20px; }
        .upload-btn {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 12px 30px;
            border: none;
            border-radius: 25px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 600;
            margin-top: 20px;
        }
        .file-info {
            margin-top: 15px;
            padding: 10px;
            background: #f0f0f0;
            border-radius: 10px;
            display: none;
        }
        .file-info.show { display: block; }
        
        /* Info Panel */
        .info-panel, .video-container, .timeline-container {
            background: rgba(255,255,255,0.95);
            border-radius: 20px;
            padding: 25px;
            margin-bottom: 30px;
            display: none;
        }
        .info-panel.show, .video-container.show, .timeline-container.show { display: block; }
        .info-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 20px; }
        .info-card { background: #f8f9fa; padding: 15px; border-radius: 10px; text-align: center; }
        .info-label { font-size: 12px; color: #999; text-transform: uppercase; margin-bottom: 5px; }
        .info-value { font-size: 18px; font-weight: 600; color: #333; }
        
        video { width: 100%; max-height: 500px; border-radius: 10px; background: black; }
        .player-controls, .trim-actions { display: flex; justify-content: center; gap: 15px; margin-top: 20px; flex-wrap: wrap; }
        .control-btn, .trim-btn { padding: 10px 20px; background: #667eea; color: white; border: none; border-radius: 8px; cursor: pointer; transition: all 0.3s; }
        .control-btn:hover, .trim-btn:hover { background: #764ba2; transform: translateY(-2px); }
        .clear-btn { background: #f44336; }
        
        .timeline { background: #e0e0e0; height: 60px; border-radius: 10px; position: relative; cursor: pointer; margin: 30px 0; }
        .timeline-progress { background: linear-gradient(90deg, #667eea, #764ba2); height: 100%; width: 0%; }
        .timeline-handle { position: absolute; top: -10px; width: 20px; height: 80px; border-radius: 10px; cursor: ew-resize; z-index: 10; }
        .timeline-handle.start { left: 0%; background: #4caf50; }
        .timeline-handle.end { right: 0%; background: #f44336; }
        .time-inputs { display: flex; gap: 20px; justify-content: center; margin: 20px 0; flex-wrap: wrap; }
        .time-input-group input { padding: 10px; border: 2px solid #e0e0e0; border-radius: 8px; width: 150px; text-align: center; }
        
        .status { position: fixed; bottom: 20px; right: 20px; padding: 15px 25px; border-radius: 10px; color: white; display: none; z-index: 1000; }
        .status.success { background: #4caf50; }
        .status.error { background: #f44336; }
        .loading-overlay { position: fixed; top: 0; left: 0; right: 0; bottom: 0; background: rgba(0,0,0,0.8); display: none; justify-content: center; align-items: center; z-index: 2000; flex-direction: column; }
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
            <p>Trim and cut MP4 videos with precision</p>
            <span class="format-badge">MP4 Format</span>
        </div>
        
        <!-- ========== SEPARATED UPLOAD FORM SECTION ========== -->
        <div class="upload-form-section">
            <div class="upload-form-title">📤 STEP 1: SELECT VIDEO FILE</div>
            <div class="upload-area" id="uploadArea">
                <div class="upload-icon">📹</div>
                <h3>Upload MP4 Video</h3>
                <p>Click or drag & drop (Max: 500MB)</p>
                <input type="file" id="videoInput" accept="video/mp4" style="display: none;">
                <button type="button" class="upload-btn" id="uploadBtn">Choose MP4 File</button>
                <div class="file-info" id="fileInfo">
                    <strong>Selected:</strong> <span id="fileName"></span> | 
                    <strong>Size:</strong> <span id="fileSize"></span>
                </div>
            </div>
        </div>
        
        <!-- ========== VIDEO INFO SECTION ========== -->
        <div class="info-panel" id="infoPanel">
            <div class="upload-form-title">📊 STEP 2: VIDEO INFORMATION</div>
            <div class="info-grid" id="infoGrid"></div>
        </div>
        
        <!-- ========== VIDEO PLAYER SECTION ========== -->
        <div class="video-container" id="videoContainer">
            <div class="upload-form-title">🎥 STEP 3: PREVIEW VIDEO</div>
            <video id="videoPlayer" controls></video>
            <div class="player-controls">
                <button class="control-btn" onclick="playVideo()">▶ Play</button>
                <button class="control-btn" onclick="pauseVideo()">⏸ Pause</button>
                <button class="control-btn" onclick="resetVideo()">🔄 Reset</button>
                <button class="control-btn" onclick="previewCut()">🎨 Preview Cut</button>
            </div>
        </div>
        
        <!-- ========== TIMELINE EDITOR SECTION ========== -->
        <div class="timeline-container" id="timelineContainer">
            <div class="upload-form-title">✂️ STEP 4: TRIM VIDEO</div>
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
                <div class="time-input-group"><label>Start Time</label><input type="text" id="startTime" readonly></div>
                <div class="time-input-group"><label>Current Time</label><input type="text" id="currentTime" readonly></div>
                <div class="time-input-group"><label>End Time</label><input type="text" id="endTime" readonly></div>
                <div class="time-input-group"><label>Duration</label><input type="text" id="selectedDuration" readonly></div>
            </div>
            
            <div class="trim-actions">
                <button class="trim-btn" id="trimBtn">✂️ EXTRACT MP4</button>
                <button class="trim-btn clear-btn" id="clearBtn">🗑️ Clear Session</button>
            </div>
        </div>
        
        <div class="footer">
            <p>© 2024 MP4 Cutter - Professional Video Trimming Tool</p>
        </div>
    </div>
    
    <div class="status" id="status"></div>
    <div class="loading-overlay" id="loadingOverlay">
        <div class="spinner"></div>
        <div class="loading-text">Processing your MP4 video...</div>
    </div>
    
    <script>
        // ========== DOM ELEMENTS ==========
        const videoInput = document.getElementById('videoInput');
        const uploadBtn = document.getElementById('uploadBtn');
        const uploadArea = document.getElementById('uploadArea');
        const fileInfoDiv = document.getElementById('fileInfo');
        const fileNameSpan = document.getElementById('fileName');
        const fileSizeSpan = document.getElementById('fileSize');
        const videoPlayer = document.getElementById('videoPlayer');
        const trimBtn = document.getElementById('trimBtn');
        const clearBtn = document.getElementById('clearBtn');
        
        // ========== GLOBAL VARIABLES ==========
        let currentVideoInfo = null;
        let currentFile = null;
        let videoBlobUrl = null;
        let isDraggingStart = false;
        let isDraggingEnd = false;
        let currentStartPercent = 0;
        let currentEndPercent = 100;
        
        // ========== UPLOAD FORM HANDLERS ==========
        // Click on upload button opens file dialog
        uploadBtn.addEventListener('click', () => {
            videoInput.click();
        });
        
        // Click on upload area also opens file dialog
        uploadArea.addEventListener('click', () => {
            videoInput.click();
        });
        
        // When file is selected from dialog - THIS IS THE KEY FUNCTION
        videoInput.addEventListener('change', function(event) {
            const file = event.target.files[0];
            if (file) {
                // Display file info
                fileNameSpan.textContent = file.name;
                fileSizeSpan.textContent = formatFileSize(file.size);
                fileInfoDiv.classList.add('show');
                
                // Call the upload function
                uploadFile(file);
            }
        });
        
        // ========== DRAG AND DROP HANDLERS ==========
        uploadArea.addEventListener('dragover', (e) => {
            e.preventDefault();
            uploadArea.style.borderColor = '#764ba2';
        });
        
        uploadArea.addEventListener('dragleave', () => {
            uploadArea.style.borderColor = '#667eea';
        });
        
        uploadArea.addEventListener('drop', (e) => {
            e.preventDefault();
            uploadArea.style.borderColor = '#667eea';
            const files = e.dataTransfer.files;
            if (files.length > 0) {
                const file = files[0];
                // Display file info
                fileNameSpan.textContent = file.name;
                fileSizeSpan.textContent = formatFileSize(file.size);
                fileInfoDiv.classList.add('show');
                // Call the upload function
                uploadFile(file);
            }
        });
        
        // ========== UPLOAD FUNCTION - SEPARATED LOGIC ==========
        async function uploadFile(file) {
            // Validate MP4 format
            if (!file.type.includes('mp4') && !file.name.toLowerCase().endsWith('.mp4')) {
                showStatus('Please upload a valid MP4 file', 'error');
                return;
            }
            
            // Validate file size (500MB max)
            if (file.size > 500 * 1024 * 1024) {
                showStatus('File too large. Maximum size is 500MB.', 'error');
                return;
            }
            
            showLoading(true);
            
            // Create form data for API request
            const formData = new FormData();
            formData.append('videoFile', file);
            
            try {
                console.log('Sending POST request to: /api/upload');
                
                // IMPORTANT: This MUST be a POST request
                const response = await fetch('/api/upload', {
                    method: 'POST',      // <-- CRITICAL: Must be POST
                    body: formData
                });
                
                console.log('Response status:', response.status);
                
                const result = await response.json();
                console.log('Response data:', result);
                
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
        
        // ========== DISPLAY VIDEO INFORMATION ==========
        function displayVideoInfo(info) {
            const infoGrid = document.getElementById('infoGrid');
            infoGrid.innerHTML = `
                <div class="info-card"><div class="info-label">Filename</div><div class="info-value">${escapeHtml(info.fileName)}</div></div>
                <div class="info-card"><div class="info-label">Duration</div><div class="info-value">${formatDuration(info.duration)}</div></div>
                <div class="info-card"><div class="info-label">Resolution</div><div class="info-value">${info.width || '?'}x${info.height || '?'}</div></div>
                <div class="info-card"><div class="info-label">File Size</div><div class="info-value">${formatFileSize(info.fileSize)}</div></div>
                <div class="info-card"><div class="info-label">Format</div><div class="info-value">${info.format || 'MP4'}</div></div>
                <div class="info-card"><div class="info-label">Codec</div><div class="info-value">${info.videoCodec || 'H.264'}</div></div>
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
        
        // ========== SETUP VIDEO PLAYER ==========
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
        
        // ========== TIMELINE FUNCTIONS ==========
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
            if (!currentVideoInfo) return;
            const duration = currentVideoInfo.duration;
            const startTime = (currentStartPercent / 100) * duration;
            const endTime = (currentEndPercent / 100) * duration;
            const selectedDur = endTime - startTime;
            
            document.getElementById('startTime').value = formatDuration(startTime);
            document.getElementById('endTime').value = formatDuration(endTime);
            document.getElementById('selectedDuration').value = formatDuration(selectedDur);
        }
        
        // ========== VIDEO CONTROL FUNCTIONS ==========
        function playVideo() { videoPlayer.play(); }
        function pauseVideo() { videoPlayer.pause(); }
        function resetVideo() { videoPlayer.currentTime = 0; videoPlayer.play(); }
        
        function previewCut() {
            if (!currentVideoInfo) {
                showStatus('Please upload a video first', 'error');
                return;
            }
            const startTime = (currentStartPercent / 100) * currentVideoInfo.duration;
            const endTime = (currentEndPercent / 100) * currentVideoInfo.duration;
            videoPlayer.currentTime = startTime;
            videoPlayer.play();
            const checkInterval = setInterval(() => {
                if (videoPlayer.currentTime >= endTime) {
                    videoPlayer.pause();
                    clearInterval(checkInterval);
                }
            }, 100);
        }
        
        // ========== TRIM FUNCTION ==========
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
                const response = await fetch('/api/trim', {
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
        
        // ========== DOWNLOAD BUTTON ==========
        function showDownloadButton() {
            const trimActions = document.querySelector('.trim-actions');
            if (!document.getElementById('downloadBtn')) {
                const downloadBtn = document.createElement('button');
                downloadBtn.id = 'downloadBtn';
                downloadBtn.className = 'trim-btn';
                downloadBtn.style.background = '#4caf50';
                downloadBtn.innerHTML = '📥 DOWNLOAD TRIMMED MP4';
                downloadBtn.onclick = () => {
                    window.location.href = '/api/download';
                };
                trimActions.appendChild(downloadBtn);
            }
        }
        
        // ========== CLEAR SESSION ==========
        trimBtn.addEventListener('click', trimVideo);
        
        async function clearSession() {
            showLoading(true);
            try {
                await fetch('/api/clear', { method: 'POST' });
                currentVideoInfo = null;
                videoPlayer.src = '';
                document.getElementById('videoContainer').classList.remove('show');
                document.getElementById('timelineContainer').classList.remove('show');
                document.getElementById('infoPanel').classList.remove('show');
                const downloadBtn = document.getElementById('downloadBtn');
                if (downloadBtn) downloadBtn.remove();
                videoInput.value = '';
                fileInfoDiv.classList.remove('show');
                currentStartPercent = 0;
                currentEndPercent = 100;
                updateHandles();
                showStatus('Session cleared successfully!', 'success');
            } catch (error) {
                showStatus('Clear failed: ' + error.message, 'error');
            } finally {
                showLoading(false);
            }
        }
        
        clearBtn.addEventListener('click', clearSession);
        
        // ========== UTILITY FUNCTIONS ==========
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