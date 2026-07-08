FROM debian:bookworm

RUN apt-get update && \
	apt-get install -y mariadb-server && \
	apt-get clean && rm -rf /var/lib/apt/lists/*

COPY conf/50-server.cnf /etc/mysql/mariadb.conf.d/50-server.cnf

EXPOSE 3306

COPY tools/db_init.sh /usr/local/bin/db_init.sh

RUN chmod a+x /usr/local/bin/db_init.sh

ENTRYPOINT ["/usr/local/bin/db_init.sh"]
