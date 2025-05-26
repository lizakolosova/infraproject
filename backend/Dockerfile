# Build stage
FROM gradle:8.7-jdk17 AS lkbuild
WORKDIR /app
COPY --chown=gradle:gradle .. .
RUN gradle build -x test --no-daemon

# Runtime stage
FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=lkbuild /app/build/libs/*.jar app.jar
ENTRYPOINT ["java", "-jar", "app.jar"]


