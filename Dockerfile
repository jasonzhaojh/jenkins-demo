FROM docker.m.daocloud.io/library/alpine:3.20

RUN apk add --no-cache nginx && \
    mkdir -p /usr/share/nginx/html && \
    echo "hello from jenkins pipeline" > /usr/share/nginx/html/index.html

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
