---
title: Network Layers
description: 
published: true
date: 2022-03-08T01:43:44.530Z
tags: 
editor: markdown
dateCreated: 2022-03-08T01:43:44.530Z
---

## Introduction

The NeL network library provides a single solution which caters for all of the Server -\> Client, Client -\> Server and Server -\> Server communication requirements.

This solution is structured as a number of layers that are stacked on top of each other. The API gives the app programmers direct access to all of the layers.

The higher the number of the layer is, the higher the abstraction is. It means that Layer 5 added lot of more features than Layer 0 but also have overhead in CPU load and in bandwidth.

## [Layer 1](NeLNetLayer1) includes the following classes:

* CBufNetBase : Buffer functionality common to client and server
* CBufClient : Implements client-specific buffer functionality
* CBufServer : Implements server-specific buffer functionality

### [Layer 6](NeLNetLayer6).