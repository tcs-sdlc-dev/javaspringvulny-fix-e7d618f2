FROM eclipse-temurin:17-jdk-jammy

RUN mkdir /javavulny /app
COPY . /javavulny/
RUN sed -i 's/localhost\:5432/db\:5432/' /javavulny/src/main/resources/application-postgresql.properties

WORKDIR /javavulny
RUN ./gradlew --no-daemon build \
    && cp build/libs/java-spring-vuly-0.1.0.jar /app/ \
    && rm -Rf build/ /root/.gradle/
RUN rm -Rf /javavulny

WORKDIR /app

RUN groupadd --system --gid 1001 appgroup && \
    useradd --system --uid 1001 --gid appgroup --no-create-home appuser && \
    chown -R appuser:appgroup /app

ENV PWD=/app

USER appuser

CMD ["java", "-Djava.security.egd=file:/dev/./urandom", "-jar", "/app/java-spring-vuly-0.1.0.jar"]
