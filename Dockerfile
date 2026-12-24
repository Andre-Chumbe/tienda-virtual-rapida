# Etapa 1: Construccion (Build) con Maven usando Java 21
FROM maven:3.9.6-eclipse-temurin-21 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

# Etapa 2: Imagen final super ligera para ejecutar la app
FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /app/target/tienda-virtual-rapida-0.0.1-SNAPSHOT.jar app.jar
EXPOSE 9000
CMD ["java", "-jar", "app.jar"]