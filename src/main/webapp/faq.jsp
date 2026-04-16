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
        .faq-question { background: #f8f9fa; padding: 15px; cursor: pointer; font-weight: 600; color: #333; border-radius: 10px; margin-bottom: 5px; transition: all 0.3s; }
        .faq-question:hover { background: #e9ecef; }
        .faq-question.active { background: #667eea; color: white; }
        .faq-answer { padding: 15px; display: none; color: #666; line-height: 1.6; }
        .faq-answer.show { display: block; }
        .faq-icon { float: right; font-weight: bold; }
        @media (max-width: 768px) { .content { padding: 20px; } }
    </style>
</head>
<body>
    <%@ include file="header.jsp" %>
    
    <div class="container">
        <div class="content">
            <h1>Frequently Asked Questions</h1>
            <p>Find answers to common questions about using VideoCutter.</p>
            
            <div class="faq-list">
                <div class="faq-item">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        What video formats are supported?
                        <span class="faq-icon">▼</span>
                    </div>
                    <div class="faq-answer">
                        VideoCutter supports all major video formats including MP4, MOV, AVI, MKV, WEBM, FLV, WMV, and M4V. Our FFmpeg backend ensures compatibility with virtually any video format.
                    </div>
                </div>
                
                <div class="faq-item">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        Is there a file size limit?
                        <span class="faq-icon">▼</span>
                    </div>
                    <div class="faq-answer">
                        Yes, the maximum file size is 500MB per video. This ensures fast processing and optimal performance. For larger files, we recommend using desktop software.
                    </div>
                </div>
                
                <div class="faq-item">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        Is VideoCutter really free?
                        <span class="faq-icon">▼</span>
                    </div>
                    <div class="faq-answer">
                        Yes! VideoCutter is completely free to use. No hidden fees, no watermarks, no registration required. We believe in providing accessible video editing tools for everyone.
                    </div>
                </div>
                
                <div class="faq-item">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        Are my videos kept private?
                        <span class="faq-icon">▼</span>
                    </div>
                    <div class="faq-answer">
                        Absolutely. Your videos are processed in real-time and automatically deleted from our servers after your session ends. We do not store any of your video files permanently.
                    </div>
                </div>
                
                <div class="faq-item">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        How accurate is the trimming?
                        <span class="faq-icon">▼</span>
                    </div>
                    <div class="faq-answer">
                        VideoCutter provides frame-accurate trimming using FFmpeg. You can trim to the exact millisecond using our visual timeline editor or manual time inputs.
                    </div>
                </div>
                
                <div class="faq-item">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        Can I trim multiple segments?
                        <span class="faq-icon">▼</span>
                    </div>
                    <div class="faq-answer">
                        Currently, VideoCutter allows trimming one continuous segment per video. For multiple segments, you can process the video multiple times or use desktop editing software.
                    </div>
                </div>
                
                <div class="faq-item">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        Why is my video processing slow?
                        <span class="faq-icon">▼</span>
                    </div>
                    <div class="faq-answer">
                        Processing speed depends on your internet connection, file size, and server load. Larger files and higher resolutions take longer to process. We're constantly optimizing for better performance.
                    </div>
                </div>
                
                <div class="faq-item">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        Do you add watermarks to trimmed videos?
                        <span class="faq-icon">▼</span>
                    </div>
                    <div class="faq-answer">
                        Never! VideoCutter does not add any watermarks, logos, or promotional content to your trimmed videos. You get clean, professional output every time.
                    </div>
                </div>
                
                <div class="faq-item">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        Can I use VideoCutter on mobile?
                        <span class="faq-icon">▼</span>
                    </div>
                    <div class="faq-answer">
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
            icon.textContent = answer.classList.contains('show') ? '▲' : '▼';
        }
    </script>
    
    <%@ include file="footer.jsp" %>
</body>
</html>