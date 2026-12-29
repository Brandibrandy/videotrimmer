package com.videocutter.servlet;

import com.videocutter.model.VideoInfo;
import com.videocutter.service.FilmstripService;
import com.videocutter.util.JsonUtil;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.OutputStream;

@WebServlet("/api/filmstrip")
public class FilmstripServlet extends HttpServlet {

    private final FilmstripService filmstripService = new FilmstripService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        VideoInfo videoInfo = session == null ? null : (VideoInfo) session.getAttribute("videoInfo");
        if (session == null || videoInfo == null || videoInfo.getFilePath() == null) {
            JsonUtil.sendError(response, "Upload a video before preparing its preview frames.",
                HttpServletResponse.SC_CONFLICT);
            return;
        }

        File videoFile = new File(videoInfo.getFilePath());
        if (!session.getId().equals(videoInfo.getSessionId()) || !videoFile.isFile()) {
            JsonUtil.sendError(response, "The uploaded video is no longer available. Upload it again.",
                HttpServletResponse.SC_CONFLICT);
            return;
        }

        File filmstripFile;
        try {
            filmstripFile = filmstripService.getOrCreateFilmstrip(videoFile, videoInfo.getDuration());
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            getServletContext().log("Video preview frame generation was interrupted.", e);
            JsonUtil.sendError(response, "Video preview frames could not be prepared. You can still use the time controls.",
                JsonUtil.SC_UNPROCESSABLE_ENTITY);
            return;
        } catch (IOException e) {
            getServletContext().log("Video preview frame generation failed.", e);
            JsonUtil.sendError(response, "Video preview frames are unavailable. You can still use the time controls.",
                JsonUtil.SC_UNPROCESSABLE_ENTITY);
            return;
        }

        response.setContentType("image/png");
        response.setContentLengthLong(filmstripFile.length());
        response.setHeader("Cache-Control", "private, no-store");
        response.setHeader("X-Content-Type-Options", "nosniff");
        try (FileInputStream input = new FileInputStream(filmstripFile);
             OutputStream output = response.getOutputStream()) {
            byte[] buffer = new byte[8192];
            int bytesRead;
            while ((bytesRead = input.read(buffer)) != -1) {
                output.write(buffer, 0, bytesRead);
            }
        }
    }
}
