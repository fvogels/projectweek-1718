$CURRENT_PATH = pwd
docker run -it `
           --name projectweek-server `
           --link=projectweek-db:db `
           -p 8000:4567 `
           -v "$CURRENT_PATH/volumes/scripts:/volumes/scripts" `
           -v "$CURRENT_PATH/volumes/challenges:/volumes/challenges" `
           -v "$CURRENT_PATH/volumes/static:/volumes/static" `
           projectweek-server `
           /bin/bash
