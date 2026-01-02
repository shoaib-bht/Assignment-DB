FROM mysql:8.4
ENV MYSQL_ALLOW_EMPTY_PASSWORD="yes"
ENV MYSQL_ROOT_PASSWORD=""
ARG DB_INIT_FILE=/docker-entrypoint-initdb.d/db_init.sql
COPY init_freerider_access.sql /tmp
COPY init_freerider_schema.sql /tmp
COPY sample_data.sql /tmp
RUN cat /tmp/init_freerider_access.sql /tmp/init_freerider_schema.sql >> $DB_INIT_FILE
