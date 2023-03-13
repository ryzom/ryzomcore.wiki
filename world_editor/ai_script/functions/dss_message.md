---
title: DSS Message
description: 
published: true
date: 2023-03-13T00:04:31.191Z
tags: 
editor: markdown
dateCreated: 2023-03-13T00:04:27.776Z
---

# dssMessage

The **dssMessage** native AI script function calls the DSS function `CAnimationModule::dssMessage`.

## Syntax

```c
()dssMessage(instance: f, mode: s, who: s, msg: s)
```

## Arguments

* **instance** *(float)*: The session ID of the target.
* **mode** *(string)*: The DSS mode.
* **who** *(string)*: The speaker.
* **msg** *(string)*: The message.

## Return value

None.

## Example

```c
()dssMessage(114, "BC", "Bob", "Life is hard");
```

This example code calls the DSS function with session ID 114, mode "BC", speaker "Bob", and message "Life is hard".