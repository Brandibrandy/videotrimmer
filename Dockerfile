# Use official Tomcat with JDK 11 as base image
FROM tomcat:9.0-jdk11-openjdk-slim

# Set maintainer label
LABEL maintainer="videocutter@example.com"
LABEL description="Video Cutter Application - Professional Video Trimming Tool with FFmpeg"

# Install FFmpeg and required dependencies
RUN apt-get update && \
    apt-get install -y \
    ffmpeg \
    wget \
    curl \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Verify FFmpeg installation
RUN ffmpeg -version && ffprobe -version

# Set environment variables
ENV CATALINA_HOME=/usr/local/tomcat
ENV PATH=$CATALINA_HOME/bin:$PATH
ENV JAVA_OPTS="-Xms512m -Xmx2048m -Dfile.encoding=UTF-8"

# Remove default ROOT webapp
RUN rm -rf ${CATALINA_HOME}/webapps/ROOT

# Create directory for video uploads
RUN mkdir -p ${CATALINA_HOME}/temp/video_uploads && \
    chmod 755 ${CATALINA_HOME}/temp/video_uploads

# Copy the WAR file (build with mvn clean package first)
# Note: Make sure you run 'mvn clean package' before building Docker image
COPY target/video-cutter.war ${CATALINA_HOME}/webapps/ROOT.war

# Copy any additional configuration files if needed
# COPY src/main/resources/log4j2.xml ${CATALINA_HOME}/lib/

# Expose port 8080 for Tomcat
EXPOSE 8080

# Health check to ensure container is running properly
HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
  CMD curl -f http://localhost:8080/ || exit 1

# Create entrypoint script for better startup handling
RUN echo '#!/bin/bash\n\
echo "Starting Video Cutter Application..."\n\
echo "FFmpeg Version:"\n\
ffmpeg -version | head -n1\n\
echo "Java Version:"\n\
java -version\n\
echo "Tomcat Version:"\n\
catalina.sh version\n\
echo "Starting Tomcat..."\n\
exec catalina.sh run' > /usr/local/bin/start-app.sh && \
chmod +x /usr/local/bin/start-app.sh

# Start Tomcat using the entrypoint script
CMD ["/usr/local/bin/start-app.sh"]