<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#f4f5ef">
    <meta name="description" content="Trim a video online with a simple timeline editor. Upload, preview, extract, and download a video segment.">
    <title>Video Cutter | Simple online video trimming</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/site.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/app.css">
</head>
<body>
    <%@ include file="header.jsp" %>

    <div id="toast-container" class="toast-container" aria-live="polite" aria-atomic="false"></div>

    <main class="app-shell" id="video-cutter-app" data-context-path="${pageContext.request.contextPath}">
        <section class="hero" aria-labelledby="page-title">
            <h1 id="page-title">Keep the moment.<br><span>Cut out the rest.</span></h1>
        </section>

        <section class="workspace-card upload-card" aria-labelledby="upload-title">
            <div class="section-heading">
                <span class="step-number" aria-hidden="true">01</span>
                <div>
                    <h2 id="upload-title">Add your video</h2>
                    <p>Files stay in your server-side session. Clear your session when you're finished.</p>
                </div>
            </div>
            <div class="upload-zone" id="upload-area">
                <div class="upload-mark" aria-hidden="true">+</div>
                <p class="upload-title">Drop a video here</p>
                <p class="upload-description">or choose a file from your device</p>
                <button class="button button-primary" type="button" id="choose-video">Choose video</button>
                <input id="video-input" class="visually-hidden" type="file"
                       accept="video/*,.mp4,.mov,.avi,.mkv,.webm,.flv,.wmv,.m4v,.mpg,.mpeg"
                       aria-describedby="upload-guidance">
                <p class="upload-guidance" id="upload-guidance">
                    MP4, MOV, AVI, MKV, WEBM, FLV, WMV, M4V, MPG or MPEG · up to 2 GB
                </p>
            </div>
        </section>

        <section class="workspace-card video-workspace" id="video-workspace" hidden aria-labelledby="video-title">
            <div class="section-heading">
                <span class="step-number" aria-hidden="true">02</span>
                <div>
                    <h2 id="video-title">Review and trim</h2>
                    <p id="file-summary">Your video is ready.</p>
                </div>
            </div>

            <div class="video-layout">
                <div class="video-frame">
                    <video id="video-player" controls preload="metadata" playsinline
                           aria-label="Video preview"></video>
                    <p class="preview-note" id="preview-note" hidden></p>
                </div>
                <div class="video-details" id="video-details" aria-label="Video details"></div>
            </div>

            <section class="trim-panel" aria-labelledby="trim-title">
                <div class="trim-heading">
                    <div>
                        <p class="eyebrow">PRECISION SELECTION</p>
                        <h3 id="trim-title">Choose your clip</h3>
                    </div>
                    <p class="selection-duration" id="selection-duration" aria-live="polite">00:00 selected</p>
                </div>

                <div class="filmstrip-panel">
                    <div class="filmstrip-label-row">
                        <span class="filmstrip-label">Video timeline</span>
                        <span class="filmstrip-help">Drag either handle to choose your clip</span>
                    </div>
                    <canvas id="video-timeline" class="filmstrip-canvas" aria-hidden="true"></canvas>
                    <p class="filmstrip-status" id="filmstrip-status" role="status" aria-live="polite" hidden></p>
                    <div class="filmstrip-times" aria-hidden="true">
                        <span>00:00</span>
                        <span id="filmstrip-end-time">00:00</span>
                    </div>
                </div>

                <div class="time-controls">
                    <div class="time-control">
                        <label for="start-range">Start point</label>
                        <input id="start-range" type="range" min="0" max="0" step="1" value="0">
                        <input id="start-time" class="time-entry" type="text" inputmode="text"
                               autocomplete="off" spellcheck="false" value="0"
                               aria-label="Start time; enter whole seconds, minutes and seconds, or hours, minutes and seconds">
                    </div>
                    <div class="time-control">
                        <label for="end-range">End point</label>
                        <input id="end-range" type="range" min="1" max="1" step="1" value="1">
                        <input id="end-time" class="time-entry" type="text" inputmode="text"
                               autocomplete="off" spellcheck="false" value="1"
                               aria-label="End time; enter whole seconds, minutes and seconds, or hours, minutes and seconds">
                    </div>
                </div>
                <div class="action-row">
                    <button class="button button-primary" type="button" id="trim-button">Extract clip</button>
                    <button class="button button-quiet" type="button" id="download-button" hidden>Download clip</button>
                    <button class="button button-danger-quiet" type="button" id="clear-button">Clear session</button>
                </div>
            </section>
        </section>

        <div class="loading-overlay" id="loading-overlay" hidden>
            <div class="loading-card" role="status" aria-live="polite">
                <span class="spinner" aria-hidden="true"></span>
                <div class="loading-details">
                    <span id="loading-message">Working on your video…</span>
                    <div class="upload-progress" id="upload-progress-container" hidden>
                        <progress id="upload-progress" max="100" value="0" aria-label="Video upload progress"></progress>
                        <span class="upload-progress-label" id="upload-progress-label">0%</span>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <%@ include file="footer.jsp" %>
    <script src="${pageContext.request.contextPath}/assets/app.js" defer></script>
</body>
</html>
