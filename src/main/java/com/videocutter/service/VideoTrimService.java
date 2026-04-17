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
            
            // CRITICAL: Ensure output directory exists
            File outputDir = outputFile.getParentFile();
            if (outputDir != null && !outputDir.exists()) {
                System.out.println("Creating output directory: " + outputDir.getAbsolutePath());
                outputDir.mkdirs();
            }
            
            // Also ensure the temp directory for video_uploads exists
            File videoUploadsDir = new File(System.getProperty("java.io.tmpdir"), "video_uploads");
            if (!videoUploadsDir.exists()) {
                System.out.println("Creating video_uploads directory: " + videoUploadsDir.getAbsolutePath());
                videoUploadsDir.mkdirs();
            }
            
            System.out.println("Output directory writable: " + outputDir.canWrite());
            
            double duration = endTime - startTime;
            System.out.println("Duration to trim: " + duration);
            
            String startTimeFormatted = formatTime(startTime);
            String durationFormatted = formatTime(duration);
            
            System.out.println("Formatted start: " + startTimeFormatted);
            System.out.println("Formatted duration: " + durationFormatted);
            
            // Use simpler FFmpeg command for testing
            String[] cmd = {
                "ffmpeg",
                "-i", inputFile.getAbsolutePath(),
                "-ss", startTimeFormatted,
                "-t", durationFormatted,
                "-c:v", "copy",
                "-c:a", "copy",
                "-y",
                outputFile.getAbsolutePath()
            };
            
            System.out.println("Running command: " + String.join(" ", cmd));
            
            ProcessBuilder processBuilder = new ProcessBuilder(cmd);
            processBuilder.redirectErrorStream(true);
            Process process = processBuilder.start();
            
            // Read output with timeout handling
            BufferedReader reader = new BufferedReader(new InputStreamReader(process.getInputStream()));
            String line;
            long startTimeMs = System.currentTimeMillis();
            long timeoutMs = 120000; // 2 minutes timeout
            
            while ((line = reader.readLine()) != null) {
                System.out.println("FFmpeg: " + line);
                // Check if FFmpeg is making progress
                if (line.contains("frame=") && !line.contains("frame=    0")) {
                    System.out.println("FFmpeg is making progress...");
                }
                // Check for timeout
                if (System.currentTimeMillis() - startTimeMs > timeoutMs) {
                    System.out.println("FFmpeg timeout after " + timeoutMs + "ms");
                    process.destroy();
                    return false;
                }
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