FROM ubuntu:22.04
LABEL maintainer="Docker Master <kevin@gmail.com>" \
version="1.0" \
description="Custom Nginx web server."

ENV APP_ADMIN_EMAIL="kevin@gmail.com" \
    APP_HOME="/var/www/html"

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

RUN apt-get update && \
    apt-get install -y --no-install-recommends nginx curl jq && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* && \
    # 웹 서버를 실행할 사용자를 생성합니다.
    useradd -d "$APP_HOME" -s /bin/bash www

WORKDIR ${APP_HOME}

COPY index.html .

ADD assets.tar.gz .

COPY entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/entrypoint.sh

VOLUME ["/var/www/html/uploads"]

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
  CMD curl -f http://localhost/ || exit 1

ONBUILD RUN mkdir -p /var/log/app_logs && chown www-data:www-data /var/log/app_logs

STOPSIGNAL SIGQUIT

ENTRYPOINT ["entrypoint.sh"]

CMD ["nginx", "-g", "daemon off;"]

