#!/bin/bash

wp_user_pass=$(cat /run/secrets/wp_user_pass)
wp_superuser_pass=$(cat /run/secrets/wp_superuser_pass)
db_password=$(cat /run/secrets/db_password)

if ! wp core is-installed --path="/var/www/wordpress"; then
	echo "installation of my wordpress"
	wp config create --dbname="${DB_NAME}" --dbuser="${DB_USER}" --dbpass="${db_password}" --dbhost="mariadb:3306" \
		--path="/var/www/wordpress"
	wp core install --url="https://${DOMAIN_NAME}" --title="${WEBSITE_TITLE}" --admin_user="${WP_SUPERUSER}" \
		--admin_password="${wp_superuser_pass}" --admin_email="${WP_SUPERUSER_MAIL}" --path="/var/www/wordpress"
	wp user create "${WP_USER}" "${WP_USER_MAIL}" --role=editor --user_pass="${wp_user_pass}" \
	--path="/var/www/wordpress"
fi
exec php-fpm8.2 -F
