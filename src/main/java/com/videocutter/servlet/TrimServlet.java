package main.java.com.videocutter.servlet;

import main.java.com.videocutter.model.VideoInfo;
import main.java.com.videocutter.service.VideoTrimService;
import main.java.com.videocutter.util.FileUtil;
import main.java.com.videocutter.util.JsonUtil;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.IOException;

@WebServlet("/trim")
public class TrimServlet extends HttpServlet {
    
    private VideoTrimService videoTrimService = new VideoTrimService();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            String sessionId = request.getSession(true).getId();
            VideoInfo videoInfo = (VideoInfo) request.getSession().getAttribute("videoInfo");
            String uploadedFileName = (String) request.getSession().getAttribute("uploadedFileName");
            
            if (videoInfo == null || uploadedFileName == null) {
                JsonUtil.sendError(response, "No video found. Please upload a video first.");
                return;
            }
            
            double startTime;
            double endTime;
            
            try {
                startTime = Double.parseDouble(request.getParameter("startTime"));
                endTime = Double.parseDouble(request.getParameter("endTime"));
            } catch (NumberFormatException e) {
                JsonUtil.sendError(response, "Invalid time parameters");
                return;
            }
            
            if (!videoTrimService.validateTrimParams(startTime, endTime, videoInfo.getDuration())) {
                JsonUtil.sendError(response, "Invalid trim parameters. Check start and end times.");
                return;
            }
            
            File inputFile = FileUtil.getUploadedFile(sessionId, uploadedFileName);
            if (!inputFile.exists()) {
                JsonUtil.sendError(response, "Video file not found");
                return;
            }
            
            File outputFile = FileUtil.getTrimmedFile(sessionId, videoInfo.getFileName());
            boolean success = videoTrimService.trimVideo(inputFile, outputFile, startTime, endTime);
            
            if (success) {
                request.getSession().setAttribute("trimmedFileName", outputFile.getName());
                
                JsonUtil.sendSuccessWithData(response, "Video trimmed successfully", 
                    new TrimResult(outputFile.getName(), outputFile.length(), endTime - startTime));
            } else {
                JsonUtil.sendError(response, "Failed to trim video. Please try again.");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            JsonUtil.sendError(response, "Trim failed: " + e.getMessage());
        }
    }
    
    class TrimResult {
        private String fileName;
        private long fileSize;
        private double duration;
        
        public TrimResult(String fileName, long fileSize, double duration) {
            this.fileName = fileName;
            this.fileSize = fileSize;
            this.duration = duration;
        }
        
        public String getFileName() { return fileName; }
        public long getFileSize() { return fileSize; }
        public double getDuration() { return duration; }
    }
}