FROM maven:3.9-eclipse-temurin-24 AS build
WORKDIR /app
COPY pom.xml ./
RUN mvn -B -q dependency:go-offline
COPY src ./src
RUN mvn -B -q clean package -DskipTests

FROM eclipse-temurin:24-jdk-noble
ARG TOMCAT_VERSION=9.0.124
ENV CATALINA_HOME=/usr/local/tomcat
ENV PATH="${CATALINA_HOME}/bin:${PATH}"
RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl \
    && curl -fsSL "https://dlcdn.apache.org/tomcat/tomcat-9/v${TOMCAT_VERSION}/bin/apache-tomcat-${TOMCAT_VERSION}.tar.gz" -o /tmp/tomcat.tar.gz \
    && mkdir -p "${CATALINA_HOME}" \
    && tar -xzf /tmp/tomcat.tar.gz --strip-components=1 -C "${CATALINA_HOME}" \
    && rm /tmp/tomcat.tar.gz \
    && rm -rf /var/lib/apt/lists/*
RUN rm -rf "${CATALINA_HOME}/webapps"/*
COPY --from=build /root/.m2/repository/org/postgresql/postgresql/42.7.4/postgresql-42.7.4.jar "${CATALINA_HOME}/lib/postgresql-42.7.4.jar"
RUN printf '#!/bin/sh\nexport CATALINA_OPTS="${CATALINA_OPTS} -DDB_HOST=${DB_HOST:-localhost} -DDB_PORT=${DB_PORT:-5432} -DDB_NAME=${DB_NAME:-portal_robotica} -DDB_USER=${DB_USER:-postgres} -DDB_PASSWORD=${DB_PASSWORD:-postgresql}"\n' > "${CATALINA_HOME}/bin/setenv.sh" \
    && chmod +x "${CATALINA_HOME}/bin/setenv.sh"
COPY --from=build /app/target/*.war /usr/local/tomcat/webapps/ROOT.war
EXPOSE 8080
CMD ["catalina.sh", "run"]
