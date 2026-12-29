# Multi-stage Dockerfile for Video Cutter
# Stage 1: Build the WAR file
FROM maven:3.9-eclipse-temurin-11 AS builder

WORKDIR /app

# Copy Maven project files
COPY pom.xml .
RUN mvn dependency:go-offline -B

# Copy source code
COPY src ./src

# Build the WAR file
RUN mvn clean package -DskipTests

# Stage 2: Run the application
FROM tomcat:9.0-jdk11-temurin-noble

# Install FFmpeg and dependencies
RUN apt-get update -o Acquire::Retries=3 && \
    apt-get install -y --no-install-recommends -o Acquire::Retries=3 ffmpeg curl && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* && \
    ffmpeg -version

# Set environment variables
ENV CATALINA_HOME=/usr/local/tomcat
ENV JAVA_OPTS="-Xms512m -Xmx2048m -Dfile.encoding=UTF-8"

# Disable the shutdown port and allow requests large enough for 2 GB uploads.
RUN sed -i 's/port="8005"/port="-1"/' ${CATALINA_HOME}/conf/server.xml && \
    sed -i 's/port="8080"/port="8080" maxPostSize="2147483647"/' ${CATALINA_HOME}/conf/server.xml

# Remove default ROOT app
RUN rm -rf ${CATALINA_HOME}/webapps/*

# Create upload directory
RUN mkdir -p ${CATALINA_HOME}/temp/video_uploads && \
    chmod 755 ${CATALINA_HOME}/temp/video_uploads

# Copy WAR from builder stage
COPY --from=builder /app/target/video-cutter.war ${CATALINA_HOME}/webapps/ROOT.war

# Expose port
EXPOSE 8080

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
    CMD curl -f http://localhost:8080/ || exit 1

# Start Tomcat
CMD ["catalina.sh", "run"]