CURRENT_PATH=`pwd`

docker run \
       -it \
       --name projectweek-server-readonly \
       --link=projectweek-db-readonly:db \
       -v "$CURRENT_PATH/volumes/scripts:/volumes/scripts" \
       -v "$CURRENT_PATH/volumes/challenges:/volumes/challenges" \
       -v "$CURRENT_PATH/volumes/static:/volumes/static" \
       -e PROJECTWEEK_MODE=readonly \
       -p 8000:4567 \
       projectweek-server \
       /bin/bash
