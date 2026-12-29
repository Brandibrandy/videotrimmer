<!DOCTYPE html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Privacy Policy - VideoCutter</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; }
        .container { max-width: 1200px; margin: 0 auto; padding: 20px; }
        .content { background: rgba(255, 255, 255, 0.95); border-radius: 20px; padding: 40px; margin: 30px 0; }
        h1 { color: #667eea; margin-bottom: 20px; }
        h2 { color: #764ba2; margin: 25px 0 15px 0; }
        p { line-height: 1.8; color: #555; margin-bottom: 15px; }
        .last-updated { color: #999; font-style: italic; margin-bottom: 20px; }
        @media (max-width: 768px) { .content { padding: 20px; } }
    </style>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/site.css">
</head>
<body>
    <%@ include file="header.jsp" %>
    
    <div class="container">
        <div class="content">
            <h1>Privacy Policy</h1>
            <div class="last-updated">Last Updated: January 1, 2024</div>
            
            <p>At VideoCutter, we take your privacy seriously. This Privacy Policy explains how we collect, use, and protect your information when you use our video trimming service.</p>
            
            <h2>Information We Collect</h2>
            <p><strong>Video Files:</strong> Uploaded videos and extracted clips are stored on the server in a directory associated with your session. Use Clear Session to remove the files. This application does not currently run automatic cleanup when a session expires.</p>
            <p><strong>Usage Data:</strong> This application does not include an analytics integration.</p>
            <p><strong>Cookies:</strong> The application uses the servlet session cookie to keep your editing session together.</p>
            
            <h2>How We Use Your Information</h2>
            <p>- Process and trim your video files<br>
            - Improve our service performance and features<br>
            - Troubleshoot technical issues<br>
            - Maintain service security</p>
            
            <h2>Data Storage and Security</h2>
            <p>Files are processed by FFmpeg on the application server and stored under the Tomcat temporary upload directory for the session. The application does not currently encrypt these files at rest or automatically purge them when the session expires.</p>
            
            <h2>Third-Party Services</h2>
            <p>We do not share your video files with any third parties. Our service uses FFmpeg for video processing, which runs locally on our servers. No external APIs receive your video data.</p>
            
            <h2>Your Rights</h2>
            <p>You have the right to:<br>
            - Request deletion of your data<br>
            - Opt-out of anonymous usage statistics<br>
            - Know what data we collect<br>
            Contact us at privacy@videocutter.com for any privacy-related requests.</p>
            
            <h2>Children's Privacy</h2>
            <p>Our service is not intended for children under 13. We do not knowingly collect information from children under 13.</p>
            
            <h2>Changes to This Policy</h2>
            <p>We may update this Privacy Policy from time to time. Any changes will be posted on this page with an updated revision date.</p>
            
            <h2>Contact Us</h2>
            <p>If you have questions about this Privacy Policy, please contact us at:<br>
            Email: privacy@videocutter.com<br>
            Address: 123 Video Street, Digital City, DC 12345</p>
        </div>
    </div>
    
    <%@ include file="footer.jsp" %>
</body>
</html>