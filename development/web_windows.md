---
title: Development Web Server for Windows
description: Manual setup and configuration of the web services for Windows
published: true
date: 2021-06-04T00:10:18.063Z
tags: 
editor: markdown
dateCreated: 2021-06-03T23:52:46.381Z
---

# Download
* Latest MariaDB *(mariadb-5.5.29-winx64.zip)*
* Latest PHP 7 *(php-7.4.20-Win32-vc15-x64.zip)*
* Latest nginx *(nginx-1.21.0.zip)*
* Latest phpMyAdmin *(phpMyAdmin-5.1.0-all-languages.zip)*

# Folder Structure

* __R:__
  * **code**: https://github.com/ryzom/ryzomcore
  * **external**
    * **mariadb**
      * bin/mysqld.exe
    * **php**
      * php-cgi.exe
    * **nginx**
      * nginx.exe
    * **phpmyadmin**
      * index.php
  * **save**
    * **local_dev**
      * **mysql**: Storage for MariaDB
      * **www**: Storage for WebIG, accessible by shard unifier (MFS, etc)

# Summary

Set up MariaDB on port 9040, PHP-CGI on port 9041, and nginx on port 9042.

# MariaDB

Create the required storage directories in advance. Open a console window, and create an empty database in the data directory.

```
cd R:\external\mariadb
.\bin\mysql_install_db --default-user --datadir=..\..\save\local_dev\mysql
```

Then, launch MariaDB on port 9040, using the data directory, with a unicode character set.

```
.\bin\mysqld --no-defaults --port=9040 --datadir=..\..\save\local_dev\mysql --character-set-server=utf8mb4 --collation-server=utf8mb4_general_ci --console --standalone
```

To test the installation, use `R:\external\mariadb\bin\mysql --port=9040` to connect manually to the server.

# PHP

Copy `copy php.ini-development` to `php.ini`.

Search for `extension=`, and enable the following extensions.

```
extension=mbstring
extension=mysqli
extension=openssl
extension=pdo_mysql
```

Launch PHP-CGI on port 9041.

```
cd R:\external\php
php-cgi.exe -b 127.0.0.1:9041
```

# Nginx

Put the following contents into `nginx.conf`.

```
worker_processes  1;
events {
    worker_connections  1024;
}
http {
    include       mime.types;
    default_type  application/octet-stream;
    sendfile        on;
    keepalive_timeout  65;
    server {
        listen       9042;
        server_name  localhost;
        root         R:/code/web/public_php;
        index        index.php index.html index.htm;
        location ~ /\.ht {
            deny  all;
        }
        location /phpmyadmin {
            root  R:/external;
            location ~ ^/phpmyadmin/(.+\.php)$ {
                fastcgi_pass   127.0.0.1:9041;
                fastcgi_index  index.php;
                fastcgi_param  SCRIPT_FILENAME    $document_root$fastcgi_script_name;
                include        fastcgi_params;
            }
        }
        location ~ \.php$ {
            fastcgi_pass   127.0.0.1:9041;
            fastcgi_index  index.php;
            fastcgi_param  SCRIPT_FILENAME    $document_root$fastcgi_script_name;
            include        fastcgi_params;
        }
    }
}
```

Launch nginx.

```
cd R:\external\nginx
nginx
```

# Web Setup

Browse to http://localhost:9042/.

Set the SQL Port to `9040`, and the Users Directory to `R:/save/local_dev/www`.

Configure. Check for errors.

You can now access http://localhost:9042/admin/ and http://localhost:9042/ams/ using `admin` as user and password.

Accounts for the admin tool (`nel_tool`) are separate from game accounts in the `nel` database.

# Set up phpMyAdmin



# Draft


http://localhost:9042/admin/ user&pass admin
http://localhost:9042/ams/ user&pass admin
admin accounts are separate from nel db accounts
to stop
.\nginx -s stop
taskkill /f /im nginx.exe
taskkill /f /im php-cgi.exe
.\bin\mysqladmin -u root shutdown
go to http://localhost:9042/phpmyadmin/setup/
push New server
port 9040
enable "Allow logins without a password"
save that and push download & copy it into the phpmyadmin folder
refresh setup to verify that it got disabled
remove cookies for localhost & login at http://localhost:9042/phpmyadmin/ to check that all the databases are there
press the settings cog icon, disable "Show databases navigation as tree"
apply
goto http://localhost:9042/phpmyadmin/index.php?route=/check-relations
click Create
before disabling "nav as tree"