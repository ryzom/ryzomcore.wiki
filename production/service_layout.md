---
title: Service Layout
description: An overview of services used in a production system
published: true
date: 2019-11-25T02:58:15.582Z
tags: 
---

Global Components

* **MariaDB**: Database for the login system and in-game web service.
* **Web Login**: Login system, account management system.
* **Web Admin**: Shard administration interface.
* **Web IG**: In-game web services.
* **Admin Service**: Service for administration of a domain.
* **Shard Unifier**: Persistent storage and cross-shard access for a shard domain.
* **Shard Services**: All services for a single shard.

# Arrangement

## Global Level

For anything on the global level, you only need to run one service. Services at this level are shared between multiple domains and multiple shards. In general, you may want a separate global level for production and internal use.

* **MariaDB**: One MariaDB server.
* **Web Login**: One PHP server.
* **Web Admin**: One PHP server, this connects to the Admin Service of each domain. Can share server with login.

## Domain

A domain is a collection of shards. Several services are shared between multiple shards.

* **Web IG**: One PHP server per domain. In-game forums and mail for all the shards within this domain.
* **Shard Unifier**: One set of services. Connects all shards together.
* **Admin Service**: One service. Provides web admin tool with direct administrative access to all shards in this domain.

## Shard

* **Shard Services**: All other services for a single shard. Spread over as many servers as needed.