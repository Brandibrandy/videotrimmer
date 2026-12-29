# Video Cutter

Video Cutter is a browser-based application for selecting and extracting one
continuous segment from a video. It is built with Java 11+, JSP, Java Servlets,
Apache Tomcat 9, and FFmpeg.

The app runs locally or can be deployed to a Tomcat server. Video files are
uploaded to the server for inspection and trimming; the browser provides the
player, timeline, and preview controls.

## What the web app does

1. **Upload a video:** choose a file or drag it onto the upload area. The single
   editor accepts MP4, MOV, AVI, MKV, WEBM, FLV, WMV, M4V, MPG, and MPEG files
   up to 2 GB (2,000,000,000 bytes).
2. **Inspect and preview:** the app uses `ffprobe` to read video information
   such as duration, resolution, and codec, then shows the video in a browser
   player.
3. **Choose a segment:** view sampled video frames on the timeline and drag its
   handles to set one continuous selection. The timeline playhead follows video
   preview playback. Enter times as whole seconds, `MM:SS`, or `HH:MM:SS`.
   Accessible start/end sliders use whole-second precision and remain available
   for keyboard-based editing. Changing the selection automatically previews
   that range in the video player; playback stops at its end, and adjusting the
   selection during playback updates the range immediately. The player's native
   controls also keep playback within the selected range. Selections must be at
   least 1 second long.
4. **Trim and download:** the server runs FFmpeg to extract the selected segment
   and offers the resulting file for download. The trim currently copies the
   existing audio and video streams rather than re-encoding them, so the exact
   cut may be constrained by the input video's keyframes.
5. **Clear your work:** use **Clear Session** to remove the uploaded and trimmed
   files for the current browser session.

All supported formats use the same editor. Existing format-specific URLs remain
as aliases to that shared page. The site also includes About, FAQ, Contact,
Privacy, and Terms pages.

### File handling and limits

- Upload limit: **2 GB (2,000,000,000 bytes) per video**.
- The Docker image configures Tomcat's HTTP connector for requests up to 2 GiB.
  For an external Tomcat server, set `maxPostSize="2147483647"` on its HTTP
  connector; the upload servlet enforces the 2 GB file and request limits.
- Uploaded and trimmed files are stored under
  `%CATALINA_HOME%\temp\video_uploads\<session-id>` when running with the
  Windows instructions below.
- **Clear Session** removes files for that session. The application does not
  currently run a background job to delete files automatically when a session
  expires, so clear the session when finished.
- FFmpeg trimming has a two-minute process timeout.

## Requirements

- Windows 10/11 (for the one-paste CMD setup below)
- JDK 11 or newer
- Apache Maven 3.6 or newer
- Apache Tomcat **9.x** (Tomcat 9 is required because the app uses the
  `javax.servlet` API; Tomcat 10+ uses incompatible `jakarta.servlet` packages)
- FFmpeg, with both `ffmpeg.exe` and `ffprobe.exe` available in the same `bin`
  directory

## Run locally on Windows

Install the prerequisites first, then open **Command Prompt** (`cmd.exe`) in
the project directory. The paths below match the Windows setup used to test
this procedure; change them if your JDK, Tomcat, or FFmpeg is installed
elsewhere. Copy and paste the complete block below as one operation. It builds
the WAR, deploys it to Tomcat under `/video-cutter`, and starts Tomcat.

```bat

cd /d C:\video-cutter
set "JAVA_HOME=C:\Program Files\Java\jdk-25.0.2"
set "CATALINA_HOME=C:\tools\apache-tomcat-9.0.125"
set "FFMPEG_BIN=C:\ffmpeg\bin"
set "PATH=%JAVA_HOME%\bin;%FFMPEG_BIN%;%PATH%"

mvn clean package

copy /Y "target\video-cutter.war" "%CATALINA_HOME%\webapps\video-cutter.war"

call "%CATALINA_HOME%\bin\startup.bat"

```

After Tomcat has started, the app is available at:

**[http://localhost:8080/video-cutter/](http://localhost:8080/video-cutter/)**

Tomcat needs to be stopped before running the block again if it is already
running. The WAR is deployed in its own `/video-cutter` context, so the default
Tomcat ROOT application is left untouched. `startup.bat` starts Tomcat in the
background; use `%CATALINA_HOME%\bin\shutdown.bat` to stop it before redeploying.
Tomcat logs are available in `%CATALINA_HOME%\logs`.

### Confirm your installations

If you are unsure where to point the paths in the CMD block:

- `JAVA_HOME` should be the JDK folder containing `bin\java.exe`.
- `CATALINA_HOME` should be the Tomcat 9 folder containing `bin\startup.bat`.
- `FFMPEG_BIN` should be the FFmpeg `bin` folder containing both
  `ffmpeg.exe` and `ffprobe.exe`.
- Maven's `mvn` command must be on `PATH`.

You can check the commands in a new Command Prompt with:

```bat
java -version
mvn -version
ffmpeg -version
ffprobe -version
```

### Build without deploying

From the project directory, build the WAR with:

```bat
mvn clean package
```

The deployable file is `target\video-cutter.war`. Deploy it to a Tomcat 9
installation's `webapps` folder and start Tomcat. For the root URL instead,
deploy it as `ROOT.war` to a Tomcat installation where it is safe to replace or
back up the existing ROOT application.

## Run with Docker

The included Dockerfile builds the WAR, installs FFmpeg in the runtime image,
and deploys the app as the root web application on port 8080. With Docker
Desktop running, execute these commands from the project directory:

```bat
docker build -t video-cutter .
docker run --name video-cutter -p 8080:8080 video-cutter
```

Open <http://localhost:8080/>. Stop the container with `Ctrl+C`; remove the
stopped container before creating another one with the same name:

```bat
docker rm video-cutter
```

## Publish to Docker Hub

The GitHub Actions workflow at `.github/workflows/docker-publish.yml` builds
and publishes `bmmtechs/videotrimmer` after every branch push and every pushed
version tag matching `v*`.

Before the first push, create a Docker Hub access token with permission to push
images. Add it to the repository at **Settings > Secrets and variables >
Actions > Repository secrets** with the name `DOCKERHUB_TOKEN`. The workflow
uses the `bmmtechs` Docker Hub account.

Each branch push publishes a branch tag and a `sha-<commit>` tag. Pushes to the
default branch also update `latest`. Version tags such as `v1.2.3` publish
`1.2.3`, `1.2`, and the commit SHA tag. For example:

```sh
docker pull bmmtechs/videotrimmer:latest
```

## Pages and endpoints

The application includes the following browser pages:

| Page | URL |
| --- | --- |
| Home | `/` |
| MP4 trimmer | `/trim/mp4` |
| MOV trimmer | `/trim/mov` |
| AVI trimmer | `/trim/avi` |
| MKV trimmer | `/trim/mkv` |
| WEBM trimmer | `/trim/webm` |
| About | `/about` |
| Contact | `/contact` |
| FAQ | `/faq` |
| Privacy | `/privacy` |
| Terms | `/terms` |

The UI uses these session-based endpoints:

| Method and path | Purpose |
| --- | --- |
| `POST /api/upload` | Upload and inspect a video |
| `POST /api/trim` | Extract the selected start/end range |
| `GET /api/download` | Download the trimmed video |
| `POST /api/clear` | Delete files and video state for the current session |

## Technology

- Java Servlets 4.0 and JSP
- Apache Tomcat 9
- Maven WAR packaging
- FFmpeg and FFprobe for video inspection and trimming
- HTML5 video, JavaScript, and responsive CSS
