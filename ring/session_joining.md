---
title: Joining Ring Sessions and Access Rules
description: The Ring Destinations list, invitations, the rules on who may enter which session (newcomers, free trial, bans, kicks, Ring access), leaving, and the messages on the way back
published: true
date: 2026-11-16T00:00:00.000Z
tags: ring
editor: markdown
dateCreated: 2026-11-16T00:00:00.000Z
---

This page is about getting into a session someone else runs, as a player, an Adventure Master or a co-editor, and about the rules that decide who may. See [Ring Session Management](/ring/session_management) for the concepts.

# The Ring Destinations window

Players find animation sessions at a **Ring terminal**: select it and choose **Enter the Ring** ([Animation sessions](/ring/session_animation#launching-at-a-ring-terminal) shows the terminal).

![Ring Destinations](/ring/session_ring_destinations.jpg)

The list shows the sessions this character may see, refreshed every 10 seconds:

| Column | |
| --- | --- |
| Invited/Animator | A check mark when the character holds an invitation, a stop sign when it was kicked |
| Owner | The character who launched it |
| Destination Name | The session's name |
| Difficulty, Nb. Players, Language, Type, Launch date | As listed by the owner |

The flags at the bottom filter by language (English, French, German, other), and **FIT COLUMNS** sizes the columns to their text. Hovering a row shows the scenario's description and, for an invitation, how to enter.

**JOIN** (or a double click, which asks *Join this scenario?*) enters the selected session. **ASK FOR INVITE** sends the owner a tell asking for an invitation. Both are frozen for a session the character was kicked from.

Which sessions a character sees depends on the session's listing options: a session launched with **Auto invite** is open to everyone who sees it and counts as an invitation, the race, religion, guild, shard and level options choose who sees it, and a session listed with **ALLOW NEWCOMERS** unchecked appears only to characters already invited. Only running sessions are listed, and only those of the character's own kind (newcomer or not, see below).

Invited characters can also join from the **Ring window** (`/openRingWindow`), which lists their invitations with a **Join** button once the session runs.

## Arriving

A player arrives with the usual game interface. The mission journal is not available in the Ring.

![A player in a session](/ring/session_live_player.jpg)

# Invitations

An invitation names a character and a role:

| Invitation | Who can give it | Role on entry |
| --- | --- | --- |
| Edit (`sps_edit_invited`) | The owner of the edition session | Editor |
| Animator (`sps_anim_invited`) | The owner of the animation session | Adventure Master |
| Play (`sps_play_invited`) | The owner or an Adventure Master of the animation session, once its scenario has started | Player |

Owners and Adventure Masters invite with **INVITE** in Player Control, by character name. The owner of an animation session can also invite from a tell window, which sends the player *You've been invited to join a ring scenario. If you select the scenario at a Ring Terminal you will be able to join it directly.* An invitation from Player Control sends no message.

A character can hold one invitation per session. A second one is refused with a message saying the character is already invited; for a kicked character, unkick it instead.

Co-editors do not use the terminal: they join an edition session from the **Ring window** (`/openRingWindow`), as [Editing](/ring/session_editing#inviting-co-editors) shows.

# Who may enter

Entering an animation session goes through these checks, in this order:

1. **Newcomers stay with newcomers.** A character whose position is on the Ruins of Silan (the newbie island) is a newcomer. A session takes the newcomer state of its owner, and only characters in the same state may join it or be invited to it. The invitation is refused with *You cannot invite this player because one of you is a newcomer.*
2. **Banned accounts** (with the `:R2_BAN:` privilege) may not join, nor launch scenarios.
3. **Free trial accounts** (`:TRIAL:`) may join only the sessions of a scenario that allows free trial accounts (the `allow_free_trial` column of the scenario in the session database, off unless an operator sets it). The Ring Destinations window shows the *FREE TRIAL LIMITATIONS* box for the others.
4. **Kicked characters** stay out until they are unkicked.
5. **An invitation** is needed, or a session launched with Auto invite, which hands one out on entry.

An edition session needs an edit invitation, or to be the owner.

Accounts with a privilege in the shard unifier's `PrivilegeForSessionAccess` (`:GM:SGM:` by default) are not held back by kicks and need no invitation: they enter an edition session as editor and an animation session as player.

![The free trial box](/ring/session_box_free_trial.jpg)

![An invitation refused between a newcomer and another character](/ring/session_box_newcomer.jpg)

## Ring access

Each character has a **Ring access**: a list of content packages with a level each, written like `a1:j1:f1:` (a letter for the package, a digit for the level). It decides which islands and which creatures a character may use in a scenario. The scenario service gives every character at least its `DefaultCharRingAccess` (`a1`); a character can be granted more, and a shard operator can override it ([Session administration](/ring/session_administration#ring-access)).

Starting a scenario (an animation, or a test in the editor) that uses content above the starting character's access is refused with *This scenario cannot be started: it contains elements for which your character's knowledge of Atys is insufficient*, when the shard checks it (`MustVerifyRingAccessWhileLoadingAnimation`, off by default).

## Kicks

The owner of a session (or a privileged account) can kick a character from Player Control. The kicked player gets this box, and is removed from the session 30 seconds later if still there:

![Kicked](/ring/session_box_kicked.jpg)

The kick stays on the character's invitation: JOIN is frozen for that session, and entering is refused with *You have been kicked from this Ring session.* **UNKICK** in Player Control lifts it. The owner cannot be kicked.

# Leaving

The quit dialog (*Where do you want to go?*) of a player has:

* **Back to Game**: closes the dialog.
* **Return to Mainland**: back to where the character was on the mainland.
* **Scenario Editor**: to the character's own edition session.
* **Character Selection** and **Quit Ryzom**.

![The quit dialog of a player](/ring/session_quit_player.jpg)

For an editor, Return to Mainland reads **Leave Editor**. The owner of an animation session has no Return to Mainland: the owner ends the session, or leaves it running.

## Messages on the way back

| Message | When |
| --- | --- |
| *You have been disconnected by the server.* | The session was ended (End Scenario, Close Scenario, or by the scenario service). A box in the Ring interface and a line in the chat, then the character is sent back. |
| *You have been kicked. You must return to the mainland or leave this session, otherwise you will be disconnected in 30 seconds.* | A kick |
| *You have been disconnected. Server down or network problem.* | The scenario service went down. Shown before the teleport, and again in a box on arrival. |
| *This Ring session is closed. You are sent back to the mainland.* | The session ended while the character was on its way in. Shown on arrival. |

![The session closed on the way in](/ring/session_box_session_closed.jpg)
