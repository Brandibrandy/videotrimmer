package com.videocutter.servlet;

import com.videocutter.model.VideoInfo;
import com.videocutter.util.FileUtil;
import com.videocutter.util.JsonUtil;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.FileInputStream;
import java.io.OutputStream;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

@WebServlet("/api/download")
public class DownloadServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            if (request.getSession(false) == null) {
                JsonUtil.sendError(response, "Upload and extract a clip before downloading.",
                    HttpServletResponse.SC_CONFLICT);
                return;
            }
            String sessionId = request.getSession(false).getId();
            String trimmedFileName = (String) request.getSession(false).getAttribute("trimmedFileName");
            VideoInfo videoInfo = (VideoInfo) request.getSession(false).getAttribute("videoInfo");

            if (trimmedFileName == null) {
                JsonUtil.sendError(response, "There is no extracted clip to download.",
                    HttpServletResponse.SC_NOT_FOUND);
                return;
            }

            File trimmedFile = FileUtil.getUploadedFile(sessionId, trimmedFileName);
            if (!trimmedFile.isFile()) {
                JsonUtil.sendError(response, "The extracted clip is no longer available. Trim the video again.",
                    HttpServletResponse.SC_NOT_FOUND);
                return;
            }

            String originalFileName = videoInfo != null
                ? FileUtil.sanitizeFileName(videoInfo.getFileName()) : "video.mp4";
            String downloadFileName = "trimmed_" + originalFileName;
            String encodedFileName = URLEncoder.encode(downloadFileName, StandardCharsets.UTF_8.name())
                .replace("+", "%20");
            response.setContentType(FileUtil.getMimeType(downloadFileName));
            response.setContentLength((int) trimmedFile.length());
            response.setHeader("Content-Disposition",
                "attachment; filename=\"" + downloadFileName.replace("\"", "_") +
                    "\"; filename*=UTF-8''" + encodedFileName);
            response.setHeader("Cache-Control", "no-store");
            response.setHeader("X-Content-Type-Options", "nosniff");

            try (FileInputStream fis = new FileInputStream(trimmedFile);
                 OutputStream os = response.getOutputStream()) {
                byte[] buffer = new byte[4096];
                int bytesRead;
                while ((bytesRead = fis.read(buffer)) != -1) {
                    os.write(buffer, 0, bytesRead);
                }
                os.flush();
            }
        } catch (Exception e) {
            getServletContext().log("Video download failed.", e);
            if (!response.isCommitted()) {
                JsonUtil.sendError(response, "The download could not be completed. Please try again.",
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            }
        }
    }
}