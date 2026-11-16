---
title: Ring Animation Sessions
description: Launching a scenario at a Ring terminal or from the editor, the listing options, playing Adventure Master, masterless scenarios, and ending a session
published: true
date: 2026-11-16T00:00:00.000Z
tags: ring
editor: markdown
dateCreated: 2026-11-16T00:00:00.000Z
---

An animation session is a scenario played by others. Its owner launches it in one of two ways: from a scenario file at a Ring terminal, or from the editor while testing. See [Ring Session Management](/ring/session_management) for the concepts and [Joining sessions](/ring/session_joining) for the players' side.

# Launching at a Ring terminal

Ring terminals are placed in the world by the level design; the Ruins of Silan has one. Select the terminal and choose **Enter the Ring** from its context menu. The terminal has to be selected and close by.

![A Ring terminal](/ring/session_terminal.jpg)

![Its context menu](/ring/session_terminal_menu.jpg)

The **Ring Destinations** window opens with the sessions the character can join ([Joining sessions](/ring/session_joining#the-ring-destinations-window)). **NEW DESTINATION** at the bottom left opens the **Load Scenario** window:

* **Nevrax Examples**: the example scenarios that come with the game.
* **Pioneer Scenarios**: scenarios provided by other players and support, not vetted.
* **My Files**: the files in the `My_scenarios` folder, where SAVE SCENARIO writes them (as `my_scenarios`: on a case-sensitive file system the two names are different folders), with the editor's autosaves in their own group.
* **Old scenarios**: `.r2` files left directly in the client folder.

![The Load Scenario window](/ring/session_load_scenario_tree.jpg)

Selecting a file shows what its header says: title, author, description, control (Mastered or Masterless), difficulty and language. **OK** goes on to the listing options.

![A scenario selected](/ring/session_load_scenario.jpg)

A character on the Ruins of Silan counts as a newcomer. A newcomer skips the listing options: OK launches the scenario at once. A free trial newcomer sees only the scenarios made for newcomers.

## Listing options

The **Listing Options** window decides how the session is listed and who sees it. The upper part comes from the scenario file:

| Field | What it is |
| --- | --- |
| Scenario file name | The file being launched (*Scenario name* when going live from the editor) |
| Control | *Mastered* or *Masterless*, from the file. Mastered launches the owner as Adventure Master, masterless as a player. |
| Difficulty | The scenario's level, from Novice to Master |
| Language | The scenario's language |
| Type | The scenario's type: Roleplay becomes *Story Telling*, Combat becomes *Hack & Slash* |
| Description | The text shown in the Ring Destinations list, editable here (up to 255 bytes) |

The lower part is the owner's choice:

| Field | What it does |
| --- | --- |
| ALLOW NEWCOMERS | When unchecked, the session is listed only for characters that already hold an invitation, and the options below are hidden |
| Auto invite | The session is public: a character who joins gets an invitation on the spot. Without it, only invited characters can enter. |
| Race, Religion, Non-guild players, Shards, Combat level | Which characters see the session in their Ring Destinations list: their people, their allegiance, whether they are outside the owner's guild, their home shard, their level |
| INVITE YOUR TEAM | Shown on the mainland to a character in a team: invites the team members right after the launch. The shard unifier accepts play invitations only once the scenario has started, so these are refused; invite the team from Player Control once the scenario runs. |

![Listing options at a terminal](/ring/session_listing_options.jpg)

**Launch** puts the owner's edition session to sleep (and ends any other animation session the owner still has open), schedules the animation session, starts it on a Ring shard, invites the owner and teleports the owner there. The owner's client then sends the scenario, and it starts. **BACK** returns to the Load Scenario window; **CANCEL** to the Ring Destinations window.

The launch can be refused:

| Message | Why |
| --- | --- |
| *You have been banned. You have lost the ability to launch a scenario.* | The account has the `:R2_BAN:` privilege |
| The *FREE TRIAL LIMITATIONS* box, or *This scenario is not enabled for free trial accounts: your character cannot start it.* | A free trial character on the Ruins of Silan may start only Nevrax scenarios marked open to trial accounts. The client checks this first and shows the box; the scenario service checks it again. |
| *This scenario cannot be started: it contains elements for which your character's knowledge of Atys is insufficient.* | The scenario uses islands or creatures above the owner's Ring access. Checked only when the shard enables it (`MustVerifyRingAccessWhileLoadingAnimation`) |
| *Can not start scenario because your scenario contains too many entities* | Over the scenario service's limit of NPCs and objects in an act |
| *An error occurred when you tried to launch your scenario.* | Any other refusal along the way |

# Going live from the editor

While testing a scenario in Adventure Master mode ([Editing](/ring/session_editing#testing)), the **R** button at the top opens the same Listing Options, under the title of the scenario being edited. **Launch** starts an animation session **linked** to the edition session:

* It runs on the edition session's AI instance, with the scenario already loaded, so it starts right away.
* The owner enters it as Adventure Master, or as a player when the scenario is masterless.
* The edition session stays awake while the live session has players, and its owner returns to the editor when the live session ends.

![Listing options when going live](/ring/session_go_live_listing.jpg)

# Playing Adventure Master

In a mastered session the owner is the Adventure Master (AM): invisible to the players, invulnerable, and in control of the scenario.

![The Adventure Master view](/ring/session_live_am.jpg)

At the top left, **Teleport** (Ctrl+T) and **End Scenario** (*Stop this scenario. All present players will be kicked.*). At the top right, **Listing Options**, which changes the listing of the running session (its button reads *Apply* there), and **Player Control**.

The AM toolbar at the bottom left always has:

* **Scenario acts**: starts another act of the scenario, after a confirmation. An act change takes a few seconds, and a change of location teleports everyone.
* **Triggers**: fires the triggers the author made for the AM.
* **Change weather**.

More buttons appear for the selection:

* With an NPC or creature selected: **Speak** / **Stop speak** (speak as that NPC, up to 8 at a time), **Control** / **Stop Control** (move and act as that NPC, one at a time), **Add HP**, **Heal group**, **Kill**, **Kill group**, **Despawn**.
* With a player selected: **Adventure Master Gift**, to give the player items.

**Player Control** (*Players tracking*) lists the characters of the session with their guild, people, shard and level, and has **INVITE**, **TELL**, **KICK**, **UNKICK** and **Teleport to**. A kicked player is told to leave and is removed from the session 30 seconds later, and cannot join again until unkicked. The owner cannot be kicked.

![The Adventure Master with a player in the session](/ring/session_live_am_with_player.jpg)

A test in the editor gives the same view and tools, plus *Go to test mode*.

# Masterless scenarios

In a masterless session the owner plays like everyone else. A small window gives the owner **End Scenario**, **Listing Options** and **Player Control**.

![The owner of a masterless session](/ring/session_masterless_owner.jpg)

# Ending a session

**End Scenario** asks *Do you want to stop this Ring session?* OK closes the session: every character in it is sent back to where they came from, with the message *You have been disconnected by the server.* The owner of a session that was put online from the editor goes back to the editor; the owner of a terminal session goes back to the mainland.

![Ending a session](/ring/session_end_scenario.jpg)

An owner who leaves without ending the session (for character selection or by quitting) leaves it running, and the players can go on. At character selection, that character then shows *The Ring Scenario that this character launched was left running* with two buttons:

* **Resume Scenario** goes back into the session.
* **Close Scenario** ends it, after a confirmation: *The players who are still in it are sent back to the mainland, and the scenario cannot be resumed.*

![A scenario left running](/ring/session_charsel_left_running.jpg)

![Closing it from character selection](/ring/session_charsel_close_scenario.jpg)

A session with nobody in it for 15 minutes is closed by the scenario service.

The shard unifier keeps a **session log** for each animation session: created when the scenario starts, with the scenario, and completed when the session ends, with the participants, the Ring points earned and the time taken. The Ring points go to the scenario's author, and to the Adventure Master or, for a masterless scenario, to its owner.
