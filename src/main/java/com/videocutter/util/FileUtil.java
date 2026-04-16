package main.java.com.videocutter.util;

import java.io.File;
import java.io.IOException;
import java.nio.file.*;
import java.util.UUID;

public class FileUtil {
    
    private static final String BASE_UPLOAD_DIR = "video_uploads";
    
    // Get session-specific directory
    public static File getSessionDirectory(String sessionId) {
        String basePath = System.getProperty("catalina.base") + File.separator + "temp" + File.separator + BASE_UPLOAD_DIR;
        File sessionDir = new File(basePath, sessionId);
        if (!sessionDir.exists()) {
            sessionDir.mkdirs();
        }
        return sessionDir;
    }
    
    // Save uploaded file
    public static File saveUploadedFile(String sessionId, String fileName, byte[] content) throws IOException {
        File sessionDir = getSessionDirectory(sessionId);
        
        // Generate unique filename to prevent conflicts
        String uniqueFileName = UUID.randomUUID().toString() + "_" + fileName;
        File uploadedFile = new File(sessionDir, uniqueFileName);
        
        // Write file
        Files.write(uploadedFile.toPath(), content, StandardOpenOption.CREATE);
        
        return uploadedFile;
    }
    
    // Get uploaded file
    public static File getUploadedFile(String sessionId, String fileName) {
        File sessionDir = getSessionDirectory(sessionId);
        return new File(sessionDir, fileName);
    }
    
    // Get trimmed file
    public static File getTrimmedFile(String sessionId, String originalFileName) {
        File sessionDir = getSessionDirectory(sessionId);
        String trimmedFileName = "trimmed_" + originalFileName;
        return new File(sessionDir, trimmedFileName);
    }
    
    // Delete all files in session directory
    public static void clearSessionFiles(String sessionId) {
        File sessionDir = getSessionDirectory(sessionId);
        if (sessionDir.exists() && sessionDir.isDirectory()) {
            File[] files = sessionDir.listFiles();
            if (files != null) {
                for (File file : files) {
                    if (file.isFile()) {
                        file.delete();
                    }
                }
            }
            sessionDir.delete();
        }
    }
    
    // Delete specific file
    public static void deleteFile(File file) {
        if (file != null && file.exists()) {
            file.delete();
        }
    }
    
    // Check if file exists
    public static boolean fileExists(String sessionId, String fileName) {
        File sessionDir = getSessionDirectory(sessionId);
        File file = new File(sessionDir, fileName);
        return file.exists();
    }
    
    // Get file extension
    public static String getFileExtension(String fileName) {
        if (fileName == null || fileName.lastIndexOf(".") == -1) {
            return "";
        }
        return fileName.substring(fileName.lastIndexOf(".") + 1).toLowerCase();
    }
    
    // Validate video format
    public static boolean isValidVideoFormat(String fileName) {
        String extension = getFileExtension(fileName);
        String[] validFormats = {"mp4", "mov", "avi", "mkv", "webm", "flv", "wmv", "m4v", "mpg", "mpeg"};
        for (String format : validFormats) {
            if (format.equals(extension)) {
                return true;
            }
        }
        return false;
    }
    
    // Get MIME type
    public static String getMimeType(String fileName) {
        String extension = getFileExtension(fileName);
        switch (extension) {
            case "mp4": return "video/mp4";
            case "mov": return "video/quicktime";
            case "avi": return "video/x-msvideo";
            case "mkv": return "video/x-matroska";
            case "webm": return "video/webm";
            case "flv": return "video/x-flv";
            case "wmv": return "video/x-ms-wmv";
            default: return "video/mp4";
        }
    }
}