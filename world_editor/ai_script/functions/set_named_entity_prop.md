---
title: Set Named Entity Prop
description: 
published: true
date: 2023-03-12T11:24:04.223Z
tags: 
editor: markdown
dateCreated: 2023-03-12T11:24:04.223Z
---

# setNamedEntityProp

The **setNamedEntityProp** native AI script function is used to set a property of an existing named entity.

Valid property names are:

* state
* param1
* param2

The name of the named entity cannot be changed. This function does not trigger listeners associated with the entity property.

## Arguments

* **name** *(string)*: The name of the named entity to modify.
* **prop** *(string)*: The property of the named entity to modify.
* **content** *(string)*: The value to set.

## Example
    
```lua    
()setNamedEntityProp("Invasion", "state", "Active")
```

This example code sets the `state` property of the `Invasion` named entity to `Active`.