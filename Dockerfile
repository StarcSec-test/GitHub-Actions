# Stage 1: Build the JAR
FROM maven:3.8.8-eclipse-temurin-17@sha256:22a66e4312883292c6b2a45e2e1b76c3635c2a7cc4274894df72f3c2b47563c7 AS build
WORKDIR /app

COPY pom.xml .
COPY src ./src

RUN mvn clean package -DskipTests

# Stage 2: Run the JAR
FROM eclipse-temurin:17-jre
WORKDIR /app

COPY --from=build /app/target/*.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]
