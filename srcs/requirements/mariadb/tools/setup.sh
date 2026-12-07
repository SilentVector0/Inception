#!/bin/bash

db_password=$(cat /run/secrets/db_password)
db_root_password=$(cat /run/secrets/db_root_password)

if [ ! -d /var/lib/mysql/${DB_NAME} ]; then
	echo "creation of my database ${DB_NAME}"
	mariadbd &
	while ! mariadb-admin ping --silent; do
		sleep 1
	done
	mariadb -e "CREATE DATABASE IF NOT EXISTS ${DB_NAME};"
	mariadb -e "CREATE USER IF NOT EXISTS '${DB_USER}'@'%' IDENTIFIED BY '${db_password}';"
	mariadb -e "GRANT ALL PRIVILEGES ON ${DB_NAME}.* TO '${DB_USER}'@'%';"
	mariadb -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '${db_root_password}';"
	mariadb-admin shutdown
fi
exec mariadbd
