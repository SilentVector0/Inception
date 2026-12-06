FROM debian:12
RUN apt-get update && apt-get install mariadb-server -y
RUN mkdir /run/mysqld/ && chown -R mysql:mysql /run/mysqld/
COPY conf/51-maria.cnf /etc/mysql/mariadb.conf.d/
USER mysql
ENTRYPOINT ["mariadbd"]
