package main.java.com.videocutter.service;

import main.java.com.videocutter.model.VideoInfo;
import main.java.com.videocutter.util.FileUtil;
import java.io.BufferedReader;
import java.io.File;
import java.io.InputStreamReader;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class VideoInfoService {
    
    // Get video information using FFprobe
    public VideoInfo getVideoInfo(File videoFile, String sessionId, String fileName) throws Exception {
        VideoInfo videoInfo = new VideoInfo();
        videoInfo.setFilePath(videoFile.getAbsolutePath());
        videoInfo.setSessionId(sessionId);
        videoInfo.setFileName(fileName);
        videoInfo.setFileSize(videoFile.length());
        videoInfo.setFormat(FileUtil.getFileExtension(fileName));
        
        // Use ProcessBuilder instead of Runtime.exec() (better practice)
        ProcessBuilder processBuilder = new ProcessBuilder(
            "ffprobe", "-v", "quiet", "-print_format", "json", 
            "-show_format", "-show_streams", videoFile.getAbsolutePath()
        );
        
        Process process = processBuilder.start();
        BufferedReader reader = new BufferedReader(new InputStreamReader(process.getInputStream()));
        StringBuilder output = new StringBuilder();
        String line;
        while ((line = reader.readLine()) != null) {
            output.append(line);
        }
        int exitCode = process.waitFor();
        
        if (exitCode == 0) {
            parseVideoInfoFromJson(output.toString(), videoInfo);
        }
        
        return videoInfo;
    }
    
    // Parse video info using regex (no deprecated APIs)
    private void parseVideoInfoFromJson(String json, VideoInfo videoInfo) {
        // Extract duration - using safer pattern
        Pattern durationPattern = Pattern.compile("\"duration\"\\s*:\\s*\"?([0-9.]+)\"?");
        Matcher durationMatcher = durationPattern.matcher(json);
        if (durationMatcher.find()) {
            try {
                double duration = Double.parseDouble(durationMatcher.group(1));
                videoInfo.setDuration(duration);
            } catch (NumberFormatException e) {
                // Fallback to 0
                videoInfo.setDuration(0);
            }
        }
        
        // Extract width
        Pattern widthPattern = Pattern.compile("\"width\"\\s*:\\s*(\\d+)");
        Matcher widthMatcher = widthPattern.matcher(json);
        if (widthMatcher.find()) {
            try {
                videoInfo.setWidth(Integer.parseInt(widthMatcher.group(1)));
            } catch (NumberFormatException e) {
                videoInfo.setWidth(0);
            }
        }
        
        // Extract height
        Pattern heightPattern = Pattern.compile("\"height\"\\s*:\\s*(\\d+)");
        Matcher heightMatcher = heightPattern.matcher(json);
        if (heightMatcher.find()) {
            try {
                videoInfo.setHeight(Integer.parseInt(heightMatcher.group(1)));
            } catch (NumberFormatException e) {
                videoInfo.setHeight(0);
            }
        }
        
        // Extract video codec
        Pattern videoCodecPattern = Pattern.compile("\"codec_name\"\\s*:\\s*\"([^\"]+)\".*?\"codec_type\"\\s*:\\s*\"video\"");
        Matcher videoCodecMatcher = videoCodecPattern.matcher(json);
        if (videoCodecMatcher.find()) {
            videoInfo.setVideoCodec(videoCodecMatcher.group(1));
        }
    }
    
    // Alternative: Use command line to get video info (simpler parsing - no regex)
    public VideoInfo getVideoInfoSimple(File videoFile, String sessionId, String fileName) throws Exception {
        VideoInfo videoInfo = new VideoInfo();
        videoInfo.setFilePath(videoFile.getAbsolutePath());
        videoInfo.setSessionId(sessionId);
        videoInfo.setFileName(fileName);
        videoInfo.setFileSize(videoFile.length());
        videoInfo.setFormat(FileUtil.getFileExtension(fileName));
        
        // Get duration using ProcessBuilder
        ProcessBuilder durationBuilder = new ProcessBuilder(
            "ffprobe", "-v", "error", "-show_entries", "format=duration", 
            "-of", "default=noprint_wrappers=1:nokey=1", videoFile.getAbsolutePath()
        );
        
        Process durationProcess = durationBuilder.start();
        BufferedReader durationReader = new BufferedReader(new InputStreamReader(durationProcess.getInputStream()));
        String durationStr = durationReader.readLine();
        if (durationStr != null && !durationStr.isEmpty()) {
            try {
                double duration = Double.parseDouble(durationStr);
                videoInfo.setDuration(duration);
            } catch (NumberFormatException e) {
                videoInfo.setDuration(0);
            }
        }
        durationProcess.waitFor();
        
        // Get resolution using ProcessBuilder
        ProcessBuilder resolutionBuilder = new ProcessBuilder(
            "ffprobe", "-v", "error", "-select_streams", "v:0", 
            "-show_entries", "stream=width,height", "-of", "csv=p=0", 
            videoFile.getAbsolutePath()
        );
        
        Process resolutionProcess = resolutionBuilder.start();
        BufferedReader resolutionReader = new BufferedReader(new InputStreamReader(resolutionProcess.getInputStream()));
        String resolutionStr = resolutionReader.readLine();
        if (resolutionStr != null && !resolutionStr.isEmpty()) {
            String[] dimensions = resolutionStr.split(",");
            if (dimensions.length == 2) {
                try {
                    videoInfo.setWidth(Integer.parseInt(dimensions[0]));
                    videoInfo.setHeight(Integer.parseInt(dimensions[1]));
                } catch (NumberFormatException e) {
                    // Keep defaults
                }
            }
        }
        resolutionProcess.waitFor();
        
        // Get codec info
        ProcessBuilder codecBuilder = new ProcessBuilder(
            "ffprobe", "-v", "error", "-select_streams", "v:0", 
            "-show_entries", "stream=codec_name", "-of", "default=noprint_wrappers=1:nokey=1",
            videoFile.getAbsolutePath()
        );
        
        Process codecProcess = codecBuilder.start();
        BufferedReader codecReader = new BufferedReader(new InputStreamReader(codecProcess.getInputStream()));
        String codec = codecReader.readLine();
        if (codec != null) {
            videoInfo.setVideoCodec(codec);
        }
        codecProcess.waitFor();
        
        return videoInfo;
    }
} 