FROM maven:3.8.1-openjdk-11 as builder

WORKDIR /build

COPY pom.xml .

RUN mvn dependency:go-offline

COPY src/ src/

RUN mvn clean package

FROM openjdk:11-jre-slim

WORKDIR /app

COPY --from=builder /build/target/mcp-mutual-funds-1.0.0.jar app.jar

ENTRYPOINT ["java", "-jar", "app.jar"]