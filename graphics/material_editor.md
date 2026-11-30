---
title: NeL Material Editor
description: Artists' guide to the NeL Material Editor: opening a .max file or another model of a project, its scene and its materials, assigning materials to nodes, editing the NeL materials with the lights and lightmaps of the game, and saving them
published: true
date: 2026-12-01T00:00:00.000Z
tags: 
editor: markdown
dateCreated: 2026-11-30T00:00:00.000Z
---

The **NeL Material Editor** (`nl_material_editor`) edits the NeL materials of the models of a Ryzom Core project without 3ds Max. You open one file at a time, a `.max` file or another model, and the editor shows its whole scene: every node of the file in the **Scene** panel, every material of the file in the **Materials** panel, and the model drawn by the NeL engine as the game draws it. You select nodes, assign materials to them, edit a material in the rollouts of the NeL Material you know from 3ds Max, and save the file:

| Model | What a save writes |
| --- | --- |
| `.max` file | The same `.max` file, in place: the values of its NeL materials, their names, and the materials of its nodes. |
| glTF model (`.gltf`, `.glb`) | The NeL data of its materials, in the file itself or in its sidecar beside it, as you choose (see [Saving other models](#saving-other-models)); the material of each primitive, in the file. |
| Any other model the editor reads (`.3ds`, `.ase`, `.blend`, `.dae`, `.fbx`, `.lwo`, `.obj`, `.ply`, `.stl`, `.x`) | Its sidecar beside it, `<model file name>.nel.gltf`. The model file is not changed. |

The editor exports nothing and reads no export or build output: the build turns the saved files into shapes as usual. What each parameter does at export, with its default and range, is on [NeL Material Parameters](/drafts/nel_material_parameters). This page is about the tool.

# Starting the editor

The editor is built with the other tools of the quick start (see Run the tools on [Quick Start for Windows](/development/quickstart_windows)). Open the tools terminal with **cmd_tools.bat** in the project folder and type `nl_material_editor`. It opens with no scene; open a file with **File > Open**. To open a file at once, name it:

```
nl_material_editor R:\graphics\stuff\fyros\decors\constructions\fy_cn_sheriff.max
```

A path from the current folder works too. Only one file can be given. The other options:

| Option | What it does |
| --- | --- |
| `--driver opengl`, `opengl3` or `direct3d` | Uses that 3D driver for this run. |
| `--root <project folder>` | States the project for the whole run, for a layout where the files do not say it (no `.nel` folder): the nearest folder from there upward that holds `.nel`. |
| `--graphics <folder>` | States the graphics folder for the whole run, such as a bare graphics checkout without a project. |
| `--help` | Lists the options. |

Artists who do not build the code get the editor in the tools package: **redist\\all.bat** (or **redist\\nel_tools_win_x64.bat** alone) puts it, with its Qt runtime and drivers, into **redist\\nel_tools_win_x64**. Start `nl_material_editor.exe` from there. It needs nothing beside it and no configuration: its settings, its log and its caches are in your own folders (see [Where the editor keeps its files](#where-the-editor-keeps-its-files)).

## The project of a file

The editor finds the project from the file you open: the project root is the nearest folder above the file that holds a `.nel` folder, and the models of the project lie in its `graphics` folder. When you open a file of another project, the editor switches to that project, with its texture folders. It never creates a `.nel` folder.

A file in no project is refused, and the scene that is open stays: "'...' is in no project: no folder above it holds a '.nel' folder." The message goes on with the rule and what to do, in the status bar, and on the start page when no scene is open.

![The start page after a file in no project was refused: the file, the whole message with its remedy, and the Open button](/graphics/material_editor_file_in_no_project.png)

Likewise, a file of a project that lies outside its graphics folder is refused. For a layout without `.nel`, start the editor with `--root` or `--graphics`: every file of that run must then lie in that graphics folder, and a file elsewhere is refused with "is outside the graphics folder '...' that --root or --graphics state for this run".

The texture folders of a project are the `DatabaseTextureSearchPaths` of `graphics\nel.cfg`, as for the exporters. Without that file the editor says so once and finds textures only by the paths the materials store. The Select Texture dialog also lists the texture folders of the build workspace (see [The Select Texture dialog](#the-select-texture-dialog)).

## Where the editor keeps its files

| What | Where |
| --- | --- |
| The log, `nl_material_editor.log` | The NeL folder of your local application data: `%LOCALAPPDATA%\NeL` on Windows (it does not roam with your profile), `~/.local/share/NeL` on Linux, `~/Library/Application Support/NeL` on macOS. |
| The caches: the results of the loading process (`cache/probe`) and the thumbnails of Select Texture (`cache/thumbnails`) | The same folder. |
| The folder the loading processes run in, `nl_material_editor_probe` | The same folder. |
| The settings | Your settings store (on Windows, the registry). |

The log grows to 5 MB, then moves to `nl_material_editor000.log` (then `001`, and so on); those older logs are removed at the next start. At each start the caches are trimmed: their files older than 90 days go, then the oldest until the loading results take at most 64 MiB and the thumbnails 512 MiB. Only the caches' own files are touched, and the log says what went.

To keep all of these in one folder of your choice, the settings included (as `nl_material_editor.ini` there), set the environment variable `NL_MTLED_USER_DIR` to an absolute folder before you start the editor. A value that is not an absolute folder stops the start with the reason.

## On Linux

The view needs the native windows of X11. In a Wayland session with XWayland, the editor starts on X11 by itself, unless you chose the platform (`QT_QPA_PLATFORM`, or `-platform`), and the log says so. Started on the Wayland platform alone, the view says that it needs XWayland and how to start the editor with it (`QT_QPA_PLATFORM=xcb`).

## The 3D driver

**View > Driver** chooses **OpenGL**, **OpenGL 3** or **Direct3D**. The choice is kept and applies from the next start; `--driver` chooses for one run. When a driver cannot start, the view says why: choose another one.

# The window

![The NeL Material Editor with a building open: the Scene panel with the selected node and the nodes that use its material, the Materials panel with a Multi/Sub-Object group, the view with the Multi/Sub-Object panel under it, and the Material panel](/graphics/material_editor_window.png)

| Place | Panel | What it is for |
| --- | --- | --- |
| Left, top | **Scene** | Every node of the open file, in its hierarchy, with its kind and its material. Nodes are selected here and in the view. |
| Left, bottom | **Materials** | Every material of the file: the materials on nodes, each sub-material of a Multi/Sub-Object in a slot of its own, and the materials the file holds that no node uses. **Assign to Selection** gives the selected material to the selected nodes. |
| Centre | The view | The scene, drawn by NeL. Without a scene, the start page. |
| Centre, bottom | **Multi/Sub-Object** | The slots of the Multi/Sub-Object of the current material; hidden for other materials. |
| Right | **Material** | The material being edited: its name, where it is used, what is wrong with it, and the rollouts of the NeL Material. |

Edits apply at once and are undone with **Edit > Undo**; saving the file and loading it again are in the **File** menu and the toolbar. The panels are separated by splitters you can drag; their sizes are remembered, and **View > Reset Layout** puts them back. **View > Theme** chooses **System**, **Light** or **Dark**.

The toolbar has, from the left: open; undo and redo; save and revert; frame all, frame selection, the grid and the background color; the light bulb, **Lighting**, which drops down the Lighting panel; play; and the **Texture set** selector. The menus:

| Menu | Entries |
| --- | --- |
| **File** | **Open...** (Ctrl+O), **Open Recent**, **Close Scene**, **Save** (Ctrl+S), **Revert to Saved**, **Exit** |
| **Edit** | **Undo** (Ctrl+Z), **Redo** (Ctrl+Y), **Assign to Selection** (Ctrl+Shift+A), **Remove Material** |
| **View** | **Frame All**, **Frame Selection**, **Previous View**, **Next View**, **Grid**, **Highlight Selection**, **Play Animation**, **Background Color...**, **Lighting**, **Driver**, **Theme**, **Reset Layout** |
| **Help** | **About NeL Material Editor** |

The title bar names the scene with its folder, with a star when it has unsaved edits, and the project.

The status bar shows passing hints on the left: what opens, what is selected, what a drop would do, why an edit was refused. On the right it shows the state of the lightmaps when they are on, and the last error with a red light. An error stays until you press **Dismiss**; when it is long, its tooltip has the whole text. Errors also go to the editor's log, `%LOCALAPPDATA%\NeL\nl_material_editor.log`.

# Opening a scene

![The start page of the window without a scene: what to open, the Open button and the recent files](/graphics/material_editor_start_page.png)

Open a file with any of these:

- **File > Open...** (Ctrl+O, the toolbar, or **Open...** on the start page). The dialog lists the `.max` files and the models the editor reads. It starts in the folder of the scene; else in the folder you last chose a file in; else in the graphics folder of the project in use; else in the graphics folder of the project of the folder the editor was started from (so the tools terminal of the quick start, which is in the project, opens on its graphics folder); else in that folder.
- **File > Open Recent**, the most recent first; a file that is gone is listed as "(not found)". **Clear Recent Files** empties the list. The start page lists the recent files too.
- Drop a model file on the window.
- Name it on the command line.

One scene is open at a time. The file you open replaces the scene; when the scene has unsaved edits, the editor asks first: "Save the edits of *file* before closing it?" with **Save**, **Discard** and **Cancel**. **File > Close Scene** closes the scene and asks the same.

The file loads in the background, and the window stays usable meanwhile: the start page and the status bar show the stage ("Loading in a child process", then "Reading the scene and building its shapes"). When it is open, the view shows the whole scene from three quarters above, the Scene and Materials panels list its nodes and materials, and the status bar says "*file* open". What is wrong with the model as a whole is said once in the status bar, for example how many textures were not found and the first of them; the details are with each material, in the Material panel.

**Files a model names.** A model can name other files: a glTF its buffers, an OBJ its material library, other formats their parts. The editor reads them only from the folder of the model and the folders below it, or from the graphics folder of the project; a network or device path is never read. A file outside these is not read, and the messages of the load name it, for example: "'tree.gltf' names the file '...', which is not read: it lies outside the folder of the model and the graphics folder of the project ('...'), and only files in these are read". The model then opens without that file, or does not open when it cannot do without it. Keep the files of a model beside it, or in the graphics folder.

A file is first loaded by a separate process of the editor, so that a file the libraries cannot read does not take the editor down. When it does not open, the start page says why under "*file* did not open", and so does the status bar. Open it again to try again from the start: **Open Recent** still lists it.

## Read-only materials and models

A material, or the whole scene, can be read-only. The Material panel then says why in amber under the name and greys the controls, and the slot in the Materials panel gets an orange corner. For the whole scene, the tooltip of Save gives the reason too.

| Reason | What to do |
| --- | --- |
| The `.max` file is read-only on disk: "'...' is read-only on disk (not checked out?): it is opened read-only. Make it writable (check it out): the Material panel then offers Reload, which opens it for editing." | Make it writable. When the window gets the focus back, a bar offers **Reload** (see [Files changed on disk](#files-changed-on-disk)). |
| The file was last saved by a 3ds Max other than 3ds Max 9 or 3ds Max 2010: "This file was last saved by 3ds Max 3 (Scene version 0x2004), and this version of the editor edits the materials of files last saved by 3ds Max 9 or 3ds Max 2010 only. To edit them here, open the file in 3ds Max 9 or 3ds Max 2010 and save it there ..." | Save the file once from 3ds Max 9 or 2010, or edit it in 3ds Max. |
| The editor cannot write the file back exactly: "Saving '...' is not available: a save would not give this file's Scene stream back ..." | Edit the file in 3ds Max. |
| A material of another class, such as a Standard material: "A material of another class than the NeL Material, shown as the exporter builds it: it cannot be edited here." The panel adds what to do: "To edit this material here, make it a NeL Material in 3ds Max: ..." | Make it a NeL Material in 3ds Max. |
| A NeL Material saved with an old version of the NeL Material script: "A NeL Material of script version *n* is built as the Standard material it holds ..." | Open the file in 3ds Max with the current NeL Material script and save it. |
| A Multi/Sub-Object inside a Multi/Sub-Object, which the exporter builds as one material. | Change it in 3ds Max. |
| A material of a model without a name, or whose name another material of the model repeats exactly. The NeL data of a material is bound to it by its name, exactly as written (see [The sidecar](#the-sidecar)). | Give the materials names of their own in the source file and export it again. |
| The sidecar of the model, or the NeL data in a glTF file, has errors: "... has errors (see the messages): the editor does not write over it." | Repair the file, or move the sidecar away, then load the model again with **Revert to Saved**, or **Reload** on the bar that appears. |
| A lightmapped material of a glTF written by the `.max` converter. | Edit it in the `.max` file and convert it again. |
| "The file is being loaded again: it takes edits when the load is done." | Wait for the load. |

Single parameters can be greyed too, each with its reason: see [Greyed controls](#greyed-controls).

## Files changed on disk

When the window gets the focus back and when a scene opens, the editor checks whether the scene's files changed on disk, for example because 3ds Max or version control wrote them. If so, a bar at the top of the Material panel says "*file* changed on disk since it was loaded." with two buttons:

![The bar of a file changed on disk, with Reload and Overwrite](/graphics/material_editor_disk_changed.png)

- **Reload** loads the file again. The edits made here are dropped.
- **Overwrite** saves the edits made here over the file on disk. A `.max` file gets the edits applied to the file as it was loaded, so what the other program wrote is lost. What becomes of the version on disk depends on the backup, and the tooltip of **Overwrite** says which:
  - without a `.bak`: "The version on disk now is copied to the backup '*file*.max.bak' before it is replaced."
  - with a `.bak` that is not a complete file: "The backup '*file*.max.bak' is not a complete file: the version on disk now is copied there before it is replaced."
  - with a complete `.bak`, which holds an older version and is kept: "The version on disk now is replaced without a copy: the backup '*file*.max.bak' (*date*) holds an older version of the file and is kept as it is. Copy the file first to keep the version on disk now." The bar says this one too, under its first line. Copy the file yourself before you press **Overwrite** if you want to keep that version.

  Overwrite is greyed when there are no edits.

A Save in this state is refused with the same choice. A glTF model whose NeL data is kept in the file itself is not overwritten this way: reload it, then edit again.

A file that was read-only on disk when it was loaded, and has been made writable since, shows its own bar: "*file* can be written now: it was read-only on disk when it was loaded. Reload it to edit its materials." **Reload** opens it for editing.

![The bar of a file that can be written now, with Reload](/graphics/material_editor_writable_again.png)

# The Scene panel

The Scene panel lists every node of the file in its hierarchy: meshes, NeL patches, shapes, lights, cameras, helpers, bones, particle systems, targets, XRefs and NeL objects, each with the icon of its kind. Its columns:

| Column | What it shows |
| --- | --- |
| **Node** | The name of the node. A node of an imported model whose mesh has several primitives has a row for each, "Primitive 1", "Primitive 2", and so on. |
| **Material** | The material of the node, or of the primitive: "(no material)" for a node without one, "(default material)" for a primitive the importer gave its own, "*n* materials" for a node whose primitives have several. |
| The eye | Whether the view shows the node. Click it to hide or show the node: this is the editor's own view of the scene, never saved into the file. |

The tooltip of a row gives the kind and class of the node, what the NeL export makes of it, its materials, and why a node takes no material (a light, a bone, an XRef).

A node of an imported model that has meshes but gives no shape has a red light on its icon, and its tooltip and the load messages say why: its name cannot name its shape file ("The node '...' gives no shape: its name cannot name the shape file, as it holds '/', which a file name cannot hold on every system. Rename the node in the source file."), an earlier node has the same name or one that differs only by letter case, or its meshes are not ones a NeL mesh can hold (for example more texture coordinate sets than it holds). The view shows the rest of the model, but the build does not export the model until the node is fixed in the source file.

![The Scene panel with a name filter, the nodes that use the selected material in bold](/graphics/material_editor_scene_filter.png)

- **Filter by name** keeps the nodes whose name holds the text, with the nodes above them, greyed.
- **Kinds** hides kinds of nodes ("Meshes and patches", "Lights", "Bones", "Helpers" and the others; **Show All Kinds**): the children of a hidden node show under the node above it. The button says how many kinds are hidden.
- **Meshes Only** lists only the nodes that draw something, as a flat list in the order of the file.

The kinds and Meshes Only are kept for the next start. The line at the bottom counts the nodes, the rows the filters show and the selected nodes.

![A character: the lights, and the bone hierarchy folded under Bip01](/graphics/material_editor_scene_bones.png)

Bones and helpers with nothing that draws under them start folded, so that a character shows its meshes and not its skeleton. Nodes that use the material selected in the Materials panel are shown in bold on an orange background (for a sub-material, the nodes of its Multi/Sub-Object).

Select nodes with a click, Ctrl and Shift as in any list. The right-click menu has **Assign '*material*' to Selection**, **Remove Material** and **Frame Selection**, then **Hide Selected in the View**, **Show Selected in the View**, **Show All in the View**, **Unfold All** and **Fold Bones and Helpers**.

![The right-click menu of the Scene panel on a selected node: Assign 'exterieur' to Selection, Remove Material, Frame Selection, the entries that show and hide nodes in the view, and the folding](/graphics/material_editor_scene_context_menu.png)

# The view

The navigation is the one of the Zone Painter:

| Input | Action |
| --- | --- |
| Middle drag | Pan |
| Ctrl + middle drag | Pan faster |
| Shift + middle drag | Pan along one axis |
| Alt + middle drag | Orbit |
| Ctrl + Alt + middle drag | Dolly |
| Wheel | Zoom toward the point the view turns around |
| **Z** | Frame the whole scene (also **View > Frame All**) |
| **F** | Frame the selected nodes (also **View > Frame Selection**) |
| **G** | Show or hide the grid (also **View > Grid**) |
| **Shift+Z**, **Shift+Y** | Previous and next view (also in the View menu) |
| Left click | Select the node under the cursor |
| Ctrl + left click | Add the node to the selection, or take it out |

The keys work while the view has the focus: click in it first. The right button does nothing in the view.

**Selecting.** A left click on a surface selects its node and makes the material of that face current: for a node with a Multi/Sub-Object, the sub-material of the face. The Scene panel, the Materials panel and the Material panel follow, and the status bar names the node and the material. A click on nothing clears the selection. With **View > Highlight Selection** on, which is the default, the selected nodes glow orange in the view for a moment whenever the selection changes; a material selected in the Materials panel glows the same way.

![A building standing on the grid in the plane z = 0, the grid fading into the background beyond it](/graphics/material_editor_grid.png)

**The grid.** **View > Grid** (G in the view) draws a grid in the plane z = 0 under the scene, its step a power of ten that fits the size of the scene. Its lines are a little lighter than the background color (darker on a light background), every tenth line and the axes more so, and they fade into the background beyond the scene. The choice is kept.

**Animation.** **Play Animation** (toolbar and View menu) plays the animations the game plays on the model by itself, such as the moving texture of a waterfall. Without such an animation it is greyed with "The model has no animation to play".

**Texture sets.** The **Texture set** selector, 1 to 8, switches every Multi Bitmap in the view to that set, as the game switches the seasons of vegetation: set 1 shows the file of **ID 1** of the **Additionnal bitmaps** rollout, set 2 the file of ID 2, and so on; a set without a file shows ID 1, as in the game.

**Water.** The view builds the water shape from the material as you edit it: its maps, the bump and displace scales and speeds, the height factor and the pool. For the reflections, see Previewing on [Creating Water Surfaces](/landscape/water_create).

The view draws every model at its finest level of detail, and a skinned mesh in the pose it was skinned in, without its skeleton. **View > Background Color...** sets the color behind the scene; the lights are under [Lighting the view](#lighting-the-view).

# The Materials panel

The Materials panel shows every material of the file, as sample slots: a sphere drawn by NeL with the material, under a light of its own, with the name under it. A water material shows its day environment map. The line at the top has **Assign to Selection**, **Remove Material** and the count of materials.

![The Materials panel: plain materials of the nodes, and the group of a Multi/Sub-Object with its sub-materials, each with the ID of its slot](/graphics/material_editor_materials_groups.png)

The materials come in two sections:

- **On Nodes**: the materials the nodes of the scene use.
- **Not on a Node**: the materials the file holds that no node uses. In a `.max` file these are the materials of the material editor's sample slots, of the scene material library, or of an object such as a modifier; in a glTF, the materials no primitive uses. This section starts folded and stays as you leave it.

Each Multi/Sub-Object is a group of its own, with an orange bar on its left: its name and number of slots, the Multi/Sub-Object itself, then each sub-material in a slot of its own, with the **ID** of its slot on the sample. A sub-material is the same material wherever it is listed: an edit of it is an edit at every place it is used. Click the arrow or the title of a group to fold it to its title. A group of more than 40 slots, and every group of a file whose groups hold more than 400 slots in all, starts folded; selecting a material that only a folded group shows opens that group.

![The Materials panel of a large file: every Multi/Sub-Object group folded to its title](/graphics/material_editor_materials_folded.png)

The marks on a slot:

| Mark | Meaning |
| --- | --- |
| Three small stacked squares, top right | A Multi/Sub-Object. |
| An orange number, top left | The ID of the slot of a sub-material in its Multi/Sub-Object. |
| A red circle with "!", bottom left | The material has a problem, such as a texture not found (the view shows its magenta checks), or its sample cannot be drawn. The tooltip says what. |
| An orange triangle, bottom right | The material cannot be edited; the Material panel says why. |
| A dimmed sample and name | A slot of a Multi/Sub-Object that is switched off. |
| A dashed circle with three dots | The sample is still being drawn. |

![Sample slots whose samples are still being drawn](/graphics/material_editor_materials_pending.png)

The tooltip of a slot gives the name, the kind (**NeL Material**, **Standard** or **Multi/Sub-Object**), the ID of its slot, where it is used, its problem, and the reminder that it can be dragged onto a node.

Selecting a slot makes its material current: the Material panel shows it, and the Scene panel marks the nodes that use it. The selection of nodes stays as it was.

![A material of the sample slots selected under Not on a Node: the Material panel says where it is held and why it cannot be edited](/graphics/material_editor_not_on_a_node.png)

## The Multi/Sub-Object panel

When the current material is a Multi/Sub-Object, or one of its sub-materials, the **Multi/Sub-Object** panel under the view lists its slots in the order the exporter uses: a sample, the **ID** of the slot, a button with the name and kind of the sub-material, and the **On/Off** switch where the slot has one. Click a button to edit that sub-material; the Material panel then shows "(*Multi/Sub-Object*, ID *n*)" beside its name. **Number of Materials** and the switches are shown but not edited: they are changed in 3ds Max.

## Multi Bitmap textures

A texture slot that holds a NeL Multi Bitmap shows "Nel Multi Bitmap" on its map button. Clicking the button opens the **Additionnal bitmaps** rollout (spelled as in the NeL Material script) under **NeL Textures**, with the files of **ID 1** to **ID 8**:

![The NeL Textures rollout with a Multi Bitmap in Texture 1, and the Additionnal bitmaps rollout with the files of its IDs](/graphics/material_editor_multi_bitmap.png)

- **Get** chooses the file of that ID in the Select Texture dialog.
- Drop a texture file from the file manager on the field of an ID to set it.
- **View** shows the file in the file manager.
- A right click on a file gives **Clear**.

Use the **Texture set** selector of the toolbar to see each set in the view.

## Missing textures

A texture file that is not found is drawn with magenta checks in the view, and its sample gets the red mark. Its map button gets a red frame, and the tooltip says what was looked for and where. The Material panel lists the problem in plain words, for example "Texture 1 of 'Wood': 'wood.png' is not found: the material stores its name only, and no file of that name is in the 2 texture folders of graphics/nel.cfg or beside the model.", with what to do; the tooltip of the message has the full detail of the path rules. For a Multi Bitmap, the missing ID is written in red, and the tooltip of the map button says, for each missing ID, that the view shows ID 1 for that set, as the game does, or NeL's dummy texture when ID 1 is missing too.

# Assigning materials

To give a material to nodes:

1. Select the nodes, in the Scene panel or in the view. Selecting a node makes its own material current.
2. Then click the material in the Materials panel. The selection of nodes stays.
3. Press **Assign '*material*' to Selection** above the Materials panel, or use **Edit > Assign to Selection** (Ctrl+Shift+A) or the right-click menu of the Scene panel.

Select the nodes first and the material second: a node selected after the material makes its own material current again. The button and the menu entry name the material they give; when they are greyed, their tooltip says why, for example "No node is selected: select nodes in the Scene panel or in the view." **Remove Material** takes the material away from the selected nodes.

You can also drag a sample of the Materials panel onto a row of the Scene panel, or onto a surface in the view. The row, or the node under the cursor, is highlighted while the drag is over it, and the status bar says what a drop would do ("Drop to assign 'warschool' to 'Fy_bt_sheriff_ok_ascen'") or why the node cannot take it.

![A material dragged over the view: the status bar says which node a drop gives it to](/graphics/material_editor_drag_over_node.png)

![After the drop: the node shows its new material in the Scene panel and in the view](/graphics/material_editor_after_drop.png)

Each assignment is one undo step, named after the material and the nodes ("Assign 'warschool' to 'Fy_bt_sheriff_ok_ascen'"). The view builds the nodes again at once.

| File | What an assignment writes on save |
| --- | --- |
| `.max` | The material of the node. A node takes one material; a Multi/Sub-Object gives its faces theirs. Nothing is added to or removed from the scene: a material no node uses any more stays in the sample slots and the scene material library, and a node without a material exports with the exporter's default material. |
| glTF (`.gltf`, `.glb`) | The material of the primitive, in the glTF file itself (its plain glTF material index), wherever the NeL data is kept: with the NeL data in the sidecar, a save writes both files (see [NeL data in a glTF file](#nel-data-in-a-gltf-file)). A material assigned to a node goes to each of its primitives; to give one primitive its own, drop on its "Primitive *n*" row, or on its surface in the view. Nodes that show the same mesh take it together, and the undo step names them. A read-only glTF file refuses the assignment at once: "'*file*' is read-only, and a material assignment is always written into the model file (the material of a primitive is a part of the glTF, wherever its NeL data is kept): make it writable (or check it out) first." |
| Other formats (OBJ, FBX, ...) | Refused for now: "The materials of the primitives of a model of this format are a part of the model file, which the editor writes only for glTF models: assign the material in the modelling tool and export again." |

Other refusals give their reason in the tooltip or the status bar. Among them: a node that takes no material (a light, a bone, a helper), a node that shows an object of another file (an XRef), a glTF written by the `.max` converter ("assign it in the .max file and convert it again"), taking the material away from a glTF primitive ("Taking the material away from a primitive is not available ... Give it another material."), and a material that no primitive of the glTF uses.

![A glTF model with one row per primitive, each with its material](/graphics/material_editor_gltf_primitives.png)

# Editing a material

The Material panel edits the current material: the one selected in the Materials panel, else the material of the selected node. At its top:

- **The name.** Type another name and press Enter to rename the material (one undo step); Esc puts the name back. A material of a `.max` file takes any name the file can store, the name of another material included. A material of another model is bound to its NeL data by its name, so the field is read-only, and its tooltip says "A material of a model file is bound to its sidecar entry by its name: rename it in the source file."
- **Where it is used**, for example "On 'Crate'", "On 3 nodes", "Sub-material 1 of 'exterieur'", or "Not on a node: held by the material editor's sample slots".
- The reason it cannot be edited (amber), what is wrong with it (red), information (plain), and the notes of the last save.

![The NeL Material rollout with the Light, Alpha, Z buffer, Water and Extended groups](/graphics/material_editor_nel_material_rollout.png)

The rollouts come in the order of 3ds Max. Click the title of a rollout to open or close it; the editor remembers which are open.

| Rollout | What it holds |
| --- | --- |
| **NeL Basic Parameters** (open by default) | **2-Sided**; **Standard Lighting**: **Ambient**, **Diffuse**, **Opacity**; **Specular**: **Specular**, **Level**, **Glossiness**; **Self Illumination**: **Self Illum** and **Use Color**. |
| **NeL Material** | **Shaders Type**; the groups **Light**, **Alpha** (with **Setup Blend**, **Setup Additive**, **Setup Alpha Additive**), **Z buffer**, **Water** and **Extended** (**Vertex Program**, **User Color**, **Export texture matrix**). |
| **NeL Textures** | The eight texture slots, each with its **Enabled** check box, its map button and **EnvMap**; **Setup Stage** with **Setup Texture Slots**. |
| **Additionnal bitmaps** | The files of the Multi Bitmap of a slot; shown when a slot holds one. |
| **NeL Slot 1** to **NeL Slot 4** | The texture combiner of each stage: **RGB**, **Alpha** and **Extended**. |

Controls are greyed by the same rules as in 3ds Max, for example **Blend Source** only with **Alpha Blend**, and the captions of the texture slots follow the shader type. The editor follows the exporter where the script's own rollouts disagree with it (the blend factor names, the Arg2 drop-downs of NeL Slot 4, the Mix preset): see Differences between the script and the editor on [NeL Material Parameters](/drafts/nel_material_parameters). The **Vertex Program** drop-down only offers **Disable**: the vertex program is a property of the node, not of the material.

## The controls

**Spinners** (an edit field with up and down arrows):

- Type a value and press Enter, or leave the field. Esc puts back the value before you typed.
- Click an arrow to step the value, or hold it to repeat.
- Drag up or down on the arrows to change the value continuously. Hold Ctrl for finer steps and Alt for finer still. Esc during the drag puts the value back.
- A right click on the arrows sets the smallest value.
- The mouse wheel and the Up and Down keys step the value of the field that has the focus; Page Up and Page Down step ten times as far.

**Check boxes and drop-downs** take effect at once. Choosing a **Shaders Type** sets the hidden flags that follow it as well. The preset buttons (**Setup Blend**, **Setup Additive**, **Setup Alpha Additive**, and **Setup Texture Slots** with the preset chosen under **Setup Stage**) set their values in one step.

**Color swatches**:

- Click a swatch to open the Color Selector on it.
- Drag a swatch onto another one to copy its color there. Hold Shift when you drop to swap the two colors.

**Map buttons** show the name of the texture map and its file, or **None**:

- Click to choose a file in the Select Texture dialog. For a Multi Bitmap, the click opens its **Additionnal bitmaps** rollout instead.
- Drop one texture file (`.tga`, `.png`, `.dds`, `.jpg` or `.jpeg`) from the file manager onto the button.
- Right click for **Clear**, **Copy** (the path of the file), **Paste** (a path from the clipboard), **Show in Folder**, and **Bitmap** or **Multi Bitmap** to change the kind of texture map.
- The triangle at the left of the button opens the placement of the slot under it: **Offset**, **Tiling** and **Angle** for U and V, the W angle, **U Tile** and **V Tile**, **Map Channel**, and **Crop** with its U, V, W and H. The angles are in degrees.

![The right-click menu of a map button](/graphics/material_editor_map_button_menu.png)

![The placement of a texture slot, opened under its map button](/graphics/material_editor_placement.png)

A chosen texture is stored as `R:\graphics\<path in the graphics folder>`, in the case of the file on disk, whichever drive letter the graphics folder has on your machine. The file has to be inside the graphics folder: a file from elsewhere is refused with "is not inside the graphics folder"; copy it into the graphics folder and choose it from there. The NeL Textures rollout reminds you that the game takes TGA or DDS files.

An empty slot of a `.max` file takes no new texture map yet: "Texture *n* has no map yet. For now a map is added to the slot in 3ds Max: the editor does not add maps to .max files yet. Once the slot has a map, its file can be chosen here." In the slot of another model, choosing a file makes a bitmap.

## The Select Texture dialog

![The Select Texture dialog: the texture folders of the build workspace grouped by project, this model's project first with the marks of its lists, and the thumbnails of the selected folder](/graphics/material_editor_select_texture.png)

On the left, the texture folders, grouped:

- The projects of the build workspace, each with the texture folders it lists. The projects that export the model come first, open and marked "this model's project"; the others are folded. Each folder carries the marks of its lists: **map**, **uncompressed**, **panoply**, **water**. A folder that is not on disk is greyed and marked **missing**; its tooltip says why.
- **Texture search paths of nel.cfg**: the folders of `graphics\nel.cfg` that no project names.
- The folder of the model, marked "folder of the model".
- **Browse folders...**, which shows a tree of the graphics folder to pick any folder of it.

The folders of the build workspace come from the `directories.py` files of `<project>\leveldesign\workspace`, the same lists the build reads. The editor reads them as text and runs nothing; an entry it does not understand is left out, and the dialog says how many were left out, with **Show them** for the list. **Filter folders and projects** narrows the list, and **Refresh** reads the workspace and the folders again. Without a workspace the dialog says so and lists the folders of `nel.cfg`.

On the right, the textures of the folder, with **Filter by file name** above them. The line at the bottom counts them, and the thumbnails still being made. **Select**, Enter or a double click takes the texture; **Cancel** leaves the slot as it was.

The title names the slot: "Select Texture: Texture 1", or "Select Texture: Texture 1, ID 2" for an ID of a Multi Bitmap. The dialog opens on the folder of the slot's file with the file selected, or else on the folder you used last, and keeps its size. Thumbnails are made in the background and kept in a cache in your user profile, so a folder opens fast the next time.

## The Color Selector

![The Color Selector: the hue and blackness field with the whiteness strip, the Red, Green, Blue, Hue, Sat and Value sliders, the New and Original swatches, Reset and Close](/graphics/material_editor_color_selector.png)

The **Color Selector** is the color selector of the older versions of 3ds Max: the hue and blackness field with the whiteness strip beside it, the **Red**, **Green**, **Blue**, **Hue**, **Sat** and **Value** sliders with their spinners (0 to 255), the **New** and **Original** swatches, **Reset** and **Close**. Its title names the swatch, for example "Color Selector: Diffuse".

- The material and the view follow the color while you move it.
- **Reset**, or a click on **Original**, returns to the color the swatch had when the dialog opened on it.
- The dialog stays open beside the window, and there is only one: clicking another swatch moves it there.
- Everything you do in it, until you close it or move it to another swatch or another material, is one undo step.

The Lighting panel uses the same dialog for the colors of the lights, and stays open while you use it.

## Values animated in the file

In a `.max` file, a parameter can be driven by an animation controller instead of a stored value. The exporter reads an On/Off controller, and a Linear or Bezier Float controller, at frame 0. The editor shows and edits that value, and the tooltip of the control says that it is "controller-backed". A save writes the new value at frame 0:

- an On/Off controller keeps its toggle frames, so the states after them are inverted too;
- a Float controller changes the key that gives the value at frame 0. A value at frame 0 that lies between two keys cannot be edited.

The save lists what it did as a note (see [Notes after a save](#notes-after-a-save)). A parameter driven by another kind of controller is greyed: the exporter does not read it, so an edit would not reach the game.

The texture placement of a slot can be animated too (offset, tiling and W angle with keys, as for a waterfall). Its spinners are greyed with "is animated in the file (*n* keys): the editor shows it and plays it (Play Animation), but does not edit its keys yet."

## Greyed controls

A greyed control says why in its tooltip. Besides the rules of the NeL Material rollouts, the reasons are:

- The parameter came with a later version of the NeL Material script: "... came with version 15 of the NeL Material script; this material is of version 14, which the file keeps." This is the case of the realtime reflection parameters of the **Water** group in materials of version 14, such as those of the original Ryzom files.
- A `.max` save cannot write it (see [Saving a .max file](#saving-a-max-file)).
- It is part of the mesh of a model file (see [Parameters that are part of the mesh](#parameters-that-are-part-of-the-mesh)).

When an edit is refused, the control goes back to the stored value, the reason pops up beside it, and the status bar shows it for a few seconds.

# Undo, redo and revert

- Every edit can be undone: **Edit > Undo** (Ctrl+Z), **Edit > Redo** (Ctrl+Y), or the toolbar. The menu names the edit, for example "Undo Diffuse color" or "Undo Assign 'Wood' to 'Crate'".
- One action is one step: a spinner drag, holding an arrow, a burst of wheel notches or arrow keys on one spinner (it ends after a short pause, or when you use another control), a typed value, everything done in the Color Selector before it closes, a color drop or swap, a preset, a shader type, a texture choice, a rename, an assignment, and a switch of where the NeL data is kept.
- Undoing past a save marks the scene as having unsaved edits again. A file opened in place of the scene starts with a history of its own.
- **File > Revert to Saved** (also on the toolbar) loads the scene again from disk and clears its history. With unsaved edits it asks first: "Drop the unsaved edits of *file* (*n* steps) and load the file again? This cannot be undone." Answer **Drop the Edits** or **Cancel**. It is greyed when there are no edits and the file did not change on disk. While the scene loads again, it stays shown, read-only.
- The selection, the nodes hidden in the view, the lighting, the background color, the texture set and the camera are not edits of the file: they are not undone and are never saved into it.

# Saving a .max file

**File > Save** (Ctrl+S, or the toolbar) saves the scene. Save is greyed when there is nothing to save or when the scene cannot be saved, and its tooltip says which.

## What a save writes

- Every parameter of the rollouts of an existing NeL Material, in the NeL Material script version the material has (14 or 15).
- The shader type, with the hidden flags that follow it.
- The names of NeL Materials and Multi/Sub-Objects.
- The material of each node you assigned one to.
- In the texture slots: **Enabled**, **EnvMap**, and clearing a slot. For a texture map that only this slot uses: the bitmap file, the eight files of a Multi Bitmap (ASCII names only), the placement (offset, tiling, angles, **U Tile** and **V Tile**, map channel) and the crop with its Apply switch.
- The Standard material inside each NeL Material, which 3ds Max shows in its viewports and sample slots, is kept in step: two-sided, opacity, ambient, diffuse, specular, level, glossiness, self-illumination, and its maps, as the NeL Material script keeps them: the diffuse and ambient maps show texture slot 1 and the specular map slot 2, with their **Enabled** switches. The commonest edit, a new texture file in a slot, changes the texture map the slot holds, which the Standard material shows already: nothing changes in the Standard material, and the save gives no note.

Everything else in the file stays as it was: the objects, their geometry and modifiers, the node properties, the other materials, and the animation apart from the values you edited. Nothing is added to or removed from the scene. The file keeps the 3ds Max version it was saved in.

A texture map that another slot, material or modifier also uses is not changed in place, as that would change the others as well. The edit is taken only when the file holds another texture map with exactly the new values: the slot then points to that one. Otherwise it is refused, and the reason names what else uses the map.

## Checks around a save

1. The file on disk must still be the one that was loaded or last saved. Otherwise the save is refused and the changed-on-disk bar appears.
2. Every edit must be one the file can take. Otherwise nothing is written, and the error lists the edits that cannot be: "Nothing was written: *n* change(s) of '...' cannot be written into the file".
3. The new file is written beside the old one, read back and checked, then put in its place in one step. If the editor or the system stops in the middle, the temporary file stays beside the file; the next load says so: "'...' is left from a save of '...' that did not end, and the editor does not read it: compare it with the file, then remove it." The editor never removes it itself.
4. The saved file is read again the way the exporter reads it, and every material and every node's material is compared with what the editor shows. If anything differs, the save fails and the file is put back: "The file was put back as it was before the save."

## The backup

The first save of a file copies the file as it was to `<file>.max.bak` beside it, for example `fy_cn_sheriff.max.bak`. While that copy is a complete file, later saves keep it, so it holds the file as it was before the editor first changed it. To go back to it:

1. In the file manager, copy `<file>.max.bak` over `<file>.max`.
2. In the editor, the Material panel shows that the file changed on disk: press **Reload**.

**Overwrite** on the changed-on-disk bar follows the same rule: the version on disk goes to the `.bak` only when there is no complete `.bak` yet (see [Files changed on disk](#files-changed-on-disk)).

When you are happy with the saved file, delete the `.bak`: the next save makes a new one. The `.bak` is not part of the model; do not commit it.

## Files that cannot be saved

| Case | What you see | What to do |
| --- | --- | --- |
| The file is read-only on disk | The scene opens read-only (see [Read-only materials and models](#read-only-materials-and-models)). | Make it writable, then **Reload** on the bar that appears. |
| The file was last saved by a 3ds Max other than 9 or 2010 | Its NeL materials are read-only. | Save it from 3ds Max 9 or 2010, or edit it in 3ds Max. |
| The editor cannot write the file back exactly | The scene opens read-only: "Saving '...' is not available: ...". | Edit it in 3ds Max. |
| The file changed on disk | The changed-on-disk bar. | **Reload**, or **Overwrite**. |
| A load still runs in the background (of a file you replaced while it loaded), or the lightmap preview is reading a scene | "'...' was not saved: a model loads in the background, or the lightmap preview reads a scene, ... Save again when it is done (the status bar says when)." | Wait until the status bar says it is done, and save again. |

## Notes after a save

What a save did that you may want to check is listed under the material's name as "Last save: ..." lines, and in the status bar, until the next save or a revert. For example:

- a value driven by a controller, whose animation changed around frame 0;
- a value of the Standard material inside a NeL Material that is animated or shared and so was not kept in step: 3ds Max shows the old value there, and the export reads the NeL values;
- a Standard material under a NeL Material whose maps did not follow its texture slots before, which older versions of the script did not keep: "... the Standard material under the NeL Material now shows texture slot 1 in its diffuse and ambient maps, as 3ds Max does when the material's rollout is opened; the maps it showed before stay in the file". 3ds Max does the same when the rollout of that material is opened;
- a map of that Standard material that followed its texture slot, and that the save could not keep in step with the slot you changed (a Standard material shared with another material, for example): "... the Standard material under the NeL Material no longer matches texture slot 1 in its diffuse map; 3ds Max brings it in line when the material's rollout is opened". A map that did not follow its slot before gets no note;
- after an assignment, the scene material library, which the editor does not change: "material '...': the material is on the node; the scene's material library was not changed (it does not list this material)", or "material '...': it is on no node now; the scene's material library was not changed and still lists it, so the file keeps it";
- what the backup holds: "The backup '...' holds the file as it was before this save.", "The backup '...' (...) was kept as it was: it holds the file as it was before an earlier save.", or after an **Overwrite**, "... it holds an older version of the file. The version another program had written, which this save replaced, has no copy." A `.bak` that was not a complete file: "The backup '...' was not a complete file: it holds the file as it was before this save now."

## Checking a saved file in 3ds Max

After a save, open the file in 3ds Max 9, or in 3ds Max 2010 for a file of that version, and check:

- It opens without warnings and without messages about missing plug-ins.
- The NeL Material rollouts show the new values.
- The sample slot and the viewport, which show the Standard material inside the NeL Material, match.
- Saved again from 3ds Max and opened in the editor, the file shows the same values.

Then, for each kind of edit you made:

| Edit | Check in 3ds Max |
| --- | --- |
| **Shaders Type** | The rollouts grey the same controls as the editor. In Track View, the tracks of the hidden flags have the right state at frame 0. Water and lightmapped objects export as before. |
| A value animated in the file | Track View shows the same controller, the new value at frame 0, and the other keys or toggles unchanged. |
| A texture file | The path in the bitmap rollout; the texture shows; Asset Tracking lists it. |
| The files of a Multi Bitmap | The **Additionnal bitmaps** rollout lists them, and the texture sets switch. |
| Placement | Offset, tiling, the tile check boxes and the map channel in the Coordinates rollout. |
| Crop | View Image and Apply in the bitmap's cropping settings. |
| A cleared slot | The map button shows None. The texture map it held stays in the file without users, and 3ds Max drops it the next time it saves the file. |
| A slot that now points to another texture map of the file | The map button shows an instance, and the diffuse map of the Standard material matches. |
| A renamed material | The material shows its new name in the Material Editor and in Track View. |
| An assigned material | The node shows the material in the viewport, and the Material Editor gets it from the selected node; its export uses it. |

File Properties may list the old paths until 3ds Max saves the file.

# Saving other models

## The sidecar

The NeL data of a model that is not a `.max` file is kept beside it in its **sidecar**, a small glTF file named after the full name of the model plus `.nel.gltf`. A model whose name ends in `.gltf` drops that extension first:

| Model | Sidecar |
| --- | --- |
| `tree.obj` | `tree.obj.nel.gltf` |
| `tree.glb` | `tree.glb.nel.gltf` |
| `tree.gltf` | `tree.nel.gltf` |

Commit the sidecar together with the model: the build reads it.

**Names.** An entry of the sidecar belongs to the material of its name, exactly as written: the entry "Wood" is for the material "Wood" only. So:

- Two materials of a model named "Wood" and "wood" are two materials, but a sidecar cannot hold the NeL data of both. The load says so: "The materials 'Wood' and 'wood' have names that differ only by letter case: they are two materials, but a sidecar cannot hold the NeL data of both ...", and a save of both into the sidecar is refused: "The materials 'Wood' and 'wood' have names that differ only by letter case, which the loader refuses in a sidecar as ambiguous". For a glTF, keep their NeL data in the model file; otherwise rename one in the source file.
- An entry whose name differs from a material's only by letter case is not used, and the load warns: "The sidecar entry 'wood' matches no material of the model, which has 'Wood': names bind exactly as written, so it is not used ...". Write the name with the same letter case in both.
- A sidecar with two entries of one name, or whose names differ only by letter case, has errors, and the model opens read-only: "... the name differs only by letter case from the earlier entry '...', which the loader refuses as ambiguous: remove or rename one of them".

A save writes the full NeL data of the materials you edited. The other materials keep what they had, and a material that had no NeL data and was not edited gets none, so the build converts it as before. Everything else in an existing sidecar stays: the entries of other materials and the node properties among it. Before a new sidecar takes the place of the old one, it is read back the way the build reads it; if anything differs, nothing is saved. A read-only sidecar is refused: "The sidecar '...' is read-only: make it writable (or check it out), then save again." No backup copy of a sidecar is made.

## Materials without NeL data

A material that has no NeL data yet starts as a new NeL Material with the colors, the opacity, the two-sided setting and the diffuse texture of the model's material. Its Material panel says so: "No NeL data: a new NeL Material with the colors, the opacity and the diffuse texture of the model's material. Saving an edit writes its NeL data." Until you edit and save it, the build converts the model's own material, which can look different from the view.

A material whose NeL data was written by another tool, without the parameters of the rollouts, is imported from what that data determines, and the panel lists what it could not determine. Saving an edit writes the full data.

## NeL data in a glTF file

![The Material panel of a glTF model: the NeL data selector on "in file", and the note of what a save writes and where the material assignments go](/graphics/material_editor_nel_data_selector.png)

A glTF model can also keep the NeL data in its own materials. For a model that is not a `.max` file, the Material panel has the selector **NeL data:** at the top, with **in file** and **sidecar**:

- A glTF keeps its data where it is: in the file, in the sidecar, or, when both hold data, in the sidecar, which overrides the file. A note under the selector says so.
- A glTF that holds no NeL data yet takes your last choice; until you choose, that is the sidecar.
- Switching is one undo step. The note under the selector says what the next save does, for example "Saving moves the NeL data of the materials into the model file and takes it out of the sidecar." A sidecar left with nothing else is removed; one that holds other things keeps them.
- A save into the file changes only the NeL data of the written materials and the materials of the primitives you assigned. Every other byte of the file stays, the buffers and the binary part of a `.glb` included.
- The material of a primitive is always written into the glTF file, wherever the NeL data is kept, and the note says so: "Material assignments are always written into the model file '*file*'." While the data is in the sidecar, the tooltip of **Save** names both files ("Saving writes the NeL data of the materials into the sidecar '...' and the material assignments into the model file '...'."), and the "Last save:" lines under the material's name say which files were written, for example "Two files were written: the material assignments into the model file '...' (an assignment always goes into the model file), the NeL data of the materials into the sidecar '...'." A save with assignments and no edited material writes the model file alone.

For models of other formats the selector shows **sidecar**, greyed with the reason.

## glTF files of the .max converter

A glTF written by the `.max` converter is the file the build reads instead of the `.max` file, and it keeps its NeL data in the file: the editor edits its materials there, and the selector is greyed with "This glTF was written by the .max converter ...". The build does not read a sidecar beside such a file, and the editor warns about one. Its assignments, the materials of its lightmapped objects and its animation keys are changed in the `.max` file, which is then converted again.

## Parameters that are part of the mesh

For a model other than a `.max` file, the build makes the mesh from the model file, not from the NeL data. The parameters that are baked into the mesh are greyed:

| Parameter | Why |
| --- | --- |
| **Map Channel** of a slot | It chooses the UVs of the mesh the stage reads. |
| **Crop** of a slot | It is baked into the UVs. |
| Offset, tiling and angles of a slot, when **Export texture matrix** is off | They are baked into the UVs. |
| **Color Vertex** | It is decided when the mesh is built. |
| **Alpha Vertex**, **Alpha Vertex Channel** | They are baked into the vertices. |
| **Lightmap Texture Channel** | It chooses the UVs the lightmap reads. |
| **Export texture matrix**, in a glTF of the `.max` converter | It decided whether the converter baked the placements into the UVs. |

The tooltip ends with what to do: "This is part of the mesh, which the shape process builds from the model file and not from its NeL data: change it in the modelling tool and export again." For a glTF of the `.max` converter: "change it in the .max file and convert it again." Turning **Export texture matrix** off while a slot has an offset, tiling or angle other than the default is refused for the same reason: set the placement back first.

## What the build does with it

The shape process exports the model with the NeL data of its sidecar or of its glTF file, and exports it again when the sidecar is newer than its last export. The format is described under The NeL sidecar of a model on [NeL-Specific glTF Extras](/drafts/nel_gltf_extras).

# Lighting the view

The view is lit the way the game lights models: one sun for the scene, point lights, and a limit of lights per model (3 in the game) beyond which the light of the others is merged into the model's ambient. The lights come in three sets, and every light is switched on its own, in any combination.

The light bulb of the toolbar, **Lighting**, drops down the Lighting panel; it closes when you click elsewhere or press Escape, and stays open while the Color Selector edits one of its colors. **View > Lighting** has the same switches (the **View Lights**, **Scene Lights** and **File Lights** menus, each with **All On** and **All Off**), **Lightmaps**, the presets, **Reset Lighting** and **Lighting Panel...**.

![The Lighting panel with Lightmaps off: the preset, Ambient and Lights per model; the View, Scene and File lights with their switches, colors, roles and directions; the summary line](/graphics/material_editor_lighting_panel_off.png)

| Set | Lights | Where they are |
| --- | --- | --- |
| **View lights** | **Key** (directional), **Fill** (point), **Camera** (point, off by default) | They follow the camera. **Az°** turns from behind the camera toward its left, **El°** rises above the view direction. The Camera light sits at the camera; its two spinners are where its light starts to fade and where it ends, in metres (12 and 20, as the player's light in the game). |
| **Scene lights** | **Sun** (directional), **Fill** and **Back** (point) | They stay in place around the model. **Az°** turns from +X toward +Y, **El°** rises above the horizontal. |
| **File lights** | The lights stored in the model | Where the file places them. They are all switched on whenever a model opens. |

Each light has a row: its switch; a color swatch (the diffuse color, or the ambient one for an ambient light) that opens the Color Selector; an arrow with **Diffuse Color...**, **Ambient Color...**, **Specular Color...** and, for the built-in lights, **Reset This Light**; its role; and its direction, the Camera light's distances, or what the light of the file is (for example "point 2–5 m"). The check box of a set switches all its lights, and shows a partial state when some are on. A light of the file that could not be read is greyed.

At the top of the panel are **Preset** and **Reset**, the **Lightmaps** switch (see [Lightmaps](#lightmaps)), **Ambient**, and **Lights per model** (1 to 6).

| Preset | Lights |
| --- | --- |
| **Neutral Studio** | The Key and Fill of the View set, with a neutral ambient. This is the lighting of a first start. |
| **Day**, **Dusk**, **Night** | The Sun of the Scene set, with the colors of the sun of the game's continents at that time. |
| **Flat** | No light and a white ambient, for unlit and self-illuminated materials. |

A preset sets the switches and colors of the built-in lights and the ambient. It leaves their directions, the Camera light and the lights of the file alone. The preset shows **Custom** when the lights match none. **Reset** puts the built-in lights back in their places with Neutral Studio (the Camera light off) and switches the lights of the file on.

The role of a light says what the engine made of it in the last frame:

| Role | Meaning |
| --- | --- |
| sun | The scene's one directional light, which lights every model: the first directional light switched on, from the Scene set, then the File set, then the View set. |
| far point | Another directional light. NeL has one sun per scene, so this one becomes a point light far away along its direction, and counts against the lights per model. |
| point, spot | A point or spot light, given to the models whose pivot it reaches. |
| ambient | A light of ambient only. |
| merged | It reached models but lit none of them: more lights reach those models than they take, and its light went into their ambient. |
| out of reach | Its reach held the pivot of no model drawn. |
| lightmap only | A light of a `.max` file that is not exported as a realtime light, or a directional one not marked as the sun: in the game it lights nothing dynamically, and here neither. |
| not decoded | Its settings could not be read. |

The line at the bottom of the panel names the sun and counts the models on which lights were merged.

The editor keeps the built-in lights, the ambient, the lights per model and the Lightmaps switch for the next start, never the lights of a file.

**Tips.**

- To judge a material as it will look in the game, use **Day**, **Dusk** or **Night** with the lights of the file and 3 lights per model, and orbit around the model: the Scene lights stay where they are.
- **Neutral Studio** follows the camera, so the side you look at is always lit: good for working on colors and textures.
- Use **Flat** for unlit and self-illuminated materials, and to see a texture without shading.
- For **Specular** and **Glossiness**, turn the Key light with **Az°** and **El°** until the highlight sits where you want it.
- For screenshots of your work, switch on exactly the lights you want, hide the nodes you do not want with the eye of the Scene panel, set **View > Background Color...**, turn **View > Highlight Selection** off so that no selection glows, and close the Lighting panel. The lighting stays for the next start.

# Lightmaps

Materials with the LightMap shader get their lightmaps from the lightmapper of the build. The editor can calculate the same lightmaps and show them.

![A lightmapped building with Lightmaps off: its LightMap materials drawn as Normal materials lit by the lights of the view](/graphics/material_editor_lightmaps_off.png)

![The same building with Lightmaps on: its lightmaps calculated by the editor](/graphics/material_editor_lightmaps_on.png)

- With **Lightmaps** off, which is the default, a LightMap material is drawn as a Normal material lit by the lights switched on. Its Material panel says so: "Lightmaps is off: the view shows this material without its lightmaps, ..."
- Switch **Lightmaps** on in the Lighting panel or in **View > Lighting**. The editor calculates the lightmaps of the scene in the background, and each object shows its lightmaps as soon as they are finished, one after the other. The Lighting panel and the status bar show the progress ("Lightmaps: 12 of 24 receivers (50%).") and the end ("Lightmaps: 24 of 24 receivers lit, in 0.2 s."). Animations go on playing meanwhile.
- Nothing is written to disk. The result is a preview of what the build's lightmapper calculates with its default settings, from the materials as you edited them, unsaved edits included.
- Switching Lightmaps off shows the Normal stand-ins again. The switch is kept for the next start.
- A LightMap material without a texture in its first stage is drawn with a white texture while Lightmaps is on.

![The Lighting panel with Lightmaps on: the role of each light in the lightmaps, and the Lightmap layers](/graphics/material_editor_lighting_panel.png)

## Layers

The lightmapper makes one layer of lightmaps per light group of the lights, and one per animated light. The game switches and tints these groups, for day and night. The Lighting panel lists the layers under **Lightmap layers**: their names are "Group 0", "Group 0, *animated light*", "Scene Sun" for a Scene light in a layer of its own, or "Scene lights" when the Scene lights share one. The check box of a layer switches it, and the swatch of a layer of the file tints it, both at once, without a calculation.

![The workshop with all its lightmap layers on](/graphics/material_editor_layers_all.png)

![The same workshop with the layer of group 1 switched off](/graphics/material_editor_layer_off.png)

## What calculates again

| Change | Effect |
| --- | --- |
| The check box or color of a layer | At once |
| The switch of a light of the file that is alone in its layer | At once: it switches its layer |
| The switch of a light of the file that shares its layer | Calculates again the objects that light reaches; the others keep their lightmaps |
| A Scene light in a layer of its own: its switch and diffuse color | At once; its ambient and specular colors do not reach lightmaps |
| A Scene light: its direction or distance | Calculates again |
| Scene lights that share one layer: their switches and colors | Calculates again |
| A material edit that changes what the lightmapper reads (shader, blend, alpha test, opacity, diffuse, two-sided, stained glass, the texture of the first stage), an assignment, Revert, Reload | Calculates again |
| Other material edits | At once |

A calculation starts when the changes settle ("Lightmaps: calculating again when the changes settle."). A calculation that is running when a new one is needed is cancelled, so an outdated result is never shown.

## The Scene lights in the lightmaps

The Scene lights that are switched on are baked into the lightmaps too:

- each in a layer of its own, when the layers of the file leave room for three more;
- all in one shared layer, with their colors, when there is room for one;
- not at all otherwise; their role then says "no room".

The room depends on the driver: Direct3D draws at most 4 lightmaps of a material, OpenGL and OpenGL 3 up to 256. The line under the Lightmaps switch says which case applies.

## The lights on lightmapped surfaces

In the game, a lightmapped surface takes its lightmaps and one dynamic light, the player's own light, and never the sun. With Lightmaps on, the editor does the same: the **Camera** light of the View set, marked **LM**, is that light. The View lights are never baked; they light only what has no lightmaps. Each light's role says what it does in this mode:

| Role | Meaning |
| --- | --- |
| group *n*, baked | Baked into that layer. |
| baking | Switched on: it comes into the lightmaps with the calculation that runs or waits. |
| dynamic | Not baked: it lights only what has no lightmaps. |
| reaches LM | The Camera light: it lights lightmapped surfaces on top of their lightmaps, and the rest too. |
| not used | It lights nothing in this mode. |
| no room | A Scene light for which the lightmaps have no layer left. |

To see a lightmapped interior as a player sees it at night: Lightmaps on, the layers as you want them, and the Camera light on. The presets leave the Camera light as it is.

## What is not lightmapped

- Objects with several levels of detail keep their Normal stand-in.
- Objects with no face of a LightMap material, or whose lightmap UVs are missing or out of range, are drawn without lightmaps: black but for the Camera light, as in the game.
- Skinned meshes are never lightmapped.
- An object whose calculation fails keeps its Normal stand-in, and the line under the switch counts it ("... *n* failed"); the other objects are lit. The tooltip of that line lists each object that failed with its reason ("Receivers that failed:"), and its link **Show them** lists them in the panel (**Hide them** folds the list). While Lightmaps is on, the Scene panel marks the nodes of those objects with the red light, and their tooltip says "Its lightmaps failed: ...".

The line under the Lightmaps switch mentions problems of the scene; its tooltip lists them.

## Which models

- A `.max` file with at least one LightMap material: its scene as the export collects it. A `.max` file without one has the switch greyed: "No material of the model has the LightMap shader: it has nothing to lightmap."
- A glTF of the `.max` converter: the lightmap scene the converter stored in it, with the materials as they were converted.
- Other models carry no lightmap scene, and the switch is greyed: "A model read through assimp carries no lightmap scene ... Open the .max file for its lightmaps."

# Messages and problems

| Message (shortened) | What it means | What to do |
| --- | --- | --- |
| "'...' is in no project: no folder above it holds a '.nel' folder." | The file lies outside every project. | Open a file of a project's graphics folder, or start the editor with `--root` or `--graphics`. |
| "'...' is in the project '...' (the folder above it that holds '.nel'), but not in its graphics folder '...'" | The file is in a project but not among its models. | Open a file of the graphics folder. |
| "'...' is outside the graphics folder '...' that --root or --graphics state for this run" | The command line states another project. | Start the editor without `--root` and `--graphics` to open files of other projects. |
| "'...' is not a model file: the editor opens max, 3ds, ... files." | The file is no model. | Open a `.max` file or a model. |
| "'*model*' names the file '...', which is not read: ..." | A file the model names lies outside the folder of the model and the graphics folder, or is a network or device path. | Put the file beside the model or in the graphics folder, point the model to it, and export the model again. |
| "the glTF '...' nests *n* arrays and objects deep (at ...), more than the 20 the import takes ..." | The JSON of the glTF nests too deep for the importer. | Flatten the extras of the file. |
| "The node '...' gives no shape: ..." | A node with meshes cannot be built, or its name cannot name its shape file. | Fix the node in the source file, as the message says, and export again. |
| "The materials '...' and '...' have names that differ only by letter case ..." | A sidecar cannot hold the NeL data of both. | For a glTF, keep the NeL data in the file; else rename one in the source file. |
| "The sidecar entry '...' matches no material of the model, which has '...': names bind exactly as written ..." | The letter case of the entry and of the material differ. | Write the name the same way in both. |
| "'...' is left from a save of '...' that did not end ..." | A save was stopped in the middle; its temporary file stayed. | Compare it with the file, then remove it. |
| "'...nel.cfg' does not exist: textures are found by their paths only, not by their names in the texture folders." | The graphics folder has no `nel.cfg`. | Check the graphics folder; without the file, textures stored by name only are not found. |
| "*file* cannot be opened: Loading '...' stopped the probe process (...): the editor does not open it." | The libraries cannot read this file. | Open it in 3ds Max or the modelling tool; save it again from there. |
| "Loading '...' did not finish within 300 s: the probe was stopped." | The file takes too long to load. | Open it again to retry. |
| "'...' cannot be read as a .max file: the .max library finds no scene in it" | The file is not a `.max` file, or it is damaged. | Check the file. |
| "*n* textures of *m* materials are not found: the view shows placeholders for them, the Material panel lists them. The first: ..." | Textures of the model are not found. | Look at the Material panel of each material: it says what was looked for and what to do. |
| "Texture *n* of '*material*': '*file*' is not found: ..." | The file of the slot is not where the material says, nor in the texture folders. | Choose the texture again, or add the file to a texture folder. |
| "'*file*' is found as different files in several texture folders of graphics/nel.cfg." | Several texture folders have different files of that name. | Remove or rename the duplicates, or choose the texture by its path. |
| "Texture *n* of '*material*' has a bitmap without a file." | The slot holds a bitmap with no file. | Choose its texture. |
| "... is not inside the graphics folder" | You chose or dropped a texture from outside the graphics folder. | Copy it into the graphics folder and choose it from there. |
| "Texture *n* has no map yet. For now a map is added to the slot in 3ds Max ..." | A `.max` file does not take a new texture map in an empty slot. | Put a texture map into the slot in 3ds Max; then its file can be chosen here. |
| "No node is selected: select nodes in the Scene panel or in the view." | An assignment or a framing without selected nodes. | Select nodes first. |
| "'*node*' cannot take it: ..." | The node cannot take the material, with the reason. | See [Assigning materials](#assigning-materials). |
| "'...' is read-only, and a material assignment is always written into the model file ..." | The glTF file is read-only, and an assignment goes into it. | Make the file writable (check it out), then assign again. |
| "*file* changed on disk since it was loaded." | Another program wrote the file. | **Reload**, or **Overwrite**. |
| "The version on disk now is replaced without a copy: the backup '...' (...) holds an older version of the file and is kept as it is. Copy the file first to keep the version on disk now." (on the bar and in the tooltip of Overwrite) | An **Overwrite** would replace what the other program wrote, and the complete `.bak` keeps an older version. | Copy the file first if you want to keep that version, then **Overwrite**; or **Reload**. |
| "The version on disk now is copied to the backup '...' before it is replaced.", "The backup '...' is not a complete file: the version on disk now is copied there before it is replaced." (tooltip of Overwrite) | An **Overwrite** copies what the other program wrote to the `.bak` first. | Nothing; the `.bak` holds that version afterwards. |
| "*file* can be written now: it was read-only on disk when it was loaded." | The file was made writable. | **Reload** to edit it. |
| "This scene cannot be saved: *reason*" (tooltip of Save) | The scene is read-only. | See [Read-only materials and models](#read-only-materials-and-models). |
| "Nothing was written: *n* change(s) of '...' cannot be written into the file" | Some edits cannot be saved into this `.max` file; the list says which. | Undo those edits, or make them in 3ds Max. |
| "Saving '...' failed: the saved file does not read back as the document ... The file was put back as it was before the save." | The check after the save found a difference; the file is unchanged. | Report the file and the message. |
| "'...' was not saved: a model loads in the background, or the lightmap preview reads a scene ..." | Another job holds the build the save needs. | Save again when the status bar says it is done. |
| "The sidecar '...' is read-only: make it writable (or check it out), then save again." | The sidecar file is read-only. | Make it writable, then save. |
| "The sidecar '...' has errors (see the messages): the editor does not write over it." | The sidecar cannot be read. | Repair it or move it away, then load the model again with **Revert to Saved** or **Reload**. |
| "The *driver* driver cannot be loaded: ... Choose another driver in View > Driver, or start with --driver." | The 3D driver does not start on this machine. | Choose another driver and start again. |
| Errors about a cache folder or a cache file | The thumbnail or probe cache in your user profile cannot be written. | Check the rights of the NeL folder of your profile; the editor keeps working without the cache. |

# Driving the editor from a program

A program on the same machine, such as a test script, can drive the editor through its control endpoint (`nl_material_editor --ctrl-listen`), described on [Material Editor Control Endpoint](/development/material_editor_control).

# Not yet

The editor does not do these yet:

- put a new texture map into an empty slot of a `.max` file, or turn a Bitmap of a `.max` file into a Multi Bitmap or back, unless the file holds a texture map with the same values;
- make cube maps;
- add, remove or reorder sub-materials, or switch their slots on and off;
- create a material, or convert a Standard material;
- rename a texture map;
- assign materials in models of formats other than glTF, or in a glTF of the `.max` converter; take the material away from a glTF primitive;
- make a value animated or constant, or edit animation keys: the timeline editor;
- preview lightmaps of models read through assimp, other than the glTF files of the `.max` converter.

# See also

- [NeL Material Parameters](/drafts/nel_material_parameters): every parameter of the rollouts, the shader types, the presets and the texture slots
- [NeL-Specific glTF Extras](/drafts/nel_gltf_extras): the sidecar of a model and the NeL data in a glTF file
- [Creating Water Surfaces](/landscape/water_create): the water material
- [Introduction to the NeL Plugins for 3ds Max](/graphics/plugin_max)
- [Quick Start for Windows](/development/quickstart_windows)
- [NeL Material Editor: Design](/drafts/material_editor_design): how the editor works inside
- [Material Editor Control Endpoint](/development/material_editor_control)
