---
title: Text file busy
description: Troubleshooting.
published: true
date: 2020-11-13T09:09:37.159Z
tags: 
editor: markdown
dateCreated: 2020-11-13T09:09:02.840Z
---

# Issue

You manually replaced an executable on the server with a new build.

The service now fails to launch with error `Text file busy` in the `screen` session.

# Cause

This occurs when overwriting an executable.

# Solution

* Delete the original executable
* Then upload the executable (and rename if necessary)
* Apply chmod +x