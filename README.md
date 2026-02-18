## to start proxysql server run below cmd

# docker run -d --rm -p 6032:6032 -p 6033:6033 -p 6080:6080 --name=proxysql --network=multi-tenant-network -v $PWD/proxysql.cnf:/etc/proxysql/cnf proxysql/proxysql

## access admin container
# docker exex -it proxysql bash

## to use proxysql admin console cmd
# mysql -u admin -padmin -h 127.0.0.1 -P 6032

## to get list all connected mysql servers
# SELECT * FROM mysql_servers;
# SHOW TABLES FORM monitor;

# UPDATE global_variables SET variable_value='monitor' WHERE variable_name='mysql-monitor_username';
# UPDATE global_variables SET variable_value='pass123' WHERE variable_name='mysql-monitor_password';
# LOAD MYSQL VARIABLES TO RUNTIME;
# SAVE MYSQL VARIABLES TO DISK;


## status of DBs connected to proxysql

SELECT * FROM monitor.mysql_server_connect_log ORDER BY time_start_us DSEC;

## to get global vars
SELECT * FROM global_variables;

# to get all queries
Select * from stats_mysql_query_digest;

# whenever we change any row to load them use below cmd

LOAD MYSQL VARIABLES TO RUNTIME;
SAVE MYSQL VARIABLES TO DISK;

Change in mysql_servers:
LOAD MYSQL SERVERS TO RUNTIME;
SAVE MYSQL SERVERS TO DISK;

Change in mysql_query_rules:
LOAD MYSQL QUERY RULES TO RUNTIME;
SAVE MYSQL QUERY RULES TO DISK;

# connect to proxysql admin console -> 
docker exec -it proxysql bash

## access proxy admin console cmd
mysql -u admin -padmin -h 127.0.0.1 -P6032

## to access proxysql mysql console
mysql -u user_shard -ppass123 -h 127.0.0.1 -P6033

## inside mysql_host_1 insert contries
INSERT INTO `contries` VALUES (1, 'India', 'Asia'),(2, 'Japan','Asia'),(3,'China','Asia'),(4,'USA','North America'),(5,'Cuba','North America'),(6,'Honduras','North America');

## inside mysql_host_2 insert contries
INSERT INTO `countries` VALUES (1,'Kenya','Africa'),(2,'Ghana','Africa'),(3,'Morocco','Africa'),(4, "Brazil", "South America"), (5, "Chile", "South America"), (6, "Morocco", "South America");

## query rule for Africa & South America
INSERT INTO mysql_query_rules (rule_id, active, username, match_pattern, destination_hostgroup, apply) VALUES (20, 1, 'user_shard', "\s*continent\s*=\s*.*?(Africa|SouthAmerica).*?\s*", 20, 0);


## query rule for Europe
INSERT INTO mysql_query_rules (rule_id, active, username, match_pattern, destination_hostgroup, apply) VALUES (30, 1, 'user_shard', "\s*continent\s*=\s*.*?(Europe).*?\s*", 30, 0);

## apply & save, run cmds
LOAD MYSQL QUERY RULES TO RUNTIME;
SAVE MYSQL QUERY RULES TO DISK;

## access mysql server using poxysql 
mysql -u user_shard -ppass123 -h 127.0.0.1 -P 6033

use world;

## Examples queries
Select * from contries where id = 1 and continent = "Asia";

Select * from contries where id = 1 and continent = "Afirca";