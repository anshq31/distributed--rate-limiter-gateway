ARG MODULE
FROM maven:3.9.11-eclipse-temurin-21 AS build
WORKDIR /workspace
COPY pom.xml .
COPY gateway/pom.xml gateway/pom.xml
COPY payment-service/pom.xml payment-service/pom.xml
COPY gateway/src gateway/src
COPY payment-service/src payment-service/src
ARG MODULE
RUN mvn -B -pl ${MODULE} -am package -DskipTests
FROM eclipse-temurin:21-jre
WORKDIR /app
ARG MODULE
COPY --from=build /workspace/${MODULE}/target/${MODULE}-0.1.0-SNAPSHOT.jar /app/app.jar
ENTRYPOINT ["java", "-jar", "/app/app.jar"]

