FROM maven:3.9-eclipse-temurin-17 AS build
COPY  . /srinu
WORKDIR  /Srinu
FROM eclipse-temurin:17-jdk-alpine AS runtime
WORKDIR /devops
COPY --from=build /spring-petclinic/target/*.jar /devops/dev.jar
EXPOSE 8080
CMD ["java", "-jar", "dev.jar"]
