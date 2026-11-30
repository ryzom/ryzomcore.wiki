---
title: Material Editor Control Endpoint
description: The control endpoint of the NeL Material Editor (--ctrl-listen) and how nel_mcp drives it for an agent or a test script; starting, trust, states, events and methods.
published: true
date: 2026-11-30T00:00:00.000Z
tags: 
editor: markdown
dateCreated: 2026-11-30T00:00:00.000Z
---

A test of the NeL Material Editor means opening a scene, selecting nodes and materials, assigning materials, changing parameters, looking at the view and the panels, answering the dialogs and saving. The **control endpoint** lets a program do that with the access a user has, plus the inspection a developer needs: the state of the editor, its log, its events, the node tree of the scene, the parameters of every material, the widget tree, pictures of the view and of the window. It is the control endpoint of NeL that the game client has (see [Client Control Endpoint](client_control)), and **nel_mcp** serves it to an agent such as Claude Code, or to any script that speaks JSON-RPC on stdin and stdout.

Nothing goes through the window system: the input goes to the editor's own widgets as Qt events, and the pictures come from the frame the view renders and from the widgets themselves. So it works while the window is covered or does not have the focus, without any window shown, and several editors can run side by side, each addressed by name.

How to use the editor is on [NeL Material Editor](/graphics/material_editor), how it is built on [NeL Material Editor: Design](/drafts/material_editor_design).

# Starting the editor with it

```
nl_material_editor --ctrl-listen
nl_material_editor --ctrl-listen=mtled_b --root C:/ryzomcore
nl_material_editor --offscreen --root=C:/ryzomcore --settings=C:/ryzomcore/test/material_editor.ini --ctrl-listen=mtled_test --ctrl-trusted
```

`--ctrl-listen` alone listens under the name `nl_material_editor`, `--ctrl-listen=<name>` under a name of its own (letters, digits, `_`, `-` and `.`, 64 at most), so that several editors run at once. The name comes with `=` only: the argument after the option is the file to open. A name that is in use, or an endpoint that cannot start, stops the editor with the reason, with exit code 1, on its standard error and in its record: the editor never runs without the endpoint it was asked for. The option does not go with `--script`, `--probe` or `--write-icon`.

The endpoint exists in every build of the editor, as it is a development tool; without `--ctrl-listen` nothing of it is created. It uses the transport and the registry of the client: a local pipe of the user, and a record in `%LOCALAPPDATA%\nel\ctrl` on Windows, `$XDG_RUNTIME_DIR/nel.ctrl` elsewhere, of the kind `nl_material_editor`, with the program, the project and the log. `NEL_CTRL_REGISTRY`, an absolute folder, replaces that folder for a run that must not meet the user's running clients and editors, as the tests do; the programs it starts inherit it. There is no network port.

In the quick start, type `nl_material_editor --ctrl-listen` in the tools terminal (**cmd_tools.bat**, see [Quick Start for Windows](quickstart_windows)): the editor opens without a scene and is one more instance for the nel_mcp that the quick start registers in `.mcp.json` (`_client_mcp.bat`). `doc.open` opens a file in it, and the project follows the file opened, as for File > Open.

The project of the editor is that of the file opened: the nearest folder above it that holds `.nel`, its models in `<root>/graphics`; a file of another project switches the editor to that project before it loads, and a file in no project is refused with the reason. `--root` or `--graphics` on the command line state one project for the whole run instead, for a layout without `.nel`: a file outside its graphics folder is refused. They are also the bound of a trusted endpoint (see Trust).

## Without a window on the screen

`--offscreen` runs the real window on Qt's offscreen platform, and the view draws into a native window that is never shown (on Windows; elsewhere the view says that it has no window to draw into, and pictures of the view are refused with that reason). Nothing appears on the desktop. `--settings <ini>` keeps the settings of such a run out of the user's store, and `NL_MTLED_USER_DIR`, an absolute folder in its environment, puts its log, its caches and its settings in a folder of their own (see Where the editor keeps its files on [NeL Material Editor](/graphics/material_editor)); without it they go to the user's local NeL folder, as for every run of the editor. What the window would start outside itself, the file manager of Show in Folder, is not started for input of the endpoint nor in a run with `--offscreen`: the status bar, the log and the event `program_not_started` say so.

# Setting up nel_mcp

nel_mcp serves every endpoint of the user, clients and editors alike: `list_instances`, `get_state`, `wait_for_state`, `get_log`, `get_events`, `list_methods`, `call_method`, `list_commands`, `run_command` and `kill_instance` work on an editor as on a client (see [Client Control Endpoint](client_control)); `login` is for clients. Pictures come back as images.

