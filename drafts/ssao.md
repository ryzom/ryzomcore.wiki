---
title: Notes on SSAO
description: 
published: true
date: 2023-09-27T04:51:44.435Z
tags: 
editor: markdown
dateCreated: 2023-09-27T04:46:17.751Z
---

## Notes

could do SSAO in ryzom with a depth prepass (materials need to have a pass for that) in the scene, and then use the ssao ambient occlusion map when rendering the ambient pass (adds multiplier to ambient maps)
(may also open up the way to a deferred renderer option)

SSAO should only affect ambient lighting (most prominent at night time), so it does not affect the current lightmaps which only affect diffuse lighting. currently ambient lighting is entirely flat

### Unit testing

Software rendering.

* D3D9 on Windows using WARP?
* OpenGL on Linux using Mesa3D's llvmpipe or softpipe?
