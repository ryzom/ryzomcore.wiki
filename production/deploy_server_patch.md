---
title: Deploy Server Patch
description: 
published: true
date: 2020-11-14T03:38:55.921Z
tags: 
editor: markdown
dateCreated: 2020-11-14T03:33:58.414Z
---

Once you've [prepared your server patch](./build_server_patch), and optionally prepared and pre-published your client patch (TODO: Link), you're ready to deploy the latest version to your servers.

# Upload the patch

The `c1_shard_patch.py` script, which was run in the previous step, prepared the new patch under `Y:\ryzomcore\pipeline\bridge_server`. Upload this folder to `/home/nevrax/bridge_server` on the VM which is running your [Patchman Bridge](./install_patchman).

> It is recommended to automate this step using `rclone` or `rsync`. The following batch script is provided as an example.
> ```
> rem Remote sfo2 is a DigitalOcean Spaces storage with CDN
> rclone copy "Y:\ryzomcore\pipeline\client_patch\patch" sfo2:ryzom/core/patch --verbose
> if %errorlevel% neq 0 pause
> rem Remote classic is an SFTP server running the patchman bridge server
> rclone sync "Y:\ryzomcore\pipeline\bridge_server" > open:bridge_server --verbose --exclude /.patchman.file_index
> pause
> ```
{.is-info}


