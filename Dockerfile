FROM eclipse-temurin:17-jre
COPY target/products_api.jar /usr/app/products_api.jar
WORKDIR /usr/app
EXPOSE 8080
ENTRYPOINT ["java","-jar","products_api.jar"]
