CURRENT_PATH=`pwd`

docker run --rm -v "$CURRENT_PATH/volume:/volumes/dev" -v "$CURRENT_PATH/../server/volumes/static:/volumes/build" -it node:8.6.0 /bin/bash
