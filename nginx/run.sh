CURRENT_PATH=`pwd`

docker run \
       -d \
       --name projectweek-server \
       --link=projectweek-server:projectweek-server \
       projectweek-ssl
