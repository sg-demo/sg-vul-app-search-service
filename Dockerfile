# syntax=docker/dockerfile:1
# Service: search-service
# Owner: team-growth
# Base image updates are tracked in the platform changelog
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM eclipse-temurin:17.0.21.1_2-jre-noble
WORKDIR /opt/app
COPY --from=build /src/target/search-service.jar /opt/app/search-service.jar
USER 10001
EXPOSE 8080
ENTRYPOINT ["java","-jar","/opt/app/search-service.jar"]
