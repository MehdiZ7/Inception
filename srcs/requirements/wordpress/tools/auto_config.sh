#!/bin/bash

until mariadb -h mariadb -u $SQL_USER -p"${SQL_PASSWORD}" -e "SHOW DATABASES" > /dev/null 2>&1
do sleep 1 ; done

if ! wp core is-installed 2>/dev/null ; then
wp core download --allow-root
wp config create --dbname="${SQL_DATABASE}" --dbuser="${SQL_USER}" --dbpass="${SQL_PASSWORD}" --dbhost=mariadb --allow-root
wp core install --url="${DOMAIN_NAME}" --title="${WP_TITLE}" --admin_user="${WP_ADMIN_USER}" --admin_password="${WP_ADMIN_PASSWORD}" --admin_email="${WP_ADMIN_EMAIL}" --allow-root
wp user create "${WP_USER}" "${WP_USER_EMAIL}" --role=author --user_pass="${WP_USER_PASSWORD}" --allow-root
fi

chown -R www-data:www-data /var/www/html

exec /usr/sbin/php-fpm8.2 -F
