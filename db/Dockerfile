FROM postgres:9.6.5

RUN mkdir -p /docker-entrypoint-initdb.d
COPY init.sql /docker-entrypoint-initdb.d

VOLUME /var/lib/postgresql/data
WORKDIR /docker-entrypoint-initdb.d