<!DOCTYPE html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Terms of Service - VideoCutter</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; }
        .container { max-width: 1200px; margin: 0 auto; padding: 20px; }
        .content { background: rgba(255, 255, 255, 0.95); border-radius: 20px; padding: 40px; margin: 30px 0; }
        h1 { color: #667eea; margin-bottom: 20px; }
        h2 { color: #764ba2; margin: 25px 0 15px 0; }
        p { line-height: 1.8; color: #555; margin-bottom: 15px; }
        .effective-date { color: #999; font-style: italic; margin-bottom: 20px; }
        @media (max-width: 768px) { .content { padding: 20px; } }
    </style>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/site.css">
</head>
<body>
    <%@ include file="header.jsp" %>
    
    <div class="container">
        <div class="content">
            <h1>Terms of Service</h1>
            <div class="effective-date">Effective Date: January 1, 2024</div>
            
            <p>By using VideoCutter ("Service"), you agree to be bound by these Terms of Service. If you do not agree, please do not use our service.</p>
            
            <h2>Acceptable Use Policy</h2>
            <p>You agree to use VideoCutter only for lawful purposes. You may not:<br>
            - Upload copyrighted content without permission<br>
            - Upload illegal or offensive material<br>
            - Attempt to hack, reverse-engineer, or disrupt our service<br>
            - Use automated scripts or bots to access our service<br>
            - Upload malware, viruses, or harmful code</p>
            
            <h2>Service Limitations</h2>
            <p>VideoCutter is provided "as is" with the following limitations:<br>
            - Maximum file size: 2 GB<br>
            - Supported formats: MP4, MOV, AVI, MKV, WEBM, FLV, WMV<br>
            - Session timeout: 30 minutes of inactivity<br>
            - Processing time depends on file size and server load</p>
            
            <h2>Intellectual Property</h2>
            <p>You retain all ownership rights to your original video files. VideoCutter does not claim any ownership over your content. The trimmed output belongs entirely to you.</p>
            
            <h2>Disclaimer of Warranties</h2>
            <p>VideoCutter is provided without any warranties, express or implied. We do not guarantee that the service will be uninterrupted, error-free, or secure. We are not responsible for any loss or corruption of your video files.</p>
            
            <h2>Limitation of Liability</h2>
            <p>To the maximum extent permitted by law, VideoCutter shall not be liable for any indirect, incidental, special, consequential, or punitive damages arising from your use of the service.</p>
            
            <h2>Service Changes and Termination</h2>
            <p>We reserve the right to modify, suspend, or discontinue any part of the service at any time. We may also terminate your access for violation of these terms.</p>
            
            <h2>Indemnification</h2>
            <p>You agree to indemnify and hold VideoCutter harmless from any claims arising from your violation of these Terms or your use of the service.</p>
            
            <h2>Governing Law</h2>
            <p>These Terms shall be governed by the laws of the State of California, without regard to conflict of law principles.</p>
            
            <h2>Changes to Terms</h2>
            <p>We may update these Terms from time to time. Continued use of the service after changes constitutes acceptance of the new Terms.</p>
            
            <h2>Contact Information</h2>
            <p>For questions about these Terms, contact us at legal@videocutter.com</p>
        </div>
    </div>
    
    <%@ include file="footer.jsp" %>
</body>
</html>