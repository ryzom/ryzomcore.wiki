---
title: Server Preparation
description: 
published: true
date: 2020-01-28T08:44:49.472Z
tags: 
---

# Hostname

Your server must have a public IP with an attached subdomain. The forward and reverse lookups must be consistent, as well as the local hostname.

* Update the A and AAAA records of your domain name.
* Update the reverse records of your server's IPv4 and IPv6 address.

*Tip*: For DigitalOcean VMs, create the VM with the FQDN as name. It will configure the VM correctly. Only the domain name record will need to be updated.

The follozing command must return a non-FQDN hostname, for example `demo`.

```
hostname
```

This command must return the FQDN, for example `demo.ryzom.dev`.

```
hostname -f
```

If the hostname is not correct, put the non-FQDN hostnqme in `/etc/hostname`, and both the FQDN and non-FQDN hostname in `/etc/hosts` for the public IPv4 and IPv6 addresses, as follows.

```
123.123.123.123 demo.ryzom.dev demo
```

# Security

Add your public key. Ensure password authentication is disabled.

```
nano ~/.ssh/authorized_keys
```

Paste your public key into `authorized_keys` if it's not there yet.

