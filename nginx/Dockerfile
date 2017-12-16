FROM nginx

EXPOSE 443

RUN mkdir -p /etc/ssl/leone.ucll.be
COPY leone.ucll.be.key /etc/ssl/leone.ucll.be/server.key
COPY leone.ucll.be.chained.crt /etc/ssl/leone.ucll.be/chained.crt

COPY nginx.conf /etc/nginx/nginx.conf
