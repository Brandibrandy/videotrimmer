package com.videocutter.service;

import java.io.BufferedReader;
import java.io.File;
import java.io.InputStreamReader;

public class VideoTrimService {
    
    // Trim video using FFmpeg
    public boolean trimVideo(File inputFile, File outputFile, double startTime, double endTime) {
        try {
            System.out.println("========== VIDEOTRIMSERVICE START ==========");
            System.out.println("Input file exists: " + inputFile.exists());
            System.out.println("Input file path: " + inputFile.getAbsolutePath());
            System.out.println("Input file size: " + inputFile.length());
            System.out.println("Output file path: " + outputFile.getAbsolutePath());
            System.out.println("Start time: " + startTime);
            System.out.println("End time: " + endTime);
            
            // Check if FFmpeg is available
            System.out.println("Checking for FFmpeg...");
            try {
                ProcessBuilder checkPb = new ProcessBuilder("which", "ffmpeg");
                Process checkProcess = checkPb.start();
                BufferedReader checkReader = new BufferedReader(new InputStreamReader(checkProcess.getInputStream()));
                String ffmpegPath = checkReader.readLine();
                System.out.println("FFmpeg found at: " + ffmpegPath);
                checkProcess.waitFor();
            } catch (Exception e) {
                System.err.println("FFmpeg check failed: " + e.getMessage());
            }
            
            double duration = endTime - startTime;
            System.out.println("Duration to trim: " + duration);
            
            String startTimeFormatted = formatTime(startTime);
            String durationFormatted = formatTime(duration);
            
            System.out.println("Formatted start: " + startTimeFormatted);
            System.out.println("Formatted duration: " + durationFormatted);
            
            String[] cmd = {
                "ffmpeg",
                "-i", inputFile.getAbsolutePath(),
                "-ss", startTimeFormatted,
                "-t", durationFormatted,
                "-c:v", "libx264",
                "-c:a", "aac",
                "-preset", "fast",
                "-crf", "23",
                "-movflags", "+faststart",
                "-y",
                outputFile.getAbsolutePath()
            };
            
            System.out.println("Running command: " + String.join(" ", cmd));
            
            ProcessBuilder processBuilder = new ProcessBuilder(cmd);
            processBuilder.redirectErrorStream(true);
            Process process = processBuilder.start();
            
            // Read and print all output
            BufferedReader reader = new BufferedReader(new InputStreamReader(process.getInputStream()));
            String line;
            while ((line = reader.readLine()) != null) {
                System.out.println("FFmpeg: " + line);
            }
            
            int exitCode = process.waitFor();
            System.out.println("FFmpeg exit code: " + exitCode);
            
            if (exitCode == 0 && outputFile.exists() && outputFile.length() > 0) {
                System.out.println("Trim SUCCESS! Output size: " + outputFile.length());
                return true;
            } else {
                System.err.println("Trim FAILED! Exit code: " + exitCode);
                System.err.println("Output file exists: " + outputFile.exists());
                if (outputFile.exists()) {
                    System.err.println("Output file size: " + outputFile.length());
                }
                return false;
            }
            
        } catch (Exception e) {
            System.err.println("Trim exception: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    // Fast trim (without re-encoding) - less accurate but faster
    public boolean trimVideoFast(File inputFile, File outputFile, double startTime, double endTime) {
        try {
            String startTimeFormatted = formatTime(startTime);
            String endTimeFormatted = formatTime(endTime);
            
            String[] cmd = {
                "ffmpeg",
                "-i", inputFile.getAbsolutePath(),
                "-ss", startTimeFormatted,
                "-to", endTimeFormatted,
                "-c", "copy",
                "-y",
                outputFile.getAbsolutePath()
            };
            
            System.out.println("Fast trim command: " + String.join(" ", cmd));
            
            ProcessBuilder processBuilder = new ProcessBuilder(cmd);
            processBuilder.redirectErrorStream(true);
            Process process = processBuilder.start();
            
            BufferedReader reader = new BufferedReader(new InputStreamReader(process.getInputStream()));
            String line;
            while ((line = reader.readLine()) != null) {
                System.out.println("FFmpeg: " + line);
            }
            
            int exitCode = process.waitFor();
            System.out.println("FFmpeg exit code: " + exitCode);
            
            return exitCode == 0 && outputFile.exists() && outputFile.length() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Get trimmed video preview
    public File getPreviewSegment(File inputFile, String sessionId, double startTime, double previewDuration) throws Exception {
        File sessionDir = new File(System.getProperty("catalina.base") + File.separator + "temp" + File.separator + "video_uploads", sessionId);
        File previewFile = new File(sessionDir, "preview_" + System.currentTimeMillis() + ".mp4");
        
        String startFormatted = formatTime(startTime);
        String durationFormatted = formatTime(previewDuration);
        
        String[] cmd = {
            "ffmpeg",
            "-i", inputFile.getAbsolutePath(),
            "-ss", startFormatted,
            "-t", durationFormatted,
            "-c:v", "libx264",
            "-c:a", "aac",
            "-preset", "ultrafast",
            "-crf", "30",
            "-y",
            previewFile.getAbsolutePath()
        };
        
        ProcessBuilder processBuilder = new ProcessBuilder(cmd);
        Process process = processBuilder.start();
        int exitCode = process.waitFor();
        
        if (exitCode == 0 && previewFile.exists()) {
            return previewFile;
        }
        return null;
    }
    
    // Format time in seconds to HH:MM:SS.milliseconds
    private String formatTime(double seconds) {
        int hours = (int) (seconds / 3600);
        int minutes = (int) ((seconds % 3600) / 60);
        double secs = seconds % 60;
        
        if (hours > 0) {
            return String.format("%02d:%02d:%06.3f", hours, minutes, secs);
        } else {
            return String.format("%02d:%06.3f", minutes, secs);
        }
    }
    
    // Validate trim parameters
    public boolean validateTrimParams(double startTime, double endTime, double totalDuration) {
        if (startTime < 0 || endTime > totalDuration) {
            return false;
        }
        if (startTime >= endTime) {
            return false;
        }
        if (endTime - startTime < 0.5) {
            return false;
        }
        return true;
    }
}