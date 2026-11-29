---
title: Material Editor Control Endpoint
description: The control endpoint of the NeL Material Editor (--ctrl-listen) and how nel_mcp drives it for an agent or a test script; starting, trust, states, events and methods.
published: true
date: 2026-11-30T00:00:00.000Z
tags: 
editor: markdown
dateCreated: 2026-11-30T00:00:00.000Z
---

A test of the NeL Material Editor means opening models, selecting materials, changing parameters, looking at the view and the panels, answering the dialogs and saving. The **control endpoint** lets a program do that with the access a user has, plus the inspection a developer needs: the state of the editor, its log, its events, the parameters of every material, the widget tree, pictures of the view and of the window. It is the control endpoint of NeL that the game client has (see [Client Control Endpoint](client_control)), and **nel_mcp** serves it to an agent such as Claude Code, or to any script that speaks JSON-RPC on stdin and stdout.

Nothing goes through the window system: the input goes to the editor's own widgets as Qt events, and the pictures come from the frame the view renders and from the widgets themselves. So it works while the window is covered or does not have the focus, without any window shown, and several editors can run side by side, each addressed by name.

How to use the editor is on [NeL Material Editor](/graphics/material_editor), how it is built on [NeL Material Editor: Design](/drafts/material_editor_design).

# Starting the editor with it

```
nl_material_editor --ctrl-listen
nl_material_editor --ctrl-listen=mtled_b --root C:/ryzomcore
nl_material_editor --offscreen --root=C:/ryzomcore --settings=C:/ryzomcore/test/material_editor.ini --ctrl-listen=mtled_test --ctrl-trusted
```

`--ctrl-listen` alone listens under the name `nl_material_editor`, `--ctrl-listen=<name>` under a name of its own (letters, digits, `_`, `-` and `.`, 64 at most), so that several editors run at once. The name comes with `=` only: the argument after the option is the file or folder to open. A name that is in use, or an endpoint that cannot start, stops the editor with the reason, with exit code 1, on its standard error and in its record: the editor never runs without the endpoint it was asked for. The option does not go with `--script`, `--probe` or `--write-icon`.

The endpoint exists in every build of the editor, as it is a development tool; without `--ctrl-listen` nothing of it is created. It uses the transport and the registry of the client: a local pipe of the user, and a record in `%LOCALAPPDATA%\nel\ctrl` on Windows, `$XDG_RUNTIME_DIR/nel.ctrl` elsewhere, of the kind `nl_material_editor`, with the program, the project and the log. There is no network port.

In the quick start, type `nl_material_editor --ctrl-listen` in the tools terminal (**cmd_tools.bat**, see [Quick Start for Windows](quickstart_windows)): the editor opens on the project and is one more instance for the nel_mcp that the quick start registers in `.mcp.json` (`_client_mcp.bat`).

## Without a window on the screen

`--offscreen` runs the real window on Qt's offscreen platform, and the view draws into a native window that is never shown (on Windows; elsewhere the view says that it has no window to draw into, and pictures of the view are refused with that reason). Nothing appears on the desktop. `--settings <ini>` keeps the settings of such a run out of the user's store; the log and the caches go to the per-user NeL application directory, as for every run of the editor. What the window would start outside itself, the file manager of Show in Folder, is not started for input of the endpoint nor in a run with `--offscreen`: the status bar, the log and the event `program_not_started` say so.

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
| `loading` | A model is probed or loaded; the state gives its path and the stage. |
| `dialog` | A modal dialog is open; the state gives its title. |
| `no_project` | No project root was found: the window offers nothing to browse. |
| `quitting` | The editor closes. |

`get_events` (`ctrl.events`, a long poll with `wait_ms`) gives `load_started`, `load_progress`, `document_opened`, `document_failed`, `document_activated`, `document_closed`, `document_saved` (with the NeL sidecar of the model), `document_reloaded`, `rebuild_failed`, `dirty_changed`, `undo_changed`, `material_changed`, `materials_changed`, `disk_changed`, `selection_changed`, `dialog_opened`, `popup_opened`, `dialog_closed`, `error_shown`, `error_cleared`, `status` (the passing message of the status bar), `project_changed`, `program_not_started`, `exit`, `exit_refused`, and the endpoint's own `state`. Paths in the states, the events and the answers are relative to the graphics folder.

# Methods

`list_methods` (`ctrl.methods`) lists the methods with their descriptions and argument schemas, and marks the privileged ones. Besides the endpoint's own (`ctrl.identity`, `ctrl.state`, `ctrl.wait_state`, `ctrl.log`, `ctrl.events`, `ctrl.methods`, `ctrl.lease`, `ctrl.commands`, `ctrl.run_command`), the editor has six groups:

