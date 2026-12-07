#!/bin/bash

db_password=$(cat /run/secrets/db_password)
db_root_password=$(cat /run/secrets/db_root_password)

if [ ! -d /var/lib/mysql/${DB_NAME} ]; then
	echo "creation of my database ${DB_NAME}"
	mariadbd &
	while ! mariadb-admin ping --silent; do
		sleep 1
	done
	mariadb-admin shutdown
fi
exec mariadbd