To let nel_mcp start editors itself, give it a profile with a program entry; `launch` adds `--ctrl-listen=<name>` and waits until the endpoint answers. Editors started for automated work run with `--offscreen` and a settings file of their own:

```json
{
 "programs": {
  "material_editor": {
   "program": "<root>/build_win32/tools/bin/Release/nl_material_editor.exe",
   "cwd": "<root>",
   "args": ["--offscreen", "--root=<root>", "--settings=<a file of your choice>"],
   "env": { "PATH": "<tools bin>;<externals qt5 bin>;<externals assimp, freetype, giflib, libjpeg, libpng, zlib bin>;${PATH}",
            "QT_PLUGIN_PATH": "<externals>/qt5/plugins" }
  }
 }
}
```

`<root>` is the project root, `<tools bin>` the folder of the editor, and the other folders those of the 3rd party libraries the editor loads. This entry starts an editor whose content is not trusted. A trusted one has `--ctrl-trusted` in its `args`, with `--root` there (see Trust).

# State and events

`get_state` and `wait_for_state` (the endpoint's `ctrl.state` and `ctrl.wait_state`) know these states:

| State | When |
|---|---|
| `starting` | The editor starts. |
| `ready` | The window takes input. |
| `loading` | A file is probed or loaded; the state gives its path and the stage. |
| `dialog` | A modal dialog is open; the state gives its title. |
| `no_project` | The project the command line states (`--root`, `--graphics`) cannot be used: no file opens. Without them the project follows each file opened, and the editor starts `ready` without a scene. |
| `quitting` | The editor closes. |

`get_events` (`ctrl.events`, a long poll with `wait_ms`) gives `load_started`, `load_progress`, `document_opened` (the scene), `document_failed`, `document_activated`, `document_closed`, `document_saved` (with the NeL sidecar of the model), `document_reloaded`, `rebuild_failed`, `dirty_changed`, `undo_changed`, `material_changed`, `materials_changed`, `disk_changed`, `lightmaps_finished` (the end of a lightmap calculation of the shown model: done or failed), `selection_changed`, `node_selection_changed`, `current_material_changed`, `assignment_changed`, `dialog_opened`, `popup_opened`, `dialog_closed`, `error_shown`, `error_cleared`, `status` (the passing message of the status bar), `project_changed` (the project of the file opened: its root, its graphics folder, whether the command line states it), `program_not_started`, `exit`, `exit_refused`, and the endpoint's own `state`. Paths in the states, the events and the answers are relative to the graphics folder of the project in use.

# Methods

`list_methods` (`ctrl.methods`) lists the methods with their descriptions and argument schemas, and marks the privileged ones. Besides the endpoint's own (`ctrl.identity`, `ctrl.state`, `ctrl.wait_state`, `ctrl.log`, `ctrl.events`, `ctrl.methods`, `ctrl.lease`, `ctrl.commands`, `ctrl.run_command`), the editor has seven groups:

| Group | Methods |
|---|---|
| `app` | `info` (version, build, Qt, endpoint, trust, view; the executable and the log file for a trusted caller), `state` (the project in use and whether it follows the file opened; the scene: its path, `loading` with its stage, `open`, or `failed` with the reason, its kind, unsaved edits, read-only reason, whether its file changed on disk with `overwrite_consequence` and `overwrite_without_copy`, materials and nodes; the selected nodes, the current and the edited material, busy, error, status line, dialog), `settings` (the store for a trusted caller; the driver, the theme, the view, the recent files, the last folder of File > Open and the one it starts in now, the last folder of Select Texture; for an untrusted caller only the files and folders of the graphics folder of the project in use, relative to it), `window_size`, `dismiss_error`, `quit` (refused while the scene has unsaved edits), `quit_discarding` |
| `project` | `info` (the project in use: root, graphics folder, whether the command line states it, the file it was found from, the texture folders of `nel.cfg`; null before a file is opened), `list` (the folders and models of a folder of its graphics folder, the scene's state among them), `search` (models by name pattern, in slices), `texture_folders` (the folders of the Select Texture dialog in its groups: the projects of the build workspace with their marks, the texture search paths of `nel.cfg`, the folder of the model; the workspace read, and what was not understood) |
| `doc` | `open` (a file, absolute or relative to the graphics folder of the project in use, in place of the scene, as File > Open: its project found from it; refused while the scene has unsaved edits unless `discard`; never a dialog; answers when it is shown or failed, with the messages, or after `timeout_ms`), `close` (the scene, as Close Scene; refused with unsaved edits unless `discard`), `save`, `revert` (refused while the scene has unsaved edits unless `discard`), `resolve_disk_change` (reload, refused with unsaved edits unless `discard`, or overwrite, whose answer says what it did to the version on disk, `overwrite_consequence` as `check_disk` said it before), `check_disk` (also whether a file read-only at its load can be written now; for a file that changed on disk, `overwrite_consequence`, what an overwrite would do to the version on disk now, and `overwrite_without_copy`, whether it would replace it without a copy, which the bar shows), `undo`, `redo`, `undo_stack` (the entries, the index, the clean index), `capabilities` (what the model allows, with the reasons), `storage` (where a glTF keeps its NeL data, as the selector of the Material panel: one undo step). One scene is open at a time: `app.state` gives it. |
| `material` | `tree` (ids, names, kinds, Multi/Sub-Object slots, problems), `list` (every material of the file, as the Materials panel lists it, with its uses, whether it takes edits and why not, and whether it is current), `select`, `get` (every parameter by its name in the catalogue: the value, whether it is enabled now or why not, the range, the items; the texture slots; the problems), `set` (several values in one undo step, refused as the panel refuses them), `preset`, `shader`, `texture` (a file, none, the kind, the files of a multi bitmap), `rename`, `tracks`, `set_track`, `convert`, `sub_material_enabled`, `built` (the NeL material the view shows), `assign` (a material by id or name, or `none`, to nodes, else the selected ones, or to one `primitive` of a model read through assimp, by its index in the node as `scene.nodes` gives it, from 0; one undo step; `check` answers per node whether it would be allowed and why not) |
| `scene` | `nodes` (the node tree: kind, class, whether the file hides it, what the NeL export makes of it and, as `problem`, why a node with meshes gives no shape, the material or the materials of its primitives (each with its index in the node, from 0, and `file_mesh` and `file_primitive`, the indices of the file itself; the window and its undo texts count the primitives of a node from 1), its shapes, whether it takes a material and why not; paged with `offset` and `limit`, filtered by name, kind or parent; the top level, the selection and the current material), `select` (nodes and the current material, as the Scene panel and the view select them; the view flashes the nodes) |
| `view` | `screenshot` (the frame of the driver, at the size of the view, or at another size with `--offscreen`), `state` (with the whole lighting and the state of the lightmaps), `camera`, `set_camera`, `frame`, `history`, `orbit`, `pan`, `dolly`, `zoom` (through the view's own input), `pick` (the material, and the node and material index there), `pick_node` (the node under a point; `select` selects it as a click does), `click`, `lighting`, `texture_set`, `animation`, `highlight`, `highlight_nodes` (flashes nodes, else the selected ones), `visibility` (shows or hides nodes in the view without building anything again), `grid` (the grid in the plane z = 0) |
| `ui` | `tree` (the widgets with ids, values, enabled state and tooltips; the controls of the Material panel with their parameter and the id of their control in the script), `panel_controls`, `grab` (the window with the frame of the view in its place, a panel, a dialog), `sample`, `dialogs`, `rollout` (opens or closes a rollout of the Material panel for this run, without input to the window: the state kept for the next start stays the user's); the input `click`, `type`, `spinner_drag`, `choose`, `key`, `action`, `menu`; `texture_dialog` and `texture_dialog_do`, `color_dialog` and `color_dialog_do` (the Select Texture dialog with its groups and rows, and the Color Selector) |

**view.lighting** sets up the lighting of a picture in one call, as the Lighting panel would: `reset`, `preset` (`neutral`, `day`, `dusk`, `night`, `flat`), `ambient`, `lights_per_model`, `sets` (`{"view": true, "file": false}`: every light of a set on or off) and `lights` (a list of `{"id": ..., "enabled", "diffuse", "ambient", "specular", "azimuth", "elevation", "distance", "attenuation"}`; the ids are `view.key`, `view.fill`, `view.camera`, `scene.sun`, `scene.fill`, `scene.back` and `file.<n>`; a light of the file keeps the place the file gives it, and the camera light takes `attenuation`, its begin and end in metres, instead of a place), applied in that order, then `lightmaps` (the switch) and `layers` (a list of `{"id": ..., "enabled", "color"}` of the shown model's lightmap layers, none of which calculates again), and `background`. Every argument is checked before anything is applied. The answer is `view.state`, whose `lighting` gives the ambient, the lights per model, the matching preset (or `custom`), the state of each set, the sun, and for each light its id, set, name, kind, switch, role, colours, place, attenuation, light group, lightmap data, where the last frame placed it, the models it had in reach and lit, and what it does with Lightmaps on; `lightmaps` gives the switch, the state of the calculation (`off`, `no_model`, `unavailable` with the reason, `waiting`, `collecting`, `preparing`, `calculating` with the receivers done of all, `done`, `failed` with the reason), the layers and, in `receiver_notes`, the receivers it did not lightmap or whose calculation failed, with the reason. The lighting itself is described under Lighting of the view on [NeL Material Editor: Design](/drafts/material_editor_design).

Every method checks its arguments against its schema first (the names it has, their types, the bounds of every number, the length of texts and lists) and refuses with what the argument must be. The methods that change something take the **lease** of the endpoint: one connection drives the editor at a time, the others can still read.

The endpoint is served from a timer of the Qt event loop on the GUI thread, also while a dialog runs its own loop; the state, the log and the events are answered on the channel's thread while the GUI thread is busy. A method never waits on the GUI thread: a load is a call that answers later (`doc.open` with its `timeout_ms`), and input for the widgets is delivered from the event loop after the call, so a dialog it opens runs outside the endpoint and the call answers with that dialog. No other method opens a dialog or a question: `doc.open`, `doc.close`, `doc.revert` and the reload of `doc.resolve_disk_change` drop the unsaved edits of the scene when the call says `discard` and refuse otherwise; `app.quit` refuses, and `app.quit_discarding` drops them. While a modal dialog is open, the methods that act as the window would are refused with its title, as the window behind it takes no input; the methods that read and those that answer dialogs run.

The ui input goes through Qt events on the editor's own widgets, as a user's mouse and keyboard: a control in a closed rollout, a disabled one (with its tooltip), one behind a modal dialog or one covered at the point is refused with the reason; a control in a scroll area is scrolled to first. A drag is pressed, moved and released in one call, so nothing is left held, and input whose caller went away before it was delivered is dropped. Pictures come as PNG or JPEG data in the answer.

# Trust

What the editor shows, material and texture names, paths and messages among it, comes from the files of the graphics folder. Whether that content is trusted is a property of the editor, and whoever starts it says it on the command line:

```
nl_material_editor --root C:/ryzomcore --ctrl-listen=mtled --ctrl-trusted
```

`--ctrl-trusted` takes no value (a value stops the editor), goes only with `--ctrl-listen`, and needs the project on the command line, `--root` or `--graphics`, so that the folder a trusted endpoint saves into is never chosen by a file to open. Nothing else sets it: not the settings, a variable or a method, nor `launch` of nel_mcp; a program entry of the profile of nel_mcp makes its editors trusted with `--ctrl-trusted` in its `args`.

An editor started without it refuses its privileged methods with the reason. They are those that write the model files or drop unsaved work, and those that reach every control of the window, Save and the question on closing among them:

* `doc.save`, `doc.revert`, `doc.resolve_disk_change`, the `discard` of `doc.open` and `doc.close`, `app.quit_discarding`;
* the ui input: `ui.click`, `ui.type`, `ui.spinner_drag`, `ui.choose`, `ui.key`, `ui.action`, `ui.menu`, `ui.texture_dialog_do`, `ui.color_dialog_do`;
* `ctrl.run_command`.

Everything else works on an untrusted editor: it looks at the scene (the state, the parameters, the pictures, the widget tree), opens and closes a scene without unsaved edits, and edits in memory through the methods (`material.*` with `material.assign`, `scene.select`, undo and redo), which no file sees until a trusted session or the user saves. `app.info` leaves out the executable and the log, and `app.settings` the store and every recent file and folder outside the graphics folder of the project in use (the others relative to it).

An untrusted `doc.open` reads no network or device path; outside the graphics folder of the project in use it gives one answer for a file that is not there, one that is no model and one in no project; and the file it opens does not go into File > Open Recent. Without a project stated on the command line (`--root`, `--graphics`), the project follows the file opened, so an untrusted `doc.open` opens a model of any project on disk, and the answers say what lies in that project; with one stated, a file outside it is refused. `ui.rollout` opens or closes a rollout for this run only, without input to the window and without the state kept for the next start. Otherwise the settings store is written as the window writes it (its layout when it closes, the view options and the lighting a method changes). nel_mcp frames everything it returns about an untrusted editor as content, as it does for an untrusted client (see [Client Control Endpoint](client_control)).
