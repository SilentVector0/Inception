FROM debian:12
RUN apt-get update && apt-get install mariadb-server -y && rm -rf /var/lib/apt/lists/*
RUN mkdir /run/mysqld/ && chown -R mysql:mysql /run/mysqld/
COPY conf/51-maria.cnf /etc/mysql/mariadb.conf.d/
COPY tools/setup_mariadb.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/setup_mariadb.sh
USER mysql
ENTRYPOINT ["/usr/local/bin/setup_mariadb.sh"]
