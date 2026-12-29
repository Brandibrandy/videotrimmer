package com.videocutter.servlet;

import com.videocutter.util.FileUtil;
import com.videocutter.util.JsonUtil;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/api/clear")
public class ClearServlet extends HttpServlet {
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        System.out.println("=== ClearServlet received request ===");
        
        try {
            String sessionId = request.getSession(true).getId();
            FileUtil.clearSessionFiles(sessionId);
            
            request.getSession().removeAttribute("videoInfo");
            request.getSession().removeAttribute("uploadedFileName");
            request.getSession().removeAttribute("trimmedFileName");
            
            JsonUtil.sendSuccess(response, "Session cleared successfully");
        } catch (Exception e) {
            getServletContext().log("Could not clear the current video session.", e);
            JsonUtil.sendError(response, "The session files could not be removed. Please try again.",
                HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }
}