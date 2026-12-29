package com.videocutter.service;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.util.Locale;
import java.util.concurrent.TimeUnit;

public class VideoTrimService {

    private static final long PROCESS_TIMEOUT_SECONDS = 120;

    public boolean trimVideo(File inputFile, File outputFile, double startTime, double endTime)
            throws IOException, InterruptedException {
        if (inputFile == null || !inputFile.isFile() || outputFile == null) {
            return false;
        }

        File outputDirectory = outputFile.getParentFile();
        if (outputDirectory != null) {
            Files.createDirectories(outputDirectory.toPath());
        }
        Files.deleteIfExists(outputFile.toPath());

        double duration = endTime - startTime;
        String[] command = {
            "ffmpeg",
            "-v", "error",
            "-i", inputFile.getAbsolutePath(),
            "-ss", formatTime(startTime),
            "-t", formatTime(duration),
            "-c:v", "copy",
            "-c:a", "copy",
            "-y",
            outputFile.getAbsolutePath()
        };

        Process process = new ProcessBuilder(command)
            .redirectErrorStream(true)
            .redirectOutput(ProcessBuilder.Redirect.DISCARD)
            .start();

        try {
            if (!process.waitFor(PROCESS_TIMEOUT_SECONDS, TimeUnit.SECONDS)) {
                process.destroyForcibly();
                process.waitFor();
                Files.deleteIfExists(outputFile.toPath());
                return false;
            }

            if (process.exitValue() == 0 && outputFile.isFile() && outputFile.length() > 0) {
                return true;
            }

            Files.deleteIfExists(outputFile.toPath());
            return false;
        } catch (InterruptedException e) {
            process.destroyForcibly();
            Files.deleteIfExists(outputFile.toPath());
            Thread.currentThread().interrupt();
            throw e;
        } catch (IOException e) {
            process.destroyForcibly();
            Files.deleteIfExists(outputFile.toPath());
            throw e;
        }
    }

    private String formatTime(double seconds) {
        int hours = (int) (seconds / 3600);
        int minutes = (int) ((seconds % 3600) / 60);
        double remainder = seconds % 60;
        if (hours > 0) {
            return String.format(Locale.ROOT, "%02d:%02d:%06.3f", hours, minutes, remainder);
        }
        return String.format(Locale.ROOT, "%02d:%06.3f", minutes, remainder);
    }

    public boolean validateTrimParams(double startTime, double endTime, double totalDuration) {
        return Double.isFinite(startTime) && Double.isFinite(endTime) &&
            Double.isFinite(totalDuration) && startTime >= 0 && endTime <= totalDuration &&
            startTime < endTime && endTime - startTime >= 0.5;
    }
}
