---
title: Set Activity
description: 
published: true
date: 2023-03-16T23:09:54.406Z
tags: 
editor: markdown
dateCreated: 2023-03-16T22:27:17.157Z
---

# setActivity

The **setActivity** native AI script function changes the activity of the group.

## Syntax

```c
()setActivity(Activity: s)
```

## Arguments

* **Activity** *(string)*: The activity name the group will take. Valid activities are: "no\_change", "escorted", "guard", "guard\_escorted", "normal", "faction", "faction\_no\_assist", and "bandit".

## Example

```c
()setActivity("bandit");
```

This example code gives a "bandit" activity to the group.