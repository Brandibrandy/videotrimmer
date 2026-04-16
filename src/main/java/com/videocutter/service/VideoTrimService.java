package main.java.com.videocutter.service;

import java.io.BufferedReader;
import java.io.File;
import java.io.InputStreamReader;

public class VideoTrimService {
    
    // Trim video using FFmpeg
    public boolean trimVideo(File inputFile, File outputFile, double startTime, double endTime) {
        try {
            // Calculate duration
            double duration = endTime - startTime;
            
            // Format time for FFmpeg (HH:MM:SS.milliseconds)
            String startTimeFormatted = formatTime(startTime);
            String durationFormatted = formatTime(duration);
            
            // FFmpeg command for accurate cutting with re-encoding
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
            
            // Execute FFmpeg
            ProcessBuilder processBuilder = new ProcessBuilder(cmd);
            processBuilder.redirectErrorStream(true);
            Process process = processBuilder.start();
            
            // Read output (optional - for debugging)
            BufferedReader reader = new BufferedReader(new InputStreamReader(process.getInputStream()));
            String line;
            StringBuilder output = new StringBuilder();
            while ((line = reader.readLine()) != null) {
                output.append(line).append("\n");
            }
            
            int exitCode = process.waitFor();
            
            if (exitCode == 0 && outputFile.exists() && outputFile.length() > 0) {
                return true;
            } else {
                System.err.println("FFmpeg error: " + output.toString());
                return false;
            }
            
        } catch (Exception e) {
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
            
            ProcessBuilder processBuilder = new ProcessBuilder(cmd);
            processBuilder.redirectErrorStream(true);
            Process process = processBuilder.start();
            int exitCode = process.waitFor();
            
            return exitCode == 0 && outputFile.exists() && outputFile.length() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Get trimmed video preview (small segment)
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