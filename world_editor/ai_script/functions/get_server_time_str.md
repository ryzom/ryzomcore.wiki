---
title: Get Server Time String
description: 
published: true
date: 2023-03-12T15:52:16.975Z
tags: 
editor: markdown
dateCreated: 2023-03-12T15:52:01.229Z
---

# getServerTimeStr

The **getServerTimeStr** native AI script function returns the server time as a debug string. This value can be useful for debugging purposes or to track game statistics and events such as boss kills.

## Syntax

```c
(serverTime: s)getServerTimeStr() 
```

## Arguments

*None.*

## Return Value

* **serverTime** *(string)*: The server time as a debug string in the format `Day Month DD HH:MM:SS Year` (e.g. `Thu Mar 17 23:54:23 2022`).

## Example
    
```c
($serverTime)getServerTimeStr();
```

This example code gets the current server time as a debug string and stores it in the `$serverTime` variable.