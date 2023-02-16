---
title: Frontend Service
description: 
published: true
date: 2023-02-16T20:13:05.027Z
tags: 
editor: markdown
dateCreated: 2023-02-16T20:13:05.027Z
---

> TODO
{.is-danger}

# Notes

## UDP

The UDP receiver thread writes received datagrams into a FIFO queue. On each server tick this queue is swapped with the read queue, after which the messages are actually processed.