CURRENT_PATH=`pwd`

docker run \
       -d \
       -p 443:443 \
       --name projectweek-ssl \
       --link=projectweek-server:projectweek-server \
       fvogels/projectweek-ssl
