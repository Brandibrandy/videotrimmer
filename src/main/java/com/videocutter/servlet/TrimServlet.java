package com.videocutter.servlet;

import com.google.gson.JsonObject;
import com.videocutter.model.VideoInfo;
import com.videocutter.service.VideoTrimService;
import com.videocutter.util.FileUtil;
import com.videocutter.util.JsonUtil;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.nio.charset.StandardCharsets;

@WebServlet("/api/trim")
@MultipartConfig
public class TrimServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final VideoTrimService videoTrimService = new VideoTrimService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        try {
            HttpSession session = request.getSession(false);
            VideoInfo videoInfo = session == null ? null : (VideoInfo) session.getAttribute("videoInfo");
            String uploadedFileName = session == null ? null : (String) session.getAttribute("uploadedFileName");
            if (videoInfo == null || uploadedFileName == null) {
                JsonUtil.sendError(response, "Upload a video before extracting a clip.",
                    HttpServletResponse.SC_CONFLICT);
                return;
            }

            Double startTime = null;
            Double endTime = null;
            for (Part part : request.getParts()) {
                if ("startTime".equals(part.getName())) {
                    startTime = parseTime(part);
                } else if ("endTime".equals(part.getName())) {
                    endTime = parseTime(part);
                }
            }

            if (startTime == null || endTime == null) {
                JsonUtil.sendError(response, "Choose both a start time and an end time.",
                    HttpServletResponse.SC_BAD_REQUEST);
                return;
            }
            if (!Double.isFinite(startTime) || !Double.isFinite(endTime) ||
                    !videoTrimService.validateTrimParams(startTime, endTime, videoInfo.getDuration())) {
                JsonUtil.sendError(response, "Choose a valid range of at least 0.5 seconds within the video.",
                    HttpServletResponse.SC_BAD_REQUEST);
                return;
            }

            String sessionId = session.getId();
            File inputFile = FileUtil.getUploadedFile(sessionId, uploadedFileName);
            if (!inputFile.isFile()) {
                JsonUtil.sendError(response, "The uploaded video is no longer available. Upload it again.",
                    HttpServletResponse.SC_CONFLICT);
                return;
            }

            File outputFile = FileUtil.getTrimmedFile(sessionId, videoInfo.getFileName());
            if (!videoTrimService.trimVideo(inputFile, outputFile, startTime, endTime)) {
                JsonUtil.sendError(response,
                    "The clip could not be extracted. Check that the video is valid and try again.",
                    JsonUtil.SC_UNPROCESSABLE_ENTITY);
                return;
            }

            session.setAttribute("trimmedFileName", outputFile.getName());
            JsonObject result = new JsonObject();
            result.addProperty("success", true);
            result.addProperty("message", "Clip extracted successfully.");
            result.addProperty("fileName", outputFile.getName());
            result.addProperty("fileSize", outputFile.length());
            result.addProperty("duration", endTime - startTime);
            JsonUtil.sendJsonResponse(response, result);
        } catch (NumberFormatException e) {
            JsonUtil.sendError(response, "Enter start and end times as valid numbers.",
                HttpServletResponse.SC_BAD_REQUEST);
        } catch (ServletException e) {
            getServletContext().log("Could not read video trim request.", e);
            JsonUtil.sendError(response, "The trim request could not be read. Please try again.",
                HttpServletResponse.SC_BAD_REQUEST);
        } catch (Exception e) {
            getServletContext().log("Video trim failed.", e);
            JsonUtil.sendError(response, "The clip could not be extracted. Please try again.",
                HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }

    private Double parseTime(Part part) throws IOException {
        String value = new String(part.getInputStream().readAllBytes(), StandardCharsets.UTF_8).trim();
        if (value.isEmpty()) {
            return null;
        }
        return Double.valueOf(value);
    }
}
