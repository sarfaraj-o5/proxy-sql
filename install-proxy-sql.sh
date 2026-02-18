#!/bin/bash

docker pull mysql:latest
docker pull proxysql/proxysql

## create docker network
docker network create multi-tenant-network

### create three MYSQL containers within network

docker run -d --name mysql_host_1 --network=multi-tenant-network -p 3307:3306 -e MYSQL_ROOT_PASSWORD=pass123 mysql:latest
docker run -d --name mysql_host_3 --network=multi-tenant-network -p 3309:3306 -e MYSQL_ROOT_PASSWORD=pass123 mysql:latest
docker run -d --name mysql_host_2 --network=multi-tenant-network -p 3308:3306 -e MYSQL_ROOT_PASSWORD=pass123 mysql:latest

## to ping the port

ping 127.0.0.1 3307

telnet 127.0.0.1 3307

## access mysql container

docker exec -it mysql_host-1 mysql -uroot -ppass123

## create user in mysql container
CREATE USER 'user_shard'@'%' IDENTIFIED BY 'pass123';
GRANT ALL PRIVILEGES ON *.* TO 'user_shard'@'%' WITH GRANT OPTION;
FLUSH PRIVILEGES;

CREATE USER monitor@'%' IDENTIFIED BY 'pass123';
GRANT ALL PRIVILEGES ON *.* TO monitor@'%' WITH GRANT OPTION;
FLUSH PRIVILEGES;

## repeate above steps for host2 & 3

## to drop the user, use below cmd
DROP USER monitor@'%';

## prepare ProxySQL config

docker inspect mysql_host_1;
docker inspect mysql_host_2;
docker inspect mysql_host_3;