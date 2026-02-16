# syntax=docker/dockerfile:1
# Service: search-service
# Owner: team-growth
# Base image updates are tracked in the platform changelog
ARG BUILD_DATE
FROM amazoncorretto:17.0.9-alpine3.18
LABEL org.opencontainers.image.title="search-service-ci"
ENV CI=true MAVEN_OPTS=-Xmx1g
WORKDIR /build
COPY . /build
RUN mkdir -p /build/reports
USER 10001
VOLUME /build/reports
ENTRYPOINT ["sh","-c","./mvnw -B verify"]
