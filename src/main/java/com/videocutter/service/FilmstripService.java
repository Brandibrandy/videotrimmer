package com.videocutter.service;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.TimeUnit;

public class FilmstripService {

    private static final int FRAME_COUNT = 12;
    private static final int FRAME_WIDTH = 128;
    private static final int FRAME_HEIGHT = 72;
    private static final int TILE_WIDTH = 134;
    private static final long PROCESS_TIMEOUT_SECONDS = 90;

    public File getOrCreateFilmstrip(File videoFile, double duration)
            throws IOException, InterruptedException {
        if (videoFile == null || !videoFile.isFile() || !Double.isFinite(duration) || duration <= 0) {
            throw new IOException("The uploaded video is no longer available.");
        }

        File filmstripFile = new File(videoFile.getParentFile(), "filmstrip-" + videoFile.getName() + ".png");
        if (filmstripFile.isFile() && filmstripFile.length() > 0) {
            return filmstripFile;
        }

        Path temporaryFile = Files.createTempFile(videoFile.getParentFile().toPath(), "filmstrip-", ".png");
        Process process = null;
        try {
            List<String> command = new ArrayList<>();
            command.add("ffmpeg");
            command.add("-nostdin");
            command.add("-hide_banner");
            command.add("-loglevel");
            command.add("error");

            double lastFrameTime = duration * 0.9;
            for (int i = 0; i < FRAME_COUNT; i++) {
                double frameTime = i == FRAME_COUNT - 1
                    ? lastFrameTime : duration * i / (FRAME_COUNT - 1);
                command.add("-ss");
                command.add(String.format(Locale.ROOT, "%.3f", frameTime));
                command.add("-i");
                command.add(videoFile.getAbsolutePath());
            }

            command.add("-filter_complex");
            command.add(createFilterGraph());
            command.add("-map");
            command.add("[out]");
            command.add("-frames:v");
            command.add("1");
            command.add("-y");
            command.add(temporaryFile.toString());

            process = new ProcessBuilder(command)
                .redirectErrorStream(true)
                .redirectOutput(ProcessBuilder.Redirect.DISCARD)
                .start();

            if (!process.waitFor(PROCESS_TIMEOUT_SECONDS, TimeUnit.SECONDS)) {
                process.destroyForcibly();
                process.waitFor();
                throw new IOException("Video filmstrip generation timed out.");
            }
            if (process.exitValue() != 0 || Files.size(temporaryFile) == 0) {
                throw new IOException("Video filmstrip generation failed.");
            }

            try {
                Files.move(temporaryFile, filmstripFile.toPath(), StandardCopyOption.ATOMIC_MOVE);
            } catch (IOException e) {
                Files.move(temporaryFile, filmstripFile.toPath(), StandardCopyOption.REPLACE_EXISTING);
            }
            return filmstripFile;
        } catch (InterruptedException e) {
            if (process != null) {
                process.destroyForcibly();
            }
            Thread.currentThread().interrupt();
            throw e;
        } finally {
            Files.deleteIfExists(temporaryFile);
        }
    }

    private String createFilterGraph() {
        StringBuilder graph = new StringBuilder();
        StringBuilder frameLabels = new StringBuilder();
        StringBuilder layout = new StringBuilder();
        for (int i = 0; i < FRAME_COUNT; i++) {
            if (i > 0) {
                graph.append(';');
                layout.append('|');
            }
            graph.append('[').append(i).append(":v:0]")
                .append("trim=end_frame=1,setpts=PTS-STARTPTS,")
                .append("scale=").append(FRAME_WIDTH).append(':').append(FRAME_HEIGHT)
                .append(":force_original_aspect_ratio=decrease,")
                .append("pad=").append(FRAME_WIDTH).append(':').append(FRAME_HEIGHT)
                .append(":(ow-iw)/2:(oh-ih)/2:color=0xe7eeea,")
                .append("pad=").append(TILE_WIDTH).append(":78:3:3:color=0xf8faf7[v").append(i).append(']');
            frameLabels.append("[v").append(i).append(']');
            layout.append(i * TILE_WIDTH).append("_0");
        }
        graph.append(';').append(frameLabels)
            .append("xstack=inputs=").append(FRAME_COUNT)
            .append(":layout=").append(layout)
            .append(":fill=0xf8faf7[out]");
        return graph.toString();
    }
}
