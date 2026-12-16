FROM debian:12
RUN apt-get update && apt-get install php-fpm -y && apt-get install php-mysql -y \
 && apt-get install wget -y && rm -rf /var/lib/apt/lists/*
RUN wget https://wordpress.org/wordpress-7.1.5.tar.gz -P /tmp && mkdir /var/www/ \
&& tar -xz -C /var/www/ -f /tmp/wordpress-7.1.5.tar.gz && rm /tmp/wordpress-7.1.5.tar.gz \
&& chown -R www-data:www-data /var/www/wordpress
COPY conf/www.conf /etc/php/8.2/fpm/pool.d/
ENTRYPOINT ["php-fpm8.2", "-F"]
