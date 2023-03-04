---
title: Install Dependencies
description: 
published: true
date: 2023-03-04T03:09:19.856Z
tags: 
editor: markdown
dateCreated: 2020-02-15T06:20:09.830Z
---

Have you finished [preparing your server](./server_preparation)? Great! This article lists the required dependencies that need to be installed.

# Ubuntu 22.04 LTS

```
sudo apt update
sudo apt install aria2
aria2c https://packages.microsoft.com/config/ubuntu/22.04/packages-microsoft-prod.deb
sudo dpkg -i packages-microsoft-prod.deb
rm packages-microsoft-prod.deb
sudo apt update
sudo apt install cmake build-essential gdb bison autoconf automake \
libpng-dev libjpeg-dev libgif-dev libfreetype6-dev \
liblua5.2-dev libluabind-dev libcpptest-dev \
libogg-dev libvorbis-dev libopenal-dev \
libavcodec-dev libavformat-dev libavdevice-dev libswscale-dev libpostproc-dev \
libmysqlclient-dev libxml2-dev libcurl4-openssl-dev libssl-dev \
libsquish-dev liblzma-dev libgsf-1-dev \
p7zip-full screen nano \
libmsquic \
-y
```

# Ubuntu 20.04 LTS

```
sudo apt update
sudo apt install aria2
aria2c https://packages.microsoft.com/config/ubuntu/20.04/packages-microsoft-prod.deb
sudo dpkg -i packages-microsoft-prod.deb
rm packages-microsoft-prod.deb
sudo apt update
sudo apt install cmake build-essential gdb bison autoconf automake \
libpng-dev libjpeg-dev libgif-dev libfreetype6-dev \
liblua5.2-dev libluabind-dev libcpptest-dev \
libogg-dev libvorbis-dev libopenal-dev \
libavcodec-dev libavformat-dev libavdevice-dev libswscale-dev libpostproc-dev \
libmysqlclient-dev libxml2-dev libcurl4-openssl-dev libssl-dev \
libsquish-dev liblzma-dev libgsf-1-dev \
p7zip-full screen nano \
libmsquic \
-y
```

# Ubuntu 18.04 LTS
```
sudo apt update
sudo apt install aria2
aria2c https://packages.microsoft.com/config/ubuntu/18.04/packages-microsoft-prod.deb
sudo dpkg -i packages-microsoft-prod.deb
rm packages-microsoft-prod.deb
sudo apt update
sudo apt install cmake build-essential gcc-8 g++-8 gdb bison autoconf automake \
libpng-dev libjpeg-dev libgif-dev libfreetype6-dev \
liblua5.2-dev libluabind-dev libcpptest-dev \
libogg-dev libvorbis-dev libopenal-dev \
libavcodec-dev libavformat-dev libavdevice-dev libswscale-dev libpostproc-dev \
libmysqlclient-dev libxml2-dev libcurl4-openssl-dev libssl-dev \
libsquish-dev liblzma-dev libgsf-1-dev \
p7zip-full screen nano \
libmsquic \
-y

sudo update-alternatives --install /usr/bin/gcc gcc /usr/bin/gcc-8 60
sudo update-alternatives --install /usr/bin/g++ g++ /usr/bin/g++-8 60
```

# Notes

Lua library version must match with libluabind-dev version. You can check which version is required by attempting to install it.

```
user@core:~# sudo apt install libluabind-dev
Reading package lists... Done
Building dependency tree
Reading state information... Done
The following additional packages will be installed:
  libboost-dev libboost1.71-dev liblua5.2-0 liblua5.2-dev libluabind0.9.1d1 libncurses-dev libreadline-dev
```

Development libraries and debugging tools should be included for developer convenience in case of release problems.

# Install web server

On the web server you'll probably want to setup a LEMP stack, as follows.

For the servers that will have FES services running, if you want to offer QUIC support, you will need to follow only the steps for installing Nginx and Let's Encrypt to get the SSL certificate bot up and running. The steps for MariaDB and PHP can be skipped for these hosts.

* [LEMP for Ubuntu 18.04 LTS](lemp_ubuntu18)
* [LEMP for Ubuntu 20.04 LTS](lemp_ubuntu20)

# Next

[Install Patchman](./install_patchman)