---
title: Install Patchman
description: 
published: true
date: 2020-02-15T06:49:07.351Z
tags: 
---

Once you have [prepared your server](./server_preparation), [installed all dependencies](./install_dependencies), [configured your server park](./patchman_configuration), and [built a new server patch](./build_server_patch), you can now install a fresh copy of Patchman on any new servers that require it.

# Initial deployment of Patchman to a server box

Each new server requires a manual initial install of Patchman. The assumed base directory is `/home/nevrax`, using the `nevrax` user that was created during the server preparation.

Upload `patchman_service_local.cfg` into `/home/nevrax` and edit the hostname to match the FQDN hostname of the server.

Upload `T:\bridge_server\admin_install.tgz` to `/home/nevrax` on the server box and extract it there.

```
tar zxvf admin_install.tgz
```

Chmod the contents of `/home/nevrax/bin` and `/home/nevrax/patchman` to be executable.

```
chmod -R +x bin
chmod -R +x patchman
```

Browse to `/home/nevrax/bin` and run `./startup`. This will launch the Patchman services as configured for this server box.

```
cd bin
./startup
```

Patchman services store their configuration data under `/home/nevrax/domain`, `/home/nevrax/domain_bridge` and `/home/nevrax/domain_spm`, depending on the configuration.

The Patchman services can be stopped using `./admin stop`.
You can use `screen -r` to monitor the Patchman services manually.

# Next

[Deploy Server Patch](./deploy_server_patch)
