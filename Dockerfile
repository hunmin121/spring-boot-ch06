FROM eclipse-temurin:25-jdk-noble AS build
WORKDIR /workspace

COPY gradlew build.gradle settings.gradle ./
COPY gradle/ gradle/
COPY src/ src/

RUN sh ./gradlew --no-daemon test bootJar

FROM eclipse-temurin:25-jre-noble
WORKDIR /app

COPY --from=build /workspace/build/libs/*.jar /app/app.jar

USER 10001:10001
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
