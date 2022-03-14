---
title: How to submit a patch
description: 
published: true
date: 2022-03-14T10:44:31.674Z
tags: 
editor: markdown
dateCreated: 2022-03-14T10:41:29.429Z
---

# Formatting

Any newly written code should follow the [coding conventions](./coding_conventions). As not all existing code follows these strictly yet, small patches may opt to follow the existing style of the surrounding code to maintain readability.

Do not hide your changes in a giant auto-formatting commit. If you do this your PR will be rejected, and commits will be reverted. Any commits that reformat a file, or mass-rename variables, must be separate, not hide any changes, follow the [coding conventions](./coding_conventions), and not negatively affect the readability of the code.

Here are some examples of very bad commits:
