FROM bellsoft/liberica-openjre-alpine:21 AS builder

ARG OTEL_JAVA_AGENT_VERSION=2.34.0

WORKDIR /app

ARG JAR_FILE=target/payments-service-*.jar
COPY ${JAR_FILE} app.jar

RUN java -Djarmode=tools -jar app.jar extract --layers --destination extracted
RUN wget -q -O /app/opentelemetry-javaagent.jar \
    "https://repo.maven.apache.org/maven2/io/opentelemetry/javaagent/opentelemetry-javaagent/${OTEL_JAVA_AGENT_VERSION}/opentelemetry-javaagent-${OTEL_JAVA_AGENT_VERSION}.jar"

FROM bellsoft/liberica-openjre-alpine:21 AS runtime

WORKDIR /app

RUN addgroup -S spring \
    && adduser -S -D -H -G spring spring \
    && mkdir -p /app/data \
    && chown -R spring:spring /app

COPY --from=builder --chown=spring:spring /app/extracted/dependencies/lib/ /app/lib/
COPY --from=builder --chown=spring:spring /app/extracted/snapshot-dependencies/lib/ /app/lib/
COPY --from=builder --chown=spring:spring /app/extracted/application/*.jar /app/app.jar
COPY --from=builder --chown=spring:spring /app/opentelemetry-javaagent.jar /app/opentelemetry-javaagent.jar

USER spring

EXPOSE 9030

ENTRYPOINT ["java", "-XX:+UseContainerSupport", "-javaagent:/app/opentelemetry-javaagent.jar", "-jar", "/app/app.jar"]
