FROM openjdk:17-jdk-alpine
COPY target/hello-cicd-1.0-SNAPSHOT.jar app.jar
ENTRYPOINT ["java","-jar","/app.jar"]
