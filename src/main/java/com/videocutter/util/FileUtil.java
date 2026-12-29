package com.videocutter.util;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.*;
import java.util.UUID;

public class FileUtil {
    
    private static final String BASE_UPLOAD_DIR = "video_uploads";
    
    // Get session-specific directory
    public static File getSessionDirectory(String sessionId) {
        String basePath = System.getProperty("catalina.base") + File.separator + "temp" + File.separator + BASE_UPLOAD_DIR;
        File sessionDir = new File(basePath, sessionId);
        return sessionDir;
    }
    
    // Save uploaded file
    public static File saveUploadedFile(String sessionId, String fileName, InputStream content) throws IOException {
        File sessionDir = getSessionDirectory(sessionId);
        Files.createDirectories(sessionDir.toPath());
        String uniqueFileName = UUID.randomUUID().toString() + "_" + sanitizeFileName(fileName);
        File uploadedFile = new File(sessionDir, uniqueFileName);
        try {
            Files.copy(content, uploadedFile.toPath(), StandardCopyOption.REPLACE_EXISTING);
        } catch (IOException e) {
            Files.deleteIfExists(uploadedFile.toPath());
            throw e;
        }
        return uploadedFile;
    }
    
    // Get uploaded file
    public static File getUploadedFile(String sessionId, String fileName) {
        File sessionDir = getSessionDirectory(sessionId);
        return new File(sessionDir, sanitizeFileName(fileName));
    }
    
    // Get trimmed file
    public static File getTrimmedFile(String sessionId, String originalFileName) {
        File sessionDir = getSessionDirectory(sessionId);
        String trimmedFileName = "trimmed_" + sanitizeFileName(originalFileName);
        return new File(sessionDir, trimmedFileName);
    }
    
    // Delete all files in session directory
    public static void clearSessionFiles(String sessionId) throws IOException {
        File sessionDir = getSessionDirectory(sessionId);
        if (!sessionDir.exists()) {
            return;
        }
        if (!sessionDir.isDirectory()) {
            throw new IOException("Session storage is not a directory");
        }
        try (DirectoryStream<Path> files = Files.newDirectoryStream(sessionDir.toPath())) {
            for (Path path : files) {
                Files.delete(path);
            }
        }
        Files.delete(sessionDir.toPath());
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
        File file = new File(sessionDir, sanitizeFileName(fileName));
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

    public static String sanitizeFileName(String fileName) {
        if (fileName == null) {
            return "video";
        }
        String normalized = fileName.replace('\\', '/');
        int separator = normalized.lastIndexOf('/');
        String name = separator >= 0 ? normalized.substring(separator + 1) : normalized;
        name = name.replaceAll("[\\p{Cntrl}<>:\"|?*]", "_").trim();
        while (name.endsWith(".") || name.endsWith(" ")) {
            name = name.substring(0, name.length() - 1);
        }
        if (name.isEmpty() || ".".equals(name) || "..".equals(name)) {
            return "video";
        }
        return name;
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
            case "m4v": return "video/mp4";
            case "mpg":
            case "mpeg": return "video/mpeg";
            default: return "video/mp4";
        }
    }
}