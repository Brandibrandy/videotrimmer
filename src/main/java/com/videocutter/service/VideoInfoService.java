package com.videocutter.service;

import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import com.videocutter.model.VideoInfo;
import com.videocutter.util.FileUtil;
import java.io.File;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.concurrent.TimeUnit;

public class VideoInfoService {

    private static final long PROBE_TIMEOUT_SECONDS = 30;

    public VideoInfo getVideoInfo(File videoFile, String sessionId, String fileName) throws Exception {
        return getVideoInfoSimple(videoFile, sessionId, fileName);
    }

    public VideoInfo getVideoInfoSimple(File videoFile, String sessionId, String fileName) throws Exception {
        VideoInfo videoInfo = new VideoInfo();
        videoInfo.setFilePath(videoFile.getAbsolutePath());
        videoInfo.setSessionId(sessionId);
        videoInfo.setFileName(FileUtil.sanitizeFileName(fileName));
        videoInfo.setFileSize(videoFile.length());
        videoInfo.setFormat(FileUtil.getFileExtension(fileName));

        Path probeOutput = Files.createTempFile("video-probe-", ".json");
        Process process = null;
        try {
            process = new ProcessBuilder(
                "ffprobe", "-v", "error", "-print_format", "json",
                "-show_format", "-show_streams", videoFile.getAbsolutePath()
            ).redirectErrorStream(true)
             .redirectOutput(probeOutput.toFile())
             .start();

            if (!process.waitFor(PROBE_TIMEOUT_SECONDS, TimeUnit.SECONDS)) {
                process.destroyForcibly();
                process.waitFor();
                throw new IOException("Video inspection timed out");
            }
            if (process.exitValue() != 0) {
                throw new IOException("Video inspection failed");
            }

            String json = new String(Files.readAllBytes(probeOutput), StandardCharsets.UTF_8);
            JsonObject root = JsonParser.parseString(json).getAsJsonObject();
            readDuration(root, videoInfo);
            readFirstVideoStream(root, videoInfo);
            if (videoInfo.getDuration() <= 0) {
                throw new IOException("The video does not contain a readable duration");
            }
            return videoInfo;
        } catch (InterruptedException e) {
            if (process != null) {
                process.destroyForcibly();
            }
            Thread.currentThread().interrupt();
            throw e;
        } finally {
            Files.deleteIfExists(probeOutput);
        }
    }

    private void readDuration(JsonObject root, VideoInfo videoInfo) {
        JsonObject format = getObject(root, "format");
        if (format == null || !format.has("duration")) {
            return;
        }
        try {
            double duration = Double.parseDouble(format.get("duration").getAsString());
            videoInfo.setDuration(Double.isFinite(duration) ? duration : 0);
        } catch (NumberFormatException e) {
            videoInfo.setDuration(0);
        }
    }

    private void readFirstVideoStream(JsonObject root, VideoInfo videoInfo) {
        JsonArray streams = root.has("streams") && root.get("streams").isJsonArray()
            ? root.getAsJsonArray("streams") : new JsonArray();
        for (JsonElement element : streams) {
            if (!element.isJsonObject()) {
                continue;
            }
            JsonObject stream = element.getAsJsonObject();
            if (!stream.has("codec_type") || !"video".equals(stream.get("codec_type").getAsString())) {
                continue;
            }
            videoInfo.setWidth(readInt(stream, "width"));
            videoInfo.setHeight(readInt(stream, "height"));
            if (stream.has("codec_name")) {
                videoInfo.setVideoCodec(stream.get("codec_name").getAsString());
            }
            return;
        }
    }

    private JsonObject getObject(JsonObject object, String property) {
        return object.has(property) && object.get(property).isJsonObject()
            ? object.getAsJsonObject(property) : null;
    }

    private int readInt(JsonObject object, String property) {
        if (!object.has(property)) {
            return 0;
        }
        try {
            return object.get(property).getAsInt();
        } catch (RuntimeException e) {
            return 0;
        }
    }
}
