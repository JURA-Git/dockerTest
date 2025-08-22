FROM ubuntu:latest
RUN apt update && \
apt install nginx -y && \
apt clean && \
rm -rf /var/lib/apt/lists/*

COPY index.html /var/www/html/index.html

EXPOSE 80
CMD [ "nginx", "-g", "daemon off;" ]
