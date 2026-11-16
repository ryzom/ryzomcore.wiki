---
title: Ring Editing and Co-Editing
description: The edition session of a character, starting a new scenario, saving, inviting co-editors and testing a scenario together
published: true
date: 2026-11-16T00:00:00.000Z
tags: ring
editor: markdown
dateCreated: 2026-11-16T00:00:00.000Z
---

This page follows a scenario author from character selection into the editor, through inviting a co-editor, to a test. See [Ring Session Management](/ring/session_management) for the concepts.

# Opening the editor

At character selection, select the character and click **SCENARIO EDITOR**. The editor needs the full game data; without a complete patch the client says so and stays at character selection.

![Character selection](/ring/session_charsel.jpg)

A character that never edited before goes straight into a new edition session. A character that already has one gets a menu:

* **RESUME** opens the edition session as it was left: the same scenario, the same island.
* **NEW SCENARIO** first asks *Press OK to reset the editor and create a new scenario from scratch*. OK closes the old edition session and opens it again empty. If the old session cannot be closed, the client says *The Ring Scenario could not be closed. Please try again later.*

![The SCENARIO EDITOR menu](/ring/session_charsel_editor_menu.jpg)

![The new scenario question](/ring/session_charsel_new_scenario.jpg)

The editor can also be opened from inside the game: the quit dialog (*Where do you want to go?*) has a **Scenario Editor** entry.

Each character has exactly one edition session. RESUME and NEW SCENARIO both open that same session; NEW SCENARIO only empties it first. Save scenarios to files (below) to keep more than one.

# A new scenario

An empty scenario opens on the island choice: pick an ecosystem (Desert, Jungle, Sub Tropics, Forest, Prime Roots), an island and a season. **CREATE LOCATION** asks for the location's name, and the character arrives on the island.

![Choosing an island](/ring/session_new_scenario_island.jpg)

![Naming the location](/ring/session_new_scenario_location.jpg)

![The editor](/ring/session_editor.jpg)

The editor's **MAIN MENU** (bottom right) holds what matters for sessions: LAUNCH TEST (F8), NEW SCENARIO, LOAD SCENARIO, SAVE SCENARIO, PLAYER CONTROL and QUIT.

![The editor's main menu](/ring/session_editor_main_menu.jpg)

# Saving

There are two kinds of saving, and they do different things:

* **The session saves itself.** While the edition session is loaded, the scenario service saves it every minute in which the scenario changed. When the session has been empty for 15 minutes it hibernates: it is saved one last time and unloaded. RESUME brings it back. This save belongs to the session and is not a file the author can pick up.
* **SAVE SCENARIO writes a file** on the author's computer, in the client's `my_scenarios` folder (`ScenarioSavePath` in the client configuration), and asks before overwriting. LOAD SCENARIO and the Ring terminal list these files under *My Files*. They look for the folder as `My_scenarios`, so on a case-sensitive file system the saved files do not show there. Only files can be launched at a terminal or shared with other players.

# Inviting co-editors

The owner of an edition session can invite other characters to edit the same scenario. In **PLAYER CONTROL** (main menu), click **INVITE** and type the character's name.

![Inviting a co-editor](/ring/session_invite_coeditor.jpg)

Only the owner may invite into an edition session. If the name is wrong, or the character is already invited, a message says so; a kicked character has to be unkicked in the same list. The invited player gets no message in the game, so tell them.

The co-editor enters through the **Ring window**, the Ring web pages shown in the game. It has no key by default: give the *Show/Hide* action for the *Ring* window a key in the Keys window, or type `/openRingWindow` in the chat. The page lists the character's own sessions and, under *Your invitations*, the edition session with a **Join** button. The session has to be running: one that has not started shows *waiting for start*, and one that went to sleep (nobody in it for 15 minutes) is not listed. So the owner opens the editor first.

![The Ring window with an invitation](/ring/session_ring_web_invitation.jpg)

After JOIN the co-editor is teleported into the owner's session and edits the same scenario.

![The co-editor in the owner's session](/ring/session_coeditor_in_session.jpg)

## How co-editing works

The scenario lives on the scenario service, as one tree per edition session. When an editor changes something (sets a property, adds or removes an element, moves it), the change goes to the server. The server applies it, tells the editor who made it that it was accepted, and sends it to every other editor in the session. A change the server refuses is not applied anywhere. There is no limit on the number of editors.

Some things to know when editing together:

* Editors are invisible to each other in the world. PLAYER CONTROL shows who is in the session.
* Changes to the same list (two editors adding or removing elements in the same group at the same moment) can conflict, because list entries are addressed by their position. Agree who works on what.
* When another editor changes the shape of the scenario, the undo and redo steps that the change would invalidate are dropped.
* The scenario's size limits apply to the whole session: by default 100 NPCs and 100 objects per act (`MaxNpcs`, `MaxStaticObjects` on the scenario service), and up to 10 acts after the permanent act. Over the limit, LAUNCH TEST refuses with *There are too many objects in the scenario, please remove some.*

# Testing

**LAUNCH TEST** (F8, the clapperboard in the toolbar) uploads the scenario and starts it on the session's AI instance. Every editor in the session enters the test. If two editors start a test at the same moment, the first upload starts and everyone enters that test.

A test always starts in **Adventure Master mode**: the AM toolbar at the bottom left and the AM view, as in a live mastered session ([Animation sessions](/ring/session_animation#playing-adventure-master) lists the tools). The bottom-left button *Go to test mode* switches to playing the test as a player; *Go to Adventure Master mode* switches back.

![A test in Adventure Master mode](/ring/session_test_am_mode.jpg)

**Return to edit mode** (F8 again, or STOP TEST in the main menu) stops the test for everyone and brings the editors back to the editor, with the act that was running kept as the starting act.

![The main menu during a test](/ring/session_test_main_menu.jpg)

A test left running in an empty edition session stops by itself after 5 minutes.

# Putting the scenario online

From a test in Adventure Master mode, the **R** button at the top (*Put this scenario online, making it accessible to players from a Ring Terminal*) opens the listing options of a live session. **Launch** starts an animation session linked to this edition session. [Animation sessions](/ring/session_animation#going-live-from-the-editor) continues from there.

# Leaving

The quit dialog of an editor offers **Back to Editor** (*Back to Game* during a test), **Leave Editor** (back to the mainland), **Character Selection** and **Quit Ryzom**. The edition session stays where it is: it hibernates once everyone has left.

![The quit dialog of an editor](/ring/session_quit_editor.jpg)
