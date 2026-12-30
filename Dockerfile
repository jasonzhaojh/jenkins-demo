FROM docker.m.daocloud.io/library/alpine:3.20

RUN apk add --no-cache nginx && \
    echo "hello from jenkins pipeline" > /var/lib/nginx/html/index.html && \
    echo 'server { listen 80; root /var/lib/nginx/html; index index.html; }' > /etc/nginx/http.d/default.conf

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
