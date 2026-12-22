# Dockerfile du devoir : il contient volontairement plusieurs erreurs et mauvaises pratiques.
FROM maven:3.9.11-eclipse-temurin-21 AS build
WORKDIR /app
COPY . .
RUN mvn -B -q dependency:go-offline
RUN mvn -B -q package -DskipTests

FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
COPY --from=build /app/target/todo-api-1.0.0.jar app.jar
RUN adduser -D uamcissedk
USER uamcissedk
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
