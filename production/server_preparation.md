---
title: Server Preparation
description: 
published: true
date: 2020-01-28T08:41:47.737Z
tags: 
---

# Hostname

Your server must have a public IP with an attached subdomain. The forward and reverse lookups must be consistent, as well as the local hostname.

* Update the A and AAAA records of your domain name.
* Update the reverse records of your server's IPv4 and IPv6 address.

*Tip*: For DigitalOcean VMs, create the VM with the FQDN as name. It will configure the VM correctly. Only the domain name record will need to be updated.

```
hostname
```

Must return a non-FQDN hostname, for example `demo`.

```
hostname -f
```

This must return the FQDN, for example `demo.ryzom.dev`.

If the hostname is not correct, put the non-FQDN hostnqme in `/etc/hostname`, and both the FQDN and non-FQDN hostname in `/etc/hosts` for the public IPv4 and IPv6 addresses, as follows.

```
123.123.123.123 demo.ryzom.dev demo
```