| Group | Methods |
|---|---|
| `app` | `info` (version, build, Qt, endpoint, trust, view), `state` (project, documents, shown model, selection, busy, dirty models, error, status line, dialog), `settings`, `window_size`, `dismiss_error`, `quit` (refused with the list of unsaved models), `quit_discarding` |
| `project` | `info` (root, graphics folder, the texture folders of `nel.cfg`), `list` (the folders and models of a folder, with their state), `search` (models by name pattern, in slices), `texture_folders`, `browse` (selects a folder in Browse) |
| `doc` | `list`, `open` (answers when the model is loaded or failed, with the messages, or after `timeout_ms`), `close` (a model without unsaved edits), `activate`, `save`, `save_all`, `revert`, `resolve_disk_change` (reload or overwrite), `check_disk`, `undo`, `redo`, `undo_stack` (the entries, the index, the clean index), `capabilities` (what the model allows, with the reasons) |
| `material` | `tree` (ids, names, kinds, Multi/Sub-Object slots, problems), `select`, `get` (every parameter by its name in the catalogue: the value, whether it is enabled now or why not, the range, the items; the texture slots), `set` (several values in one undo step, refused as the panel refuses them), `preset`, `shader`, `texture` (a file, none, the kind, the files of a multi bitmap), `rename`, `tracks`, `set_track`, `convert`, `sub_material_enabled`, `built` (the NeL material the view shows) |
| `view` | `screenshot` (the frame of the driver, at the size of the view, or at another size with `--offscreen`), `state` (with the whole lighting), `camera`, `set_camera`, `frame`, `history`, `orbit`, `pan`, `dolly`, `zoom` (through the view's own input), `pick`, `click`, `lighting`, `texture_set`, `animation`, `highlight` |
| `ui` | `tree` (the widgets with ids, values, enabled state and tooltips; the controls of the Material panel with their parameter and the id of their control in the script), `panel_controls`, `grab` (the window with the frame of the view in its place, a panel, a dialog), `sample`, `dialogs`, `rollout`; the input `click`, `type`, `spinner_drag`, `choose`, `key`, `action`, `menu`; `texture_dialog` and `texture_dialog_do`, `color_dialog` and `color_dialog_do` (the Select Texture and Colour Selector dialogs) |

**view.lighting** sets up the lighting of a picture in one call, as the Lighting panel would: `reset`, `preset` (`neutral`, `day`, `dusk`, `night`, `flat`), `ambient`, `lights_per_model`, `sets` (`{"view": true, "file": false}`: every light of a set on or off) and `lights` (a list of `{"id": ..., "enabled", "diffuse", "ambient", "specular", "azimuth", "elevation", "distance"}`; the ids are `view.key`, `view.fill`, `scene.sun`, `scene.fill`, `scene.back` and `file.<n>`, and a light of the file keeps the place the file gives it), applied in that order, then `background`. Every argument is checked before anything is applied. The answer is `view.state`, whose `lighting` gives the ambient, the lights per model, the matching preset (or `custom`), the state of each set, the sun, and for each light its id, set, name, kind, switch, role, colours, place, attenuation, light group, lightmap data, where the last frame placed it and the models it had in reach and lit. The lighting itself is described under Lighting of the view on [NeL Material Editor: Design](/drafts/material_editor_design).

Every method checks its arguments against its schema first (the names it has, their types, the bounds of every number, the length of texts and lists) and refuses with what the argument must be. The methods that change something take the **lease** of the endpoint: one connection drives the editor at a time, the others can still read.

The endpoint is served from a timer of the Qt event loop on the GUI thread, also while a dialog runs its own loop; the state, the log and the events are answered on the channel's thread while the GUI thread is busy. A method never waits on the GUI thread: a load is a call that answers later (`doc.open` with its `timeout_ms`), and input for the widgets is delivered from the event loop after the call, so a dialog it opens runs outside the endpoint and the call answers with that dialog. While a modal dialog is open, the methods that act as the window would are refused with its title, as the window behind it takes no input; the methods that read and those that answer dialogs run.

The ui input goes through Qt events on the editor's own widgets, as a user's mouse and keyboard: a control in a closed rollout, a disabled one (with its tooltip), one behind a modal dialog or one covered at the point is refused with the reason; a control in a scroll area is scrolled to first. A drag is pressed, moved and released in one call, so nothing is left held, and input whose caller went away before it was delivered is dropped. Pictures come as PNG or JPEG data in the answer.

# Trust

What the editor shows, material and texture names, paths and messages among it, comes from the files of the graphics folder. Whether that content is trusted is a property of the editor, and whoever starts it says it on the command line:

```
nl_material_editor --root C:/ryzomcore --ctrl-listen=mtled --ctrl-trusted
```

`--ctrl-trusted` takes no value (a value stops the editor), goes only with `--ctrl-listen`, and needs the project on the command line, `--root` or `--graphics`. Nothing else sets it: not the settings, a variable or a method, nor `launch` of nel_mcp; a program entry of the profile of nel_mcp makes its editors trusted with `--ctrl-trusted` in its `args`.

An editor started without it refuses its privileged methods with the reason. They are those that write the model files or drop unsaved work, and those that reach every control of the window, Save and the question on closing among them:

* `doc.save`, `doc.save_all`, `doc.revert`, `doc.resolve_disk_change`, `app.quit_discarding`;
* the ui input: `ui.click`, `ui.type`, `ui.spinner_drag`, `ui.choose`, `ui.key`, `ui.action`, `ui.menu`, `ui.texture_dialog_do`, `ui.color_dialog_do`;
* `ctrl.run_command`.

Everything else works on an untrusted editor: it looks at everything (the state, the parameters, the pictures, the widget tree), opens and closes models, and edits in memory through the methods (`material.*`, undo and redo), which no file sees until a trusted session or the user saves. The settings store is written as the window always writes it (the layout, the last folder, the view options). nel_mcp frames everything it returns about an untrusted editor as content, as it does for an untrusted client (see [Client Control Endpoint](client_control)).
