docker cp init.sql projectweek-db:docker-entrypoint-initdb.d
docker exec projectweek-db psql -U postgres -f init.sql
