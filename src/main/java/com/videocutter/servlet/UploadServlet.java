package main.java.com.videocutter.servlet;

import main.java.com.videocutter.model.VideoInfo;
import main.java.com.videocutter.service.VideoInfoService;
import main.java.com.videocutter.util.FileUtil;
import main.java.com.videocutter.util.JsonUtil;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;

@WebServlet("/upload")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 10,
    maxFileSize = 1024 * 1024 * 500,
    maxRequestSize = 1024 * 1024 * 1000
)
public class UploadServlet extends HttpServlet {
    
    private VideoInfoService videoInfoService = new VideoInfoService();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            String sessionId = request.getSession(true).getId();
            Part filePart = request.getPart("videoFile");
            String fileName = getFileName(filePart);
            
            if (fileName == null || fileName.isEmpty()) {
                JsonUtil.sendError(response, "No file uploaded");
                return;
            }
            
            if (!FileUtil.isValidVideoFormat(fileName)) {
                JsonUtil.sendError(response, "Invalid video format. Supported: MP4, MOV, AVI, MKV, WEBM");
                return;
            }
            
            byte[] fileContent = filePart.getInputStream().readAllBytes();
            File uploadedFile = FileUtil.saveUploadedFile(sessionId, fileName, fileContent);
            VideoInfo videoInfo = videoInfoService.getVideoInfoSimple(uploadedFile, sessionId, fileName);
            
            request.getSession().setAttribute("videoInfo", videoInfo);
            request.getSession().setAttribute("uploadedFileName", uploadedFile.getName());
            
            JsonUtil.sendSuccessWithData(response, "Video uploaded successfully", videoInfo);
            
        } catch (Exception e) {
            e.printStackTrace();
            JsonUtil.sendError(response, "Upload failed: " + e.getMessage());
        }
    }
    
    private String getFileName(Part part) {
        String contentDisposition = part.getHeader("content-disposition");
        if (contentDisposition != null) {
            for (String token : contentDisposition.split(";")) {
                if (token.trim().startsWith("filename")) {
                    return token.substring(token.indexOf("=") + 2, token.length() - 1);
                }
            }
        }
        return null;
    }
}