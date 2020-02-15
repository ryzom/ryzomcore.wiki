---
title: Install Dependencies
description: 
published: true
date: 2020-02-15T06:34:50.516Z
tags: 
---

Have you finished [preparing your server](./server_preparation)? Great! This article lists the required dependencies that need to be installed.

# Ubuntu 18.04 LTS
```
sudo apt update

sudo apt install cmake build-essential gcc-8 g++-8 gdb bison autoconf automake \
libpng-dev libjpeg-dev libgif-dev libfreetype6-dev \
liblua5.2-dev libluabind-dev libcpptest-dev \
libogg-dev libvorbis-dev libopenal-dev \
libavcodec-dev libavformat-dev libavdevice-dev libswscale-dev libpostproc-dev \
libmysqlclient-dev libxml2-dev libcurl4-openssl-dev libssl-dev \
libsquish-dev liblzma-dev libgsf-1-dev \
p7zip-full screen nano \
-y

sudo update-alternatives --install /usr/bin/gcc gcc /usr/bin/gcc-8 60
sudo update-alternatives --install /usr/bin/g++ g++ /usr/bin/g++-8 60
```

# Notes

Lua library version must match with libluabind-dev version.

Development libraries and debugging tools should be included for developer convenience in case of release problems.

# Next

[Install Patchman](./install_patchman)