#!/bin/bash

mkdir -p /run/mysqld
chown -R mysql:mysql /run/mysqld

mariadbd &

until mariadb-admin ping > /dev/null 2>&1
do sleep 1; done

mariadb << EOF
CREATE DATABASE IF NOT EXISTS $SQL_DATABASE;
CREATE USER IF NOT EXISTS '$SQL_USER'@'%' IDENTIFIED BY '$SQL_PASSWORD';
GRANT ALL PRIVILEGES ON $SQL_DATABASE.* TO '$SQL_USER'@'%';
FLUSH PRIVILEGES;
EOF

mariadb-admin shutdown
exec mariadbd
