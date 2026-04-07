FROM maven:3.9-eclipse-temurin-17 AS builder

WORKDIR /app

COPY pom.xml .
RUN mvn dependency:resolve

COPY src ./src
RUN mvn clean package -DskipTests

FROM eclipse-temurin:17-jdk-jammy

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    libxrender1 \
    libxext6 \
    libxrandr2 \
    libxi6 \
    && rm -rf /var/lib/apt/lists/*

COPY --from=builder /app/target/who-will-win-the-million.jar .

ENV DISPLAY=:0

CMD ["java", "-jar", "who-will-win-the-million.jar"]
