---
title: Layer 4
description: Inter-Service Message Management
published: true
date: 2022-03-08T05:04:38.413Z
tags: 
editor: markdown
dateCreated: 2022-03-08T03:38:45.503Z
---

This layer was the original implementation of inter-service message management. It provided a simple API, _CNetManager_, that allowed services to send and receive messages. This original implementation didn't scale and meet all of the requirements of the original design and was eventually superceded by the unified network system, described below. The supporting classes still exist within NeL but are **deprecated** and it is suggested that they are no longer used.