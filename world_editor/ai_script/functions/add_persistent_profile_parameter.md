---
title: Add Persistent Profile Parameter
description: 
published: true
date: 2023-03-13T16:05:08.827Z
tags: 
editor: markdown
dateCreated: 2023-03-13T16:05:08.827Z
---

# addPersistentProfileParameter

The **addPersistentProfileParameter** native AI script function is used to add a profile parameter to the current NPC group.

## Syntax

```c
()addPersistentProfileParameter(parameterName: s) // addPersistentProfileParameter_s_
()addPersistentProfileParameter(parameterName: s, parameterContent: s) // addPersistentProfileParameter_ss_
()addPersistentProfileParameter(parameterName: s, parameterContent: f) // addPersistentProfileParameter_sf_
```

## Arguments

* **parameterName** *(string)*: The ID of the profile parameter to add.
* **parameterContent** *(string or float, optional)*: The value of the profile parameter.

## Examples

```c
()addPersistentProfileParameter("running"); // Equivalent to adding a "running" parameter in the group primitive.
```

This example code adds a profile parameter named "running" to the current NPC group.

```c
()addPersistentProfileParameter("foo", "bar"); // Equivalent to adding a "foo:bar" parameter in the group primitive.
```

This example code adds a profile parameter named "foo" with a value of "bar" to the current NPC group.

```c
()addPersistentProfileParameter("foo", 0.5); // Equivalent to adding a "foo:0.5" parameter in the group primitive.
```

This example code adds a profile parameter named "foo" with a value of `0.5` to the current NPC group.