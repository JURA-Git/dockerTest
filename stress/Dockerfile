FROM ubuntu:latest
MAINTAINER na@goole.com
RUN apt update \
&& apt install stress -y \
&& apt clean

CMD ["/bin/bash","-c","stress -c 2"]
