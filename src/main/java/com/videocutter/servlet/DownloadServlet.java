package main.java.com.videocutter.servlet;

import main.java.com.videocutter.model.VideoInfo;
import main.java.com.videocutter.util.FileUtil;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.FileInputStream;
import java.io.OutputStream;
import java.io.IOException;

@WebServlet("/api/download")
public class DownloadServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        System.out.println("=== DownloadServlet received request ===");
        
        try {
            String sessionId = request.getSession(true).getId();
            String trimmedFileName = (String) request.getSession().getAttribute("trimmedFileName");
            VideoInfo videoInfo = (VideoInfo) request.getSession().getAttribute("videoInfo");
            
            if (trimmedFileName == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "No trimmed video available");
                return;
            }
            
            File trimmedFile = FileUtil.getUploadedFile(sessionId, trimmedFileName);
            
            if (!trimmedFile.exists()) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Trimmed video file not found");
                return;
            }
            
            String originalFileName = videoInfo != null ? videoInfo.getFileName() : "video.mp4";
            String downloadFileName = "trimmed_" + originalFileName;
            
            response.setContentType(FileUtil.getMimeType(downloadFileName));
            response.setContentLength((int) trimmedFile.length());
            response.setHeader("Content-Disposition", "attachment; filename=\"" + downloadFileName + "\"");
            
            try (FileInputStream fis = new FileInputStream(trimmedFile);
                 OutputStream os = response.getOutputStream()) {
                byte[] buffer = new byte[4096];
                int bytesRead;
                while ((bytesRead = fis.read(buffer)) != -1) {
                    os.write(buffer, 0, bytesRead);
                }
                os.flush();
            }
            
            System.out.println("Download completed: " + downloadFileName);
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Download failed");
        }
    }
}