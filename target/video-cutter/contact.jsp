<!DOCTYPE html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact Us - VideoCutter Support</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; }
        .container { max-width: 1200px; margin: 0 auto; padding: 20px; }
        .content { background: rgba(255, 255, 255, 0.95); border-radius: 20px; padding: 40px; margin: 30px 0; }
        h1 { color: #667eea; margin-bottom: 20px; }
        .contact-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 40px; margin-top: 30px; }
        .contact-info { background: #f8f9fa; padding: 30px; border-radius: 10px; }
        .contact-form input, .contact-form textarea { width: 100%; padding: 12px; margin-bottom: 15px; border: 2px solid #e0e0e0; border-radius: 8px; font-size: 16px; }
        .contact-form textarea { min-height: 150px; resize: vertical; }
        .submit-btn { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 12px 30px; border: none; border-radius: 25px; cursor: pointer; font-size: 16px; font-weight: 600; }
        .info-item { margin-bottom: 25px; display: flex; align-items: center; gap: 15px; }
        .info-icon { font-size: 24px; }
        .social-links { display: flex; gap: 15px; margin-top: 20px; }
        .social-link { padding: 10px 20px; background: #667eea; color: white; text-decoration: none; border-radius: 8px; display: inline-block; }
        @media (max-width: 768px) { .contact-grid { grid-template-columns: 1fr; } }
    </style>
</head>
<body>
    <%@ include file="header.jsp" %>
    
    <div class="container">
        <div class="content">
            <h1>Contact Us</h1>
            <p>Have questions, suggestions, or need support? We're here to help! Reach out to us through any of the channels below.</p>
            
            <div class="contact-grid">
                <div class="contact-info">
                    <h2>Get in Touch</h2>
                    <div class="info-item">
                        <div class="info-icon">📍</div>
                        <div>123 Video Street, Digital City, DC 12345</div>
                    </div>
                    <div class="info-item">
                        <div class="info-icon">📧</div>
                        <div>support@videocutter.com</div>
                    </div>
                    <div class="info-item">
                        <div class="info-icon">📞</div>
                        <div>+1 (555) 123-4567</div>
                    </div>
                    <div class="info-item">
                        <div class="info-icon">⏰</div>
                        <div>Monday - Friday: 9AM - 6PM EST</div>
                    </div>
                    
                    <h3 style="margin: 20px 0 10px 0;">Follow Us</h3>
                    <div class="social-links">
                        <a href="#" class="social-link">Twitter</a>
                        <a href="#" class="social-link">Facebook</a>
                        <a href="#" class="social-link">Instagram</a>
                        <a href="#" class="social-link">LinkedIn</a>
                    </div>
                </div>
                
                <div class="contact-form">
                    <h2>Send us a Message</h2>
                    <form id="contactForm">
                        <input type="text" id="name" placeholder="Your Name" required>
                        <input type="email" id="email" placeholder="Email Address" required>
                        <input type="text" id="subject" placeholder="Subject" required>
                        <textarea id="message" placeholder="Your Message" required></textarea>
                        <button type="submit" class="submit-btn">Send Message</button>
                    </form>
                    <p id="formStatus" style="margin-top: 15px; color: #4caf50; display: none;"></p>
                </div>
            </div>
        </div>
    </div>
    
    <script>
        document.getElementById('contactForm').addEventListener('submit', function(e) {
            e.preventDefault();
            const status = document.getElementById('formStatus');
            status.textContent = 'Thank you! We\'ll get back to you soon.';
            status.style.display = 'block';
            this.reset();
            setTimeout(() => { status.style.display = 'none'; }, 5000);
        });
    </script>
    
    <%@ include file="footer.jsp" %>
</body>
</html>