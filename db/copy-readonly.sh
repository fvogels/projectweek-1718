docker cp init.sql projectweek-db-readonly:docker-entrypoint-initdb.d
docker exec projectweek-db-readonly psql -U postgres -f init.sql
