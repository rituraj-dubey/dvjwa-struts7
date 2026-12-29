#!/bin/bash

# Wait for DB container to initialize
until mysql -h mysql -u $MYSQL_USER -p$MYSQL_PASSWORD -e "SELECT 1" >/dev/null; do sleep 2; done

mysql -h mysql -u $MYSQL_USER -p$MYSQL_PASSWORD -e "CREATE DATABASE dvja CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci"
mysql -h mysql -u $MYSQL_USER -p$MYSQL_PASSWORD dvja < ./db/schema.sql

mvn jetty:run