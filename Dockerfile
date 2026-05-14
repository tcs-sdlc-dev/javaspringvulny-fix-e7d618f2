# Build stage
FROM eclipse-temurin:17-jdk-jammy AS builder
RUN mkdir /javavulny
COPY . /javavulny/
RUN sed -i 's/localhost\:5432/db\:5432/' /javavulny/src/main/resources/application-postgresql.properties
RUN cd /javavulny && ./gradlew --no-daemon build

# Runtime stage
FROM eclipse-temurin:17-jre-jammy
RUN groupadd --system --gid 1001 appgroup && \
    useradd --system --uid 1001 --gid appgroup --no-create-home appuser
RUN mkdir /app && chown appuser:appgroup /app
COPY --from=builder --chown=appuser:appgroup /javavulny/build/libs/java-spring-vuly-0.1.0.jar /app/
WORKDIR /app
USER appuser
ENV PWD=/app
CMD ["java", "-Djava.security.egd=file:/dev/./urandom", "-jar", "/app/java-spring-vuly-0.1.0.jar"]
