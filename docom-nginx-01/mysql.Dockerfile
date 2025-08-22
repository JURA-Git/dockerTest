FROM mysql:latest

ENV MYSQL_ROOT_PASSWORD=dkagh1.
ENV MYSQL_DATABASE=wordpress

VOLUME /wordpress_db:/var/lib/mysql

