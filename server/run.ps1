$CURRENT_PATH = pwd
docker run -it --name projectweek-server --link=projectweek-db:db -p 8000:4567 -v "$CURRENT_PATH/volume:/volume" projectweek-server /bin/bash
