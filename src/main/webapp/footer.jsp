<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<footer style="background: #2c3e50; color: white; padding: 40px 0 20px 0; margin-top: 50px;">
    <div style="max-width: 1400px; margin: 0 auto; padding: 0 20px;">
        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 30px; margin-bottom: 30px;">
            <!-- About Section -->
            <div>
                <h3 style="margin-bottom: 15px;">About VideoCutter</h3>
                <p style="color: #bdc3c7; line-height: 1.6;">Professional online video trimming tool. Cut, trim, and extract video segments from MP4, MOV, AVI, MKV, and WEBM formats. Fast, free, and no watermarks.</p>
            </div>
            
            <!-- Quick Links -->
            <div>
                <h3 style="margin-bottom: 15px;">Quick Links</h3>
                <ul style="list-style: none; padding: 0;">
                    <li style="margin-bottom: 10px;"><a href="${pageContext.request.contextPath}/videotrimmer" style="color: #bdc3c7; text-decoration: none;">Home</a></li>
                    <li style="margin-bottom: 10px;"><a href="${pageContext.request.contextPath}/trim/mp4" style="color: #bdc3c7; text-decoration: none;">MP4 Cutter</a></li>
                    <li style="margin-bottom: 10px;"><a href="${pageContext.request.contextPath}/trim/mov" style="color: #bdc3c7; text-decoration: none;">MOV Cutter</a></li>
                    <li style="margin-bottom: 10px;"><a href="${pageContext.request.contextPath}/about" style="color: #bdc3c7; text-decoration: none;">About Us</a></li>
                    <li style="margin-bottom: 10px;"><a href="${pageContext.request.contextPath}/contact" style="color: #bdc3c7; text-decoration: none;">Contact</a></li>
                </ul>
            </div>
            
            <!-- Supported Formats -->
            <div>
                <h3 style="margin-bottom: 15px;">Supported Formats</h3>
                <ul style="list-style: none; padding: 0;">
                    <li style="margin-bottom: 8px;">✓ MP4 (H.264/H.265)</li>
                    <li style="margin-bottom: 8px;">✓ MOV (QuickTime)</li>
                    <li style="margin-bottom: 8px;">✓ AVI (Windows Video)</li>
                    <li style="margin-bottom: 8px;">✓ MKV (Matroska)</li>
                    <li style="margin-bottom: 8px;">✓ WEBM (Web Video)</li>
                </ul>
            </div>
            
            <!-- Contact Info -->
            <div>
                <h3 style="margin-bottom: 15px;">Contact Us</h3>
                <ul style="list-style: none; padding: 0;">
                    <li style="margin-bottom: 10px;">📧 Email: support@videocutter.com</li>
                    <li style="margin-bottom: 10px;">🐦 Twitter: @videocutter</li>
                    <li style="margin-bottom: 10px;">💬 Live Chat: 24/7 Support</li>
                </ul>
            </div>
        </div>
        
        <!-- Copyright -->
        <div style="text-align: center; padding-top: 20px; border-top: 1px solid #34495e;">
            <p style="color: #bdc3c7;">&copy; 2024 VideoCutter - Professional Video Trimming Tool. All rights reserved.</p>
            <p style="color: #7f8c8d; font-size: 12px; margin-top: 10px;">
                <a href="${pageContext.request.contextPath}/privacy" style="color: #7f8c8d; text-decoration: none;">Privacy Policy</a> | 
                <a href="${pageContext.request.contextPath}/terms" style="color: #7f8c8d; text-decoration: none;">Terms of Service</a> | 
                <a href="${pageContext.request.contextPath}/sitemap" style="color: #7f8c8d; text-decoration: none;">Sitemap</a>
            </p>
        </div>
    </div>
</footer>