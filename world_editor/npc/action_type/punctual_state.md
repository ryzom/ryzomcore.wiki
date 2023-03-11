---
title: Punctual State
description: 
published: true
date: 2023-03-11T19:43:15.046Z
tags: 
editor: markdown
dateCreated: 2023-03-11T17:53:40.743Z
---

# punctual_state
Suspend the current active state for a group and begin a punctual state, which is an AI state without positional behavior. This is useful for temporary special states, for example, to suppress normal wandering and route changing behaviours while a group is under attack.

## Parameter Syntax

`<state name> [...]`

## Parameters
* <**state name**>: Name of the punctual state to begin.
* [**...**]: *(Optional)* You can specify multiple punctual state names, it'll pick one at random.