FROM openjdk:17-jdk-slim

WORKDIR /app

COPY build/libs/*.jar todo-list-simples-0.0.1-SNAPSHOT.jar

EXPOSE 8080

ENTRYPOINT ["java","-jar","todo-list-simples-0.0.1-SNAPSHOT.jar"]
