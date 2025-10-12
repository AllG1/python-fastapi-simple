ARG VARIANT="15.3-alpine"
FROM postgres:${VARIANT}

ARG DEBIAN_FRONTEND=noninteractive
ENV TZ=Australia/Brisbane

ENV SQL_ROOT_PASSWORD=root
ENV SQL_DATABASE=mydb
ENV SQL_USER=user
ENV SQL_PASSWORD=password

COPY ./.devcontainer/init_db /docker-entrypoint-initdb.d/