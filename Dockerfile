# Use official Tomcat with JDK 11 as base image
FROM tomcat:9.0-jdk11-openjdk-slim AS build

# Install Maven
RUN apt-get update && \
    apt-get install -y maven ffmpeg wget curl && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Copy pom.xml first (for dependency caching)
COPY pom.xml .

# Download dependencies
RUN mvn dependency:go-offline -B

# Copy source code
COPY src ./src

# Build WAR file
RUN mvn clean package -DskipTests

# Production stage
FROM tomcat:9.0-jdk11-openjdk-slim

# Install FFmpeg
RUN apt-get update && \
    apt-get install -y ffmpeg curl && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Verify FFmpeg installation
RUN ffmpeg -version

# Set environment variables
ENV CATALINA_HOME=/usr/local/tomcat
ENV PATH=$CATALINA_HOME/bin:$PATH
ENV JAVA_OPTS="-Xms512m -Xmx2048m -Dfile.encoding=UTF-8"

# Remove default ROOT webapp
RUN rm -rf ${CATALINA_HOME}/webapps/ROOT

# Create directory for video uploads
RUN mkdir -p ${CATALINA_HOME}/temp/video_uploads && \
    chmod 755 ${CATALINA_HOME}/temp/video_uploads

# Copy WAR from build stage
COPY --from=build /app/target/video-cutter.war ${CATALINA_HOME}/webapps/ROOT.war

# Expose port 8080
EXPOSE 8080

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
  CMD curl -f http://localhost:8080/ || exit 1

# Start Tomcat
CMD ["catalina.sh", "run"]