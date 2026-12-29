<!DOCTYPE html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us - VideoCutter Professional Video Trimmer</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; }
        .container { max-width: 1200px; margin: 0 auto; padding: 20px; }
        .content { background: rgba(255, 255, 255, 0.95); border-radius: 20px; padding: 40px; margin: 30px 0; }
        h1 { color: #667eea; margin-bottom: 20px; }
        h2 { color: #764ba2; margin: 25px 0 15px 0; }
        p { line-height: 1.8; color: #555; margin-bottom: 15px; }
        .feature-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 20px; margin: 30px 0; }
        .feature-card { background: #f8f9fa; padding: 20px; border-radius: 10px; text-align: center; }
        .feature-icon { font-size: 40px; margin-bottom: 15px; }
        .stats { display: flex; justify-content: space-around; flex-wrap: wrap; gap: 20px; margin: 30px 0; }
        .stat { text-align: center; }
        .stat-number { font-size: 36px; font-weight: bold; color: #667eea; }
        .stat-label { color: #666; }
        @media (max-width: 768px) { .content { padding: 20px; } }
    </style>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/site.css">
</head>
<body>
    <%@ include file="header.jsp" %>
    
    <div class="container">
        <div class="content">
            <h1>About VideoCutter</h1>
            <p>VideoCutter is a professional online video trimming tool designed to make video editing simple, fast, and accessible to everyone. Founded in 2024, our mission is to provide high-quality video processing tools that are free, easy to use, and respect user privacy.</p>
            
            <h2>Our Mission</h2>
            <p>Video Cutter provides a browser-based interface for selecting and downloading a video segment. Video files are uploaded to the server for inspection and trimming.</p>
            
            <div class="stats">
                <div class="stat">
                    <div class="stat-number">10</div>
                    <div class="stat-label">Supported formats</div>
                </div>
                <div class="stat">
                    <div class="stat-number">2 GB</div>
                    <div class="stat-label">Maximum upload size</div>
                </div>
                <div class="stat">
                    <div class="stat-number">1</div>
                    <div class="stat-label">Continuous clip per export</div>
                </div>
            </div>
            
            <h2>Key Features</h2>
            <div class="feature-grid">
                <div class="feature-card">
                    <div class="feature-icon">🎥</div>
                    <h3>Multiple Formats</h3>
                    <p>Support MP4, MOV, AVI, MKV, WEBM, and more video formats</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">✂️</div>
                    <h3>Precision Cutting</h3>
                    <p>Choose a start and end point with the timeline editor</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">⚡</div>
                    <h3>Fast Processing</h3>
                    <p>FFmpeg-powered backend for rapid video processing</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">🔒</div>
                    <h3>Privacy First</h3>
                    <p>Processing runs on the server. Clear Session removes your working files.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">📱</div>
                    <h3>Mobile Friendly</h3>
                    <p>Fully responsive design works on all devices</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">💯</div>
                    <h3>No Watermarks</h3>
                    <p>100% clean output with no added watermarks</p>
                </div>
            </div>
            
            <h2>Technology Stack</h2>
            <p>Our platform is built using cutting-edge technologies: Java Servlets for backend processing, FFmpeg for video manipulation, HTML5 video player for preview, and responsive CSS for modern design. We prioritize speed, security, and user experience in everything we build.</p>
            
            <h2>Why Choose Us?</h2>
            <p>Trim one continuous segment from a supported video file without adding a watermark. Files are stored for the current editing session. Use Clear Session to remove them; files are not automatically removed when the session expires.</p>
        </div>
    </div>
    
    <%@ include file="footer.jsp" %>
</body>
</html>