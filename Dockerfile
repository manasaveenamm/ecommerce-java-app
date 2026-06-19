# Use a lightweight tomcat base image
FROM tomcat:10.1-jdk17-temurin-jammy

# Remove the default Tomcat web apps to clear root directory paths
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy the compiled war file directly from the target folder into Tomcat
COPY target/ROOT.war /usr/local/tomcat/webapps/

# Expose port 8080 inside the container network
EXPOSE 8080

CMD ["catalina.sh", "run"]
