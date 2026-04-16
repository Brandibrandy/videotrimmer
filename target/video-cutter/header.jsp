<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<header style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 15px 0; box-shadow: 0 2px 10px rgba(0,0,0,0.1);">
    <div style="max-width: 1400px; margin: 0 auto; padding: 0 20px; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap;">
        <!-- Logo -->
        <div class="logo">
            <a href="${pageContext.request.contextPath}/videotrimmer" style="text-decoration: none;">
                <h2 style="color: white; margin: 0;">🎬 VideoCutter</h2>
            </a>
            <p style="color: rgba(255,255,255,0.8); font-size: 12px; margin: 0;">Professional Video Trimmer</p>
        </div>
        
        <!-- Main Navigation -->
        <nav>
            <ul style="display: flex; list-style: none; gap: 20px; margin: 0; padding: 0; flex-wrap: wrap;">
                <li><a href="${pageContext.request.contextPath}/videotrimmer" style="color: white; text-decoration: none; padding: 8px 15px; border-radius: 20px; transition: all 0.3s;">Home</a></li>
                <li><a href="${pageContext.request.contextPath}/trim/mp4" style="color: white; text-decoration: none; padding: 8px 15px; border-radius: 20px;">MP4</a></li>
                <li><a href="${pageContext.request.contextPath}/trim/mov" style="color: white; text-decoration: none; padding: 8px 15px; border-radius: 20px;">MOV</a></li>
                <li><a href="${pageContext.request.contextPath}/trim/avi" style="color: white; text-decoration: none; padding: 8px 15px; border-radius: 20px;">AVI</a></li>
                <li><a href="${pageContext.request.contextPath}/trim/mkv" style="color: white; text-decoration: none; padding: 8px 15px; border-radius: 20px;">MKV</a></li>
                <li><a href="${pageContext.request.contextPath}/trim/webm" style="color: white; text-decoration: none; padding: 8px 15px; border-radius: 20px;">WEBM</a></li>
            </ul>
        </nav>
        
        <!-- Right Navigation -->
        <div class="right-nav">
            <ul style="display: flex; list-style: none; gap: 15px; margin: 0; padding: 0;">
                <li><a href="${pageContext.request.contextPath}/about" style="color: white; text-decoration: none;">About</a></li>
                <li><a href="${pageContext.request.contextPath}/contact" style="color: white; text-decoration: none;">Contact</a></li>
                <li><a href="${pageContext.request.contextPath}/faq" style="color: white; text-decoration: none;">FAQ</a></li>
            </ul>
        </div>
    </div>
</header>

<style>
    nav ul li a:hover {
        background: rgba(255,255,255,0.2);
        transform: translateY(-2px);
    }
    
    @media (max-width: 768px) {
        header > div {
            flex-direction: column;
            gap: 15px;
            text-align: center;
        }
        
        nav ul, .right-nav ul {
            justify-content: center;
        }
    }
</style>