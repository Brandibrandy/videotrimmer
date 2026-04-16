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

@WebServlet("/api/upload")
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
        
        System.out.println("=== UploadServlet received request ===");
        System.out.println("Content-Type: " + request.getContentType());
        System.out.println("Method: " + request.getMethod());
        
        try {
            String sessionId = request.getSession(true).getId();
            System.out.println("Session ID: " + sessionId);
            
            Part filePart = request.getPart("videoFile");
            if (filePart == null) {
                System.out.println("ERROR: No file part found!");
                JsonUtil.sendError(response, "No file part found");
                return;
            }
            
            String fileName = getFileName(filePart);
            System.out.println("File name: " + fileName);
            
            if (fileName == null || fileName.isEmpty()) {
                JsonUtil.sendError(response, "No file uploaded");
                return;
            }
            
            if (!FileUtil.isValidVideoFormat(fileName)) {
                JsonUtil.sendError(response, "Invalid video format. Supported: MP4, MOV, AVI, MKV, WEBM");
                return;
            }
            
            byte[] fileContent = filePart.getInputStream().readAllBytes();
            System.out.println("File size: " + fileContent.length + " bytes");
            
            File uploadedFile = FileUtil.saveUploadedFile(sessionId, fileName, fileContent);
            System.out.println("Saved to: " + uploadedFile.getAbsolutePath());
            
            VideoInfo videoInfo = videoInfoService.getVideoInfoSimple(uploadedFile, sessionId, fileName);
            System.out.println("Video info: " + videoInfo.getFileName() + ", duration: " + videoInfo.getDuration());
            
            request.getSession().setAttribute("videoInfo", videoInfo);
            request.getSession().setAttribute("uploadedFileName", uploadedFile.getName());
            
            JsonUtil.sendSuccessWithData(response, "Video uploaded successfully", videoInfo);
            System.out.println("Upload successful!");
            
        } catch (Exception e) {
            System.err.println("Upload error: " + e.getMessage());
            e.printStackTrace();
            JsonUtil.sendError(response, "Upload failed: " + e.getMessage());
        }
    }
    
    private String getFileName(Part part) {
        String contentDisposition = part.getHeader("content-disposition");
        System.out.println("Content-Disposition: " + contentDisposition);
        if (contentDisposition != null) {
            for (String token : contentDisposition.split(";")) {
                if (token.trim().startsWith("filename")) {
                    String fileName = token.substring(token.indexOf("=") + 2, token.length() - 1);
                    System.out.println("Extracted filename: " + fileName);
                    return fileName;
                }
            }
        }
        return null;
    }
}