<!DOCTYPE html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FAQ - Frequently Asked Questions | VideoCutter</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; }
        .container { max-width: 1200px; margin: 0 auto; padding: 20px; }
        .content { background: rgba(255, 255, 255, 0.95); border-radius: 20px; padding: 40px; margin: 30px 0; }
        h1 { color: #667eea; margin-bottom: 20px; }
        .faq-item { margin-bottom: 20px; border-bottom: 1px solid #e0e0e0; }
        .faq-question { display: block; width: 100%; border: 0; background: #f8f9fa; padding: 15px; cursor: pointer; font-weight: 700; color: #1c2927; border-radius: 10px; margin-bottom: 5px; text-align: left; transition: all 0.3s; }
        .faq-question:hover { background: #e9ecef; }
        .faq-question.active { background: #075448; color: white; }
        .faq-answer { padding: 15px; display: none; color: #666; line-height: 1.6; }
        .faq-answer.show { display: block; }
        .faq-icon { float: right; font-weight: bold; }
        @media (max-width: 768px) { .content { padding: 20px; } }
    </style>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/site.css">
</head>
<body>
    <%@ include file="header.jsp" %>
    
    <div class="container">
        <div class="content">
            <h1>Frequently Asked Questions</h1>
            <p>Find answers to common questions about using VideoCutter.</p>
            
            <div class="faq-list">
                <div class="faq-item">
                    <button class="faq-question" type="button" aria-expanded="false" aria-controls="faq-answer-1" onclick="toggleFAQ(this)">
                        What video formats are supported?
                        <span class="faq-icon">▼</span>
                    </button>
                    <div class="faq-answer" id="faq-answer-1">
                        Video Cutter accepts MP4, MOV, AVI, MKV, WEBM, FLV, WMV, M4V, MPG, and MPEG files up to 2 GB. Browser preview support depends on the browser and codec.
                    </div>
                </div>
                
                <div class="faq-item">
                    <button class="faq-question" type="button" aria-expanded="false" aria-controls="faq-answer-2" onclick="toggleFAQ(this)">
                        Is there a file size limit?
                        <span class="faq-icon">▼</span>
                    </button>
                    <div class="faq-answer" id="faq-answer-2">
                        Yes. The application allows uploads up to 2 GB per video.
                    </div>
                </div>
                
                <div class="faq-item">
                    <button class="faq-question" type="button" aria-expanded="false" aria-controls="faq-answer-3" onclick="toggleFAQ(this)">
                        Is VideoCutter really free?
                        <span class="faq-icon">▼</span>
                    </button>
                    <div class="faq-answer" id="faq-answer-3">
                        Yes! VideoCutter is completely free to use. No hidden fees, no watermarks, no registration required. We believe in providing accessible video editing tools for everyone.
                    </div>
                </div>
                
                <div class="faq-item">
                    <button class="faq-question" type="button" aria-expanded="false" aria-controls="faq-answer-4" onclick="toggleFAQ(this)">
                        Are my videos kept private?
                        <span class="faq-icon">▼</span>
                    </button>
                    <div class="faq-answer" id="faq-answer-4">
                        Video files are uploaded to the server and stored for the editing session. Use Clear Session to remove them. They are not automatically deleted when the session expires.
                    </div>
                </div>
                
                <div class="faq-item">
                    <button class="faq-question" type="button" aria-expanded="false" aria-controls="faq-answer-5" onclick="toggleFAQ(this)">
                        How accurate is the trimming?
                        <span class="faq-icon">▼</span>
                    </button>
                    <div class="faq-answer" id="faq-answer-5">
                        The editor lets you choose times to tenths of a second. FFmpeg currently copies the input streams, so the resulting cut can be limited by keyframe positions and may not be frame-accurate.
                    </div>
                </div>
                
                <div class="faq-item">
                    <button class="faq-question" type="button" aria-expanded="false" aria-controls="faq-answer-6" onclick="toggleFAQ(this)">
                        Can I trim multiple segments?
                        <span class="faq-icon">▼</span>
                    </button>
                    <div class="faq-answer" id="faq-answer-6">
                        Currently, VideoCutter allows trimming one continuous segment per video. For multiple segments, you can process the video multiple times or use desktop editing software.
                    </div>
                </div>
                
                <div class="faq-item">
                    <button class="faq-question" type="button" aria-expanded="false" aria-controls="faq-answer-7" onclick="toggleFAQ(this)">
                        Why is my video processing slow?
                        <span class="faq-icon">▼</span>
                    </button>
                    <div class="faq-answer" id="faq-answer-7">
                        Processing speed depends on your internet connection, file size, and server load. Larger files and higher resolutions take longer to process. We're constantly optimizing for better performance.
                    </div>
                </div>
                
                <div class="faq-item">
                    <button class="faq-question" type="button" aria-expanded="false" aria-controls="faq-answer-8" onclick="toggleFAQ(this)">
                        Do you add watermarks to trimmed videos?
                        <span class="faq-icon">▼</span>
                    </button>
                    <div class="faq-answer" id="faq-answer-8">
                        Never! VideoCutter does not add any watermarks, logos, or promotional content to your trimmed videos. You get clean, professional output every time.
                    </div>
                </div>
                
                <div class="faq-item">
                    <button class="faq-question" type="button" aria-expanded="false" aria-controls="faq-answer-9" onclick="toggleFAQ(this)">
                        Can I use VideoCutter on mobile?
                        <span class="faq-icon">▼</span>
                    </button>
                    <div class="faq-answer" id="faq-answer-9">
                        Yes! Our website is fully responsive and works on all modern smartphones and tablets. The interface adapts to your screen size for easy mobile editing.
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script>
        function toggleFAQ(element) {
            const answer = element.nextElementSibling;
            const icon = element.querySelector('.faq-icon');
            answer.classList.toggle('show');
            element.classList.toggle('active');
            element.setAttribute('aria-expanded', answer.classList.contains('show') ? 'true' : 'false');
            icon.textContent = answer.classList.contains('show') ? '▲' : '▼';
        }
    </script>
    
    <%@ include file="footer.jsp" %>
</body>
</html>