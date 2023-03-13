---
title: Set HP Level
description: 
published: true
date: 2023-03-13T01:25:35.267Z
tags: 
editor: markdown
dateCreated: 2023-03-13T01:25:31.911Z
---

# setHPLevel

The **setHPLevel** native AI script function sets the current HP level of each bot of the group.

## Syntax

```c
()setHPLevel(Coef: f)
```

## Arguments

* **Coef** *(float)*: The percentage of its max HP each creature will have.

## Example

```c
()setHPLevel(0.8);
```

This example code sets the current HP level of each bot of the group to 80% of its max HP.