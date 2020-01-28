---
title: Server Preparation
description: 
published: true
date: 2020-01-28T08:36:43.931Z
tags: 
---

# Hostname

Your server must have a public IP with an attached subdomain. The forward and reverse lookups must be consistent, as well as the local hostname.

```
hostname
```

Must return a non-FQDN hostname, for example `demo`.

```
hostname -f
```

This must return the FQDN, for example `demo.ryzom.dev`.