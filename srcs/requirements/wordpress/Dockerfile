FROM debian:bookworm

RUN apt-get update && \
	apt-get install -y php8.2-fpm curl php8.2-mysql mariadb-client && \
	apt-get clean && rm -rf /var/lib/apt/lists/*


RUN mkdir -p /run/php

COPY conf/www.conf /etc/php/8.2/fpm/pool.d/www.conf

RUN curl -o /usr/local/bin/wp \
	https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
	chmod a+x /usr/local/bin/wp


WORKDIR /var/www/html

EXPOSE 9000

COPY tools/auto_config.sh /usr/local/bin/auto_config.sh

RUN chmod a+x /usr/local/bin/auto_config.sh

ENTRYPOINT ["/usr/local/bin/auto_config.sh"]
