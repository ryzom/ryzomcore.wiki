---
title: Pipeline Working Notes
description: 
published: true
date: 2019-11-30T06:31:53.480Z
tags: 
---

**2019 NOV 30**

# Wishlist
* Less folders to configure initially
  * This means we'll have to make some adjustments to some of the repository structures!
  * Add some root configuration for automation?
  * Some mechanism to identify folders...
* Separate leveldesign and graphics build!
  * Can we have the configuration entirely in-tree, rather than as a loose workspace?
    * At least, a way to generate a workspace from an in-tree configuration...
* Separate lightmapping from shape export.
* There's too much duplication between configurations, especially the configuration for ecosystems and continents... Use georges sheets for configuration, or another mechanism that can inherit parameters? Shouldn't most of these parameters be part of the .continent sheet?
* Some continents have different names in different contexts...
* Continent boundary can be different between RBank build boundary, boundary specified in continent sheet, and boundary specified in land file... How to consolidate?