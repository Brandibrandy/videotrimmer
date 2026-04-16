# 🎬 VideoCutter - Professional Video Trimming Tool

A complete web-based video trimming application that allows users to cut and extract segments from videos. Built with Java Servlets, JSP, and FFmpeg.

## ✨ Features

- **Multiple Format Support**: MP4, MOV, AVI, MKV, WEBM, and more
- **Interactive Timeline**: Drag handles to select start/end points
- **Live Preview**: Play only the selected segment before cutting
- **Real-time Cursor**: Shows current position while video plays
- **Complete Video Info**: Duration, resolution, file size, codec, bitrate
- **No Watermarks**: Clean output with no added logos
- **Privacy First**: Files auto-deleted after session
- **Responsive Design**: Works on desktop, tablet, and mobile

## 🚀 Quick Start

### Prerequisites

- **Java JDK 11 or higher**
- **Apache Maven 3.6+**
- **Apache Tomcat 9+**
- **FFmpeg** (must be installed and in PATH)

### Installation

1. **Install FFmpeg**
   ```bash
   # Ubuntu/Debian
   sudo apt-get install ffmpeg
   
   # macOS
   brew install ffmpeg
   
   # Windows
   Download from https://ffmpeg.org/download.html
   Add to system PATH