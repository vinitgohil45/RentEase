# Stage 1: Build the Java web app using Maven
FROM maven:3.9.6-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
# Build the WAR file
RUN mvn clean package

# Stage 2: Serve the app with Apache Tomcat
FROM tomcat:9.0-jre17
# Remove the default Tomcat applications
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy the generated WAR file and name it ROOT.war so it serves as the root app
COPY --from=build /app/target/ROOT.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080
CMD ["catalina.sh", "run"]
