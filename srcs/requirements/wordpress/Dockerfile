FROM debian:12
RUN apt-get update && apt-get install php-fpm -y && apt-get install php-mysql -y \
 && apt-get install wget -y && rm -rf /var/lib/apt/lists/*
RUN wget https://wordpress.org/wordpress-7.1.5.tar.gz -P /tmp && mkdir /var/www/ \
&& tar -xz -C /var/www/ -f /tmp/wordpress-7.1.5.tar.gz && rm /tmp/wordpress-7.1.5.tar.gz \
&& chown -R www-data:www-data /var/www/wordpress
RUN wget -O  /usr/local/bin/wp https://github.com/wp-cli/wp-cli/releases/download/v3.0.1/wp-cli-3.0.1.phar \
&& chmod +x /usr/local/bin/wp
COPY conf/www.conf /etc/php/8.2/fpm/pool.d/
COPY tools/setup_wordpress.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/setup_wordpress.sh
RUN sed -i 's|/var/log/php8.2-fpm.log|/proc/self/fd/2|g' /etc/php/8.2/fpm/php-fpm.conf
USER www-data
ENTRYPOINT ["/usr/local/bin/setup_wordpress.sh"]
