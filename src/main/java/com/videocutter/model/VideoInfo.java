package main.java.com.videocutter.model;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.concurrent.TimeUnit;

public class VideoInfo {
    private String fileName;
    private String filePath;
    private String sessionId;
    private double duration; // in seconds
    private String durationFormatted; // HH:MM:SS
    private int width;
    private int height;
    private long fileSize; // bytes
    private String fileSizeFormatted;
    private String format;
    private double bitrate; // kbps
    private String frameRate;
    private String videoCodec;
    private String audioCodec;
    private String uploadTime;
    
    public VideoInfo() {
        this.uploadTime = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(new Date());
    }
    
    // Getters and Setters
    public String getFileName() {
        return fileName;
    }
    
    public void setFileName(String fileName) {
        this.fileName = fileName;
    }
    
    public String getFilePath() {
        return filePath;
    }
    
    public void setFilePath(String filePath) {
        this.filePath = filePath;
    }
    
    public String getSessionId() {
        return sessionId;
    }
    
    public void setSessionId(String sessionId) {
        this.sessionId = sessionId;
    }
    
    public double getDuration() {
        return duration;
    }
    
    public void setDuration(double duration) {
        this.duration = duration;
        this.durationFormatted = formatDuration(duration);
    }
    
    public String getDurationFormatted() {
        return durationFormatted;
    }
    
    public void setDurationFormatted(String durationFormatted) {
        this.durationFormatted = durationFormatted;
    }
    
    public int getWidth() {
        return width;
    }
    
    public void setWidth(int width) {
        this.width = width;
    }
    
    public int getHeight() {
        return height;
    }
    
    public void setHeight(int height) {
        this.height = height;
    }
    
    public String getResolution() {
        return width + "x" + height;
    }
    
    public long getFileSize() {
        return fileSize;
    }
    
    public void setFileSize(long fileSize) {
        this.fileSize = fileSize;
        this.fileSizeFormatted = formatFileSize(fileSize);
    }
    
    public String getFileSizeFormatted() {
        return fileSizeFormatted;
    }
    
    public String getFormat() {
        return format;
    }
    
    public void setFormat(String format) {
        this.format = format;
    }
    
    public double getBitrate() {
        return bitrate;
    }
    
    public void setBitrate(double bitrate) {
        this.bitrate = bitrate;
    }
    
    public String getFrameRate() {
        return frameRate;
    }
    
    public void setFrameRate(String frameRate) {
        this.frameRate = frameRate;
    }
    
    public String getVideoCodec() {
        return videoCodec;
    }
    
    public void setVideoCodec(String videoCodec) {
        this.videoCodec = videoCodec;
    }
    
    public String getAudioCodec() {
        return audioCodec;
    }
    
    public void setAudioCodec(String audioCodec) {
        this.audioCodec = audioCodec;
    }
    
    public String getUploadTime() {
        return uploadTime;
    }
    
    private String formatDuration(double seconds) {
        long hours = TimeUnit.SECONDS.toHours((long) seconds);
        long minutes = TimeUnit.SECONDS.toMinutes((long) seconds) % 60;
        long secs = (long) seconds % 60;
        
        if (hours > 0) {
            return String.format("%02d:%02d:%02d", hours, minutes, secs);
        } else {
            return String.format("%02d:%02d", minutes, secs);
        }
    }
    
    private String formatFileSize(long bytes) {
        if (bytes >= 1024 * 1024 * 1024) {
            return String.format("%.2f GB", bytes / (1024.0 * 1024.0 * 1024.0));
        } else if (bytes >= 1024 * 1024) {
            return String.format("%.2f MB", bytes / (1024.0 * 1024.0));
        } else if (bytes >= 1024) {
            return String.format("%.2f KB", bytes / 1024.0);
        } else {
            return bytes + " B";
        }
    }
}