package com.videocutter.servlet;

import com.videocutter.model.VideoInfo;
import com.videocutter.service.VideoTrimService;
import com.videocutter.util.FileUtil;
import com.google.gson.Gson;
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
import java.io.PrintWriter;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.util.stream.Collectors;

@WebServlet("/api/trim")
@MultipartConfig
public class TrimServlet extends HttpServlet {
    
    private static final long serialVersionUID = 1L;
    private static final Gson gson = new Gson();
    private VideoTrimService videoTrimService = new VideoTrimService();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        JsonObject jsonResponse = new JsonObject();
        
        try {
            String sessionId = request.getSession(true).getId();
            VideoInfo videoInfo = (VideoInfo) request.getSession().getAttribute("videoInfo");
            String uploadedFileName = (String) request.getSession().getAttribute("uploadedFileName");
            
            System.out.println("=== TrimServlet START ===");
            
            if (videoInfo == null || uploadedFileName == null) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("error", "No video found. Please upload first.");
                out.print(gson.toJson(jsonResponse));
                return;
            }
            
            // Read parameters from multipart form data
            double startTime = 0;
            double endTime = 0;
            boolean foundStart = false;
            boolean foundEnd = false;
            
            for (Part part : request.getParts()) {
                String name = part.getName();
                if ("startTime".equals(name)) {
                    String value = new BufferedReader(new InputStreamReader(part.getInputStream()))
                        .lines().collect(Collectors.joining());
                    startTime = Double.parseDouble(value);
                    foundStart = true;
                } else if ("endTime".equals(name)) {
                    String value = new BufferedReader(new InputStreamReader(part.getInputStream()))
                        .lines().collect(Collectors.joining());
                    endTime = Double.parseDouble(value);
                    foundEnd = true;
                }
            }
            
            if (!foundStart || !foundEnd) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("error", "Missing startTime or endTime parameters");
                out.print(gson.toJson(jsonResponse));
                return;
            }
            
            System.out.println("Trimming from " + startTime + " to " + endTime);
            
            File inputFile = FileUtil.getUploadedFile(sessionId, uploadedFileName);
            File outputFile = FileUtil.getTrimmedFile(sessionId, videoInfo.getFileName());
            
            // Run trim in a separate thread with timeout
            boolean success = videoTrimService.trimVideo(inputFile, outputFile, startTime, endTime);
            
            if (success && outputFile.exists() && outputFile.length() > 0) {
                request.getSession().setAttribute("trimmedFileName", outputFile.getName());
                jsonResponse.addProperty("success", true);
                jsonResponse.addProperty("message", "Video trimmed successfully");
                jsonResponse.addProperty("fileName", outputFile.getName());
                jsonResponse.addProperty("fileSize", outputFile.length());
                jsonResponse.addProperty("duration", endTime - startTime);
                System.out.println("Trim SUCCESS! Sending response.");
            } else {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("error", "Failed to trim video");
                System.out.println("Trim FAILED!");
            }
            
            out.print(gson.toJson(jsonResponse));
            out.flush();
            System.out.println("Response sent: " + jsonResponse.toString());
            
        } catch (Exception e) {
            System.err.println("TrimServlet error: " + e.getMessage());
            e.printStackTrace();
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("error", e.getMessage());
            out.print(gson.toJson(jsonResponse));
            out.flush();
        }
    }
}