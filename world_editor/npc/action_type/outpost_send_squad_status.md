---
title: Outpost Send Squad Status
description: Internal outpost action that reports squad status
published: true
date: 2026-03-14T00:00:00.000Z
tags:
editor: markdown
dateCreated: 2026-03-14T00:00:00.000Z
---

# outpost_send_squad_status

The **outpost_send_squad_status** action is an internal action automatically inserted by the outpost system. It reports the current status of an outpost squad group to the outpost manager.

This action is not intended for manual use in World Editor. It is programmatically attached to outpost squad groups by `COutpost::createSquad()` in the AI service.

**Source:** `ryzom/server/src/ai_service/ai_outpost.cpp`
