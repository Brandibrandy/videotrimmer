package com.videocutter.servlet;

import com.videocutter.model.VideoInfo;
import com.videocutter.service.VideoInfoService;
import com.videocutter.util.FileUtil;
import com.videocutter.util.JsonUtil;
import com.google.gson.JsonObject;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;

@WebServlet("/api/upload")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 10,
    maxFileSize = 2_000_000_000L,
    maxRequestSize = 2_001_048_576L
)
public class UploadServlet extends HttpServlet {
    
    private VideoInfoService videoInfoService = new VideoInfoService();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        try {
            String sessionId = request.getSession(true).getId();
            Part filePart = request.getPart("videoFile");
            if (filePart == null) {
                JsonUtil.sendError(response, "Choose a video file to upload.", HttpServletResponse.SC_BAD_REQUEST);
                return;
            }

            if (filePart.getSize() == 0) {
                JsonUtil.sendError(response, "The selected file is empty.", HttpServletResponse.SC_BAD_REQUEST);
                return;
            }

            if (filePart.getSize() > 2_000_000_000L) {
                JsonUtil.sendError(response, "The file is larger than the 2 GB upload limit.",
                    HttpServletResponse.SC_REQUEST_ENTITY_TOO_LARGE);
                return;
            }

            String fileName = FileUtil.sanitizeFileName(filePart.getSubmittedFileName());
            if (!FileUtil.isValidVideoFormat(fileName)) {
                JsonUtil.sendError(response,
                    "Unsupported video format. Choose MP4, MOV, AVI, MKV, WEBM, FLV, WMV, M4V, MPG, or MPEG.",
                    HttpServletResponse.SC_UNSUPPORTED_MEDIA_TYPE);
                return;
            }

            File uploadedFile;
            try (InputStream input = filePart.getInputStream()) {
                uploadedFile = FileUtil.saveUploadedFile(sessionId, fileName, input);
            } catch (IOException e) {
                getServletContext().log("Could not store uploaded video.", e);
                JsonUtil.sendError(response, "The video could not be stored. Check available disk space and try again.",
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                return;
            }

            VideoInfo videoInfo;
            try {
                videoInfo = videoInfoService.getVideoInfoSimple(uploadedFile, sessionId, fileName);
                if (videoInfo.getDuration() <= 0 || videoInfo.getWidth() <= 0 || videoInfo.getHeight() <= 0) {
                    FileUtil.deleteFile(uploadedFile);
                    JsonUtil.sendError(response,
                        "We could not find a readable video stream. Check that the file is a valid video.",
                        JsonUtil.SC_UNPROCESSABLE_ENTITY);
                    return;
                }
            } catch (Exception e) {
                FileUtil.deleteFile(uploadedFile);
                getServletContext().log("Could not inspect uploaded video.", e);
                JsonUtil.sendError(response,
                    "We could not inspect this video. Make sure FFmpeg and FFprobe are installed and try another file.",
                    JsonUtil.SC_UNPROCESSABLE_ENTITY);
                return;
            }

            request.getSession().setAttribute("videoInfo", videoInfo);
            request.getSession().setAttribute("uploadedFileName", uploadedFile.getName());
            JsonObject data = new JsonObject();
            data.addProperty("fileName", videoInfo.getFileName());
            data.addProperty("duration", videoInfo.getDuration());
            data.addProperty("width", videoInfo.getWidth());
            data.addProperty("height", videoInfo.getHeight());
            data.addProperty("fileSize", videoInfo.getFileSize());
            data.addProperty("format", videoInfo.getFormat());
            data.addProperty("videoCodec", videoInfo.getVideoCodec());
            JsonUtil.sendSuccessWithData(response, "Video uploaded successfully", data);

        } catch (IllegalStateException e) {
            JsonUtil.sendError(response, "The file is larger than the 2 GB upload limit.",
                HttpServletResponse.SC_REQUEST_ENTITY_TOO_LARGE);
        } catch (ServletException e) {
            getServletContext().log("Could not read uploaded video request.", e);
            if (isUploadLimitExceeded(e)) {
                JsonUtil.sendError(response, "The file is larger than the 2 GB upload limit.",
                    HttpServletResponse.SC_REQUEST_ENTITY_TOO_LARGE);
            } else {
                JsonUtil.sendError(response, "The upload could not be read. Choose a valid video file and try again.",
                    HttpServletResponse.SC_BAD_REQUEST);
            }
        } catch (Exception e) {
            getServletContext().log("Video upload failed.", e);
            JsonUtil.sendError(response, "The upload could not be completed. Please try again.",
                HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }

    private boolean isUploadLimitExceeded(Throwable error) {
        Throwable current = error;
        while (current != null) {
            if (current instanceof IllegalStateException) {
                return true;
            }
            current = current.getCause();
        }
        return false;
    }
}