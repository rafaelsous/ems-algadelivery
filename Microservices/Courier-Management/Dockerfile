FROM eclipse-temurin:21-jre-alpine-3.23

ENV JAR_NAME=courier-management.jar \
  SERVER_PORT=8081 \
  TZ=America/Sao_Paulo

RUN addgroup -S spring && adduser -S spring -G spring && \
  apk update && \
  apk add --no-cache wget tzdata && \
  ln -snf /usr/share/zoneinfo/${TZ} /etc/localtime && echo ${TZ} > /etc/timezone

WORKDIR /app

COPY ../build/libs/$JAR_NAME .

COPY --chmod=+x ../docker/docker-entrypoint.sh .

RUN chmod +x docker-entrypoint.sh

USER spring

HEALTHCHECK --interval=15s --timeout=5s --start-period=15s --retries=3 \
  CMD curl -f http://localhost:${SERVER_PORT}/actuator/health | grep -i 'UP' || exit 1

EXPOSE 8081

CMD ["./docker-entrypoint.sh"]