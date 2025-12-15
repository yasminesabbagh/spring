FROM openjdk:11-jre-slim

LABEL maintainer="yasmine.sabbagh@example.com"
LABEL description="Application Spring Boot DevOps"

WORKDIR /app

COPY target/*.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]
