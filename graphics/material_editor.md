---
title: NeL Material Editor
description: Artists' guide to the NeL Material Editor: opening a .max file, a landscape zone or another model of a project, its scene and its materials, assigning materials to nodes, editing the NeL materials and the Standard materials with the lights and lightmaps of the game, the placement of their maps in the export, the NeL properties and the names of the nodes, the view filter with its categories and the navigation cube, checking the mapping in the view modes, the panoply colors, converting a Standard material to a NeL Material, saving and exporting
published: true
date: 2026-12-19T00:00:00.000Z
tags: 
editor: markdown
dateCreated: 2026-11-30T00:00:00.000Z
---

The **NeL Material Editor** (`nl_material_editor`) edits the NeL materials of the models of a Ryzom Core project without 3ds Max. You open one file at a time, a `.max` file or another model, and the editor shows its whole scene: every node of the file in the **Scene** panel, every material of the file in the **Materials** panel, and the model drawn by the NeL engine as the game draws it. You select nodes, assign materials to them, edit a material in the rollouts of the NeL Material you know from 3ds Max, edit the NeL properties of the nodes on the Node page, and save the file:

| Model | What a save writes |
| --- | --- |
| `.max` file | The same `.max` file, in place: the values of its NeL materials and of its Standard materials, their names, the materials of its nodes, the NeL properties of its nodes and their names. |
| glTF model (`.gltf`, `.glb`) | The NeL data of its materials, in the file itself or in its sidecar beside it, as you choose (see [Saving other models](#saving-other-models)); the material of each primitive, in the file; the NeL properties of its nodes, where each node keeps them. |
| Any other model the editor reads (`.3ds`, `.ase`, `.blend`, `.dae`, `.fbx`, `.lwo`, `.obj`, `.ply`, `.stl`, `.x`) | Its sidecar beside it, `<model file name>.nel.gltf`, with the NeL data of its materials and the NeL properties of its nodes. The model file is not changed. |

The build turns the saved files into shapes as usual. To see what the export tools of the build make of the scene without running the build, **File > Export Scene** runs them into a folder you choose (see [Exporting the scene](#exporting-the-scene)). The editor reads no export or build output. What each parameter does at export, with its default and range, is on [NeL Material Parameters](/drafts/nel_material_parameters). This page is about the tool.

# Starting the editor

The editor is built with the other tools of the quick start (see Run the tools on [Quick Start for Windows](/development/quickstart_windows)). Open the tools terminal with **cmd_tools.bat** in the project folder and type `nl_material_editor`. It opens with no scene; open a file with **File > Open**. The tools are built with Qt 6, or with Qt 5 (5.15) where the 3rd party libraries of the quick start have only that one. To open a file at once, name it:

```
nl_material_editor R:\graphics\stuff\fyros\decors\constructions\fy_cn_sheriff.max
```

A path from the current folder works too. Only one file can be given. The other options:

| Option | What it does |
| --- | --- |
| `--driver opengl`, `opengl3` or `direct3d` | Uses that 3D driver for this run. |
| `--root <project folder>` | States the project for the whole run, for a layout where the files do not say it (no `.nel` folder): the nearest folder from there upward that holds `.nel`. |
| `--graphics <folder>` | States the graphics folder for the whole run, such as a bare graphics checkout without a project. |
| `--unique-program-sources` | With `--driver opengl3` only (the editor says so without it): the graphics driver compiles the shader programs of the view anew, as at the first start after it was installed, to time a first start. The log of every run with the OpenGL 3 driver says how long the programs took until the first frame. Each such run leaves programs in the cache of the graphics driver that no later run reads. |
| `--help` | Lists the options. |

Artists who do not build the code get the editor in the tools package: **redist\\all.bat** (or **redist\\nel_tools_win_x64.bat** alone) puts it, with its Qt runtime, its drivers and the export tools it runs, into **redist\\nel_tools_win_x64**. Start `nl_material_editor.exe` from there. It needs no configuration: its settings, its log and its caches are in your own folders (see [Where the editor keeps its files](#where-the-editor-keeps-its-files)). Only **Export Scene** and **Save As glTF...** of a `.max` file need the export tools beside it, as the package has them.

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
| The work folders of **Save As glTF...** of a `.max` file (`cache/save_as`) and of the lighting of landscape zones (`cache/zone_light`) | The same folder. Each is removed when its work ends. |
| The settings | Your settings store (on Windows, the registry). |

The log grows to 5 MB, then moves to `nl_material_editor000.log` (then `001`, and so on); those older logs are removed at the next start. At each start the caches are trimmed: their files older than 90 days go, then the oldest until the loading results take at most 64 MiB and the thumbnails 512 MiB. A work folder left by an editor that stopped goes once it is older than a day. Only the editor's own files are touched, and the log says what went.

To keep all of these in one folder of your choice, the settings included (as `nl_material_editor.ini` there), set the environment variable `NL_MTLED_USER_DIR` to an absolute folder before you start the editor. A value that is not an absolute folder stops the start with the reason.

## On Linux

The view needs the native windows of X11. In a Wayland session with XWayland, the editor starts on X11 by itself, unless you chose the platform (`QT_QPA_PLATFORM`, or `-platform`), and the log says so. Started on the Wayland platform alone, the view says that it needs XWayland and how to start the editor with it (`QT_QPA_PLATFORM=xcb`).

## The 3D driver

**View > Driver** chooses **OpenGL**, **OpenGL 3** or **Direct3D**. The choice is kept and applies from the next start; `--driver` chooses for one run. When a driver cannot start, the view says why: choose another one. On Windows, on a computer with two graphics cards, the editor asks for the faster one, as the game client does: large scenes are heavy to draw.

# The window

![The NeL Material Editor with a building open: the Scene tab at the left with the selected node and the nodes that use its material, the view with the selected node outlined and the navigation cube, the Materials tab at the bottom with a Multi/Sub-Object group and the slots of that Multi/Sub-Object beside the samples, and the Material tab at the right](/graphics/material_editor_window.png)

The panels of the window are behind tabs at its edges, each tab with an icon and a name. A click on a tab shows its panel and does not take the keyboard focus, so the keys of the view go on working.

| Place | Tabs | What they are for |
| --- | --- | --- |
| Right, at the whole height of the window | **Material** and **Node** | **Material**: the material being edited: its name, where it is used, what is wrong with it, and the rollouts of the NeL Material. **Node**: the NeL properties and the name of the selected nodes (see [The Node page](#the-node-page)). |
| Bottom, from the left edge of the window to the panel at the right | **Materials**, **Messages** and **Console** | **Materials**: every material of the file: the materials on nodes, each sub-material of a Multi/Sub-Object in a slot of its own, and the materials the file holds that no node uses; **Assign to Selection** gives the selected material to the selected nodes. At the right of the samples, the slots of the Multi/Sub-Object of the current material; they are not shown for other materials (see [The Multi/Sub-Object panel](#the-multisub-object-panel)). **Messages**: what opening the scene said, its errors, warnings and notes (see [The Messages tab](#the-messages-tab)). **Console**: the editor's log and its command line. A click on the open tab closes the panel to its tab bar. |
| Left, above the tabs at the bottom | **Scene** and **Lights** | **Scene**: every node of the open file, in its hierarchy, with its kind and its material; nodes are selected here and in the view. **Lights**: the lights of the view, the lightmaps and their layers (see [Lighting the view](#lighting-the-view)). |
| Centre | The view | The scene, drawn by NeL. Without a scene, the start page. |

The panel at the right shows the tab of the list you used last: selecting nodes in the Scene panel shows **Node**, choosing a material in the Materials panel shows **Material**, and a click in the view leaves the tab as it is. **View > Node Properties** (Ctrl+Shift+N), **View > Material** (Ctrl+Shift+M) and the tabs at the right edge of the window show a page too. The page that is not shown keeps following the selection.

Edits apply at once and are undone with **Edit > Undo**; saving the file and loading it again are in the **File** menu and the toolbar. The panels are separated by splitters you can drag. Their sizes, the tab the left panel and the bottom panel show, and whether the bottom panel is open are remembered, and **View > Reset Layout** puts the sizes back to those of a first start: the panel at the right at 30 percent of the width of the window, the left panel at a quarter of it, and the bottom panel at 36 percent of the height, or high enough for two whole rows of samples where that is more and the window has the room. A larger window gives its room to the view. A splitter does not make a panel too narrow for what it shows: the left panel stays as wide as the Lights tab needs with each light on two lines, and the panel at the right as wide as its rollouts with the scroll bar beside them, so that neither scrolls sideways. The window is therefore at least about 870 pixels wide.

**View > Theme** chooses **System**, **Light** or **Dark**. **System** takes the light or dark mode of the system, and follows it when it changes while the editor runs. The panels, the colors of the messages and the Console follow a change of the theme at once. The choice is kept for the next start.

![The same window in the Dark theme](/graphics/material_editor_dark_theme.png)

The toolbar has, from the left: open; undo and redo; save and revert; frame all, frame selection and the grid; the **Surfaces** and **Textures** buttons, each showing its choice (see [Display modes](#display-modes)); the **Show** button, which says what of the scene the view shows (see [The view filter](#the-view-filter)); the **LOD** button, which says the level of detail the view draws of the shapes that have several (see **Levels of detail** under [The view](#the-view)); the background color; the light bulb, **Lighting**, whose menu switches the sets of lights, the lightmaps and the presets and shows the Lights tab (see [Lighting the view](#lighting-the-view)); **Play Animation**, whose arrow drops down **While Playing**; the **Texture set** selector; and the **Panoply** drop-down (see [Panoply colors](#panoply-colors)). The menus:

| Menu | Entries |
| --- | --- |
| **File** | **Open...** (Ctrl+O), **Open Recent**, **Close Scene**, **Save** (Ctrl+S), **Revert to Saved**, **Save As glTF...**, **Save NeL Data in Sidecar**, **Save NeL Data in Model File**, **Export Scene...**, **Export Scene and Lightmaps...**, **Exit** |
| **Edit** | **Undo** (Ctrl+Z), **Redo** (Ctrl+Y), **Assign to Selection** (Ctrl+Shift+A), **Remove Material** |
| **View** | **Frame All**, **Frame Selection** (F), **Previous View**, **Next View**, **Orientation**, **Node Properties** (Ctrl+Shift+N), **Material** (Ctrl+Shift+M), **Grid** (G), **Highlight Selection**, **Selection Outline**, **Navigation Cube**, **Show**, **LOD Level**, **Show Frame 0**, **Surfaces**, **Textures**, **Play Animation**, **While Playing**, **Background Color...**, **Lighting**, **Driver**, **Theme**, **Reset Layout** |
| **Help** | **About NeL Material Editor** |

The title bar names the scene with its folder, with a star when it has unsaved edits, and the project.

The status bar shows passing hints on the left: what opens, what is selected, what a drop would do, why an edit was refused. On the right it shows the line of a load that left warnings or notes, for example "testzone.max opened with 6 warnings", which opens the Messages tab when you click it (see [The Messages tab](#the-messages-tab)); the state of the lightmaps when they are on; the progress of an export with its **Cancel** button; and the errors with a red light. An error stays until you press **Dismiss**; when it is long, its tooltip has the whole text. Errors that come while one is shown wait behind it: the newest is shown, with "+*n*" beside it, and the tooltip of "+*n*" lists the others. **Dismiss** shows the one before it again. An error said again moves to the top; past 32 the oldest go. Errors also go to the editor's log, `%LOCALAPPDATA%\NeL\nl_material_editor.log`, which keeps them all.

# Opening a scene

![The start page of the window without a scene: what to open and the Open button; the recent files come under it once there are some](/graphics/material_editor_start_page.png)

Open a file with any of these:

- **File > Open...** (Ctrl+O, the toolbar, or **Open...** on the start page). The dialog lists the `.max` files and the models the editor reads. It starts in the folder of the scene; else in the folder you last chose a file in; else in the graphics folder of the project in use; else in the graphics folder of the project of the folder the editor was started from (so the tools terminal of the quick start, which is in the project, opens on its graphics folder); else in that folder.
- **File > Open Recent**, the most recent first; a file that is gone is listed as "(not found)". **Clear Recent Files** empties the list. The start page lists the recent files too.
- Drop a model file on the window.
- Name it on the command line.

One scene is open at a time. The file you open replaces the scene; when the scene has unsaved edits, the editor asks first: "Save the edits of *file* before closing it?" with **Save**, **Discard** and **Cancel**. **File > Close Scene** closes the scene and asks the same.

The file loads in the background, and the window stays usable meanwhile: the start page and the status bar show the stage ("Checking the file", then "Reading the scene and building its shapes"). A `.max` file with landscape zones (NeL patch meshes) opens like any other: see [Landscape zones](#landscape-zones). When it is open, the view shows the whole scene from three quarters above, the Scene and Materials panels list its nodes and materials, and the status bar says "*file* open". What is wrong with the model as a whole is said once in the status bar, for example how many textures were not found and the first of them; the details are with each material, in the Material panel. Everything the load said, its errors, warnings and notes, is in the **Messages** tab at the bottom of the window (see [The Messages tab](#the-messages-tab)).

**Files a model names.** A model can name other files: a glTF its buffers, an OBJ its material library, other formats their parts. The editor reads them only from the folder of the model and the folders below it, or from the graphics folder of the project; a network or device path is never read. A file outside these is not read, and the Messages tab names it, for example: "'tree.gltf' names the file '...', which is not read: it lies outside the folder of the model and the graphics folder of the project ('...'), and only files in these are read". The model then opens without that file, or does not open when it cannot do without it. Keep the files of a model beside it, or in the graphics folder.

A file is first checked by a separate process of the editor, so that a file the libraries cannot read does not take the editor down. When it does not open, the start page says why under "*file* did not open", and so do the status bar and the Messages tab. Open it again to try again from the start: **Open Recent** still lists it.

## The Messages tab

![The Messages tab after a load: the warnings of the scene in their group, each with the node it is about, and the tabs Materials, Messages and Console under it](/graphics/material_editor_messages_tab.png)

Everything opening a scene says, its errors, warnings and notes, is listed in the **Messages** tab at the bottom of the window, and written into the editor's log too.

- The tab bar is always there, at the bottom of the window: **Materials**, **Messages** and **Console**. A click on a tab opens its panel above the bar; a click on the open tab, or on the arrow at the right end of the bar, closes it, and the left panel and the view take its height. The editor keeps whether it is open, which tab and its height for the next start; **View > Reset Layout** forgets the height.
- Nothing opens it or changes its tab by itself. After a load the tab shows the number of messages, "Messages (*n*)", with a dot in the color of the most serious level in place of its icon: red for errors, amber for warnings, the color of the text for notes. The editor gives its errors and warnings this red and this amber wherever it shows them (the groups of the Messages tab, the status bar, the Material panel, a texture not found, the result of an export), chosen so that they also read apart for eyes that do not tell red from green, in the Light and in the Dark theme; the Console tab keeps the colors of the log's own levels. Its tooltip counts them, for example "What opening testzone.max said: 6 warnings."
- A load that left warnings or notes also says so in the status bar, for example "testzone.max opened with 6 warnings". A click on that line opens the Messages tab. The errors also stay in the error line of the status bar, as before; when there are several, it ends with "(*n* more errors in the Messages tab)".
- The panel starts with a line on the load: "Opening *file* said 6 warnings. These lines stay as it said them, but for those about the skeleton, which follow a rename of the node named Bip01, and those about the textures and particle systems the view reads, which follow a change of their files on disk: the Material panel shows the messages of a material as they are now, the Node page the problems of the NeL properties of the selected nodes.", or "Opening *file* said nothing: no error, warning or note. The Node page shows the problems of the NeL properties of the selected nodes as they are now.".
- The messages come in groups, **Errors (*n*)**, **Warnings (*n*)** and **Notes (*n*)**; in each, those about the scene as a whole come before those of its materials. The **About** column says what a message is about, "Scene", "Node '...'" or "Material '...'", and the **Message** column has its text, wrapped whole. The tooltip of a line adds the full detail, such as what the path rules said of a texture.
- A click on a message about a node selects the nodes of that name in the scene; a click on one about a material selects the material. The tooltip says so, for example "A click selects the node 'Ecume04' in the scene."
- The list is replaced at each load, **Revert to Saved** and **Reload** included; a load that fails lists why. Closing the scene empties it. The tab keeps what the load said, but for the lines about the skeleton (no node or several nodes named Bip01), which follow a rename of Bip01 at once, and those about the textures and particle systems the view reads, which follow a change of their files on disk (see [Textures and particle systems changed on disk](#textures-and-particle-systems-changed-on-disk)); the Material panel shows the messages of a material as they are now, after your edits, and the Node page the problems of the NeL properties of the selected nodes.

![The tabs at the bottom of the window, the panel closed: Materials, Messages (6) with the dot of a warning in place of its icon, Console, and the arrow that opens the panel](/graphics/material_editor_bottom_tabs.png)

![The line of the status bar after a load with warnings: a click on it opens the Messages tab](/graphics/material_editor_status_messages.png)

The **Console** tab is the editor's console. It shows the log of the editor since the window opened, each line with its time, in the color of its level; it keeps the last 5000 lines, and the log file has every line. Every message of a load is written there too, as "Load of *file*, *level* (*what it is about*): *text*".

Below the log is a command line. Type a command of the editor there and press Enter: the line and what the command answers appear in the log. `help` lists the commands and `help` followed by a name says what one does; while you type a name, the first command that fits is shown in grey with its help, **Tab** takes it and **Shift+Tab** goes to the next one; **Up** and **Down** bring back the commands you entered. A right click on the log copies, clears it (**Clear**), and switches **Wrap Lines**, **Show Times** and **Show Where Each Line Was Logged**.

Most of these commands are for looking: they show a value or filter what the log shows. A few change how the editor runs until you undo them: a filter on the log (`resetFilters` removes them all) also hides lines from the log file, and `sleep` holds the whole window for the seconds you give it.

## What the editor tells you about a scene

Some parts of a `.max` file are shown, or exported, otherwise than 3ds Max shows them. The editor says so where you look for it, and what the load says of them is also in the Messages tab:

| What | Where it is said | What to do |
| --- | --- | --- |
| A value of a NeL Material that the game would stop on, such as an item outside the list of its drop-down. | A red line in the Material panel: "... is *value*, outside its list (1 to *n*): choose one of the items of "*label*"", and "The view shows the default material in its place until the value is corrected." | Choose an item of that drop-down. |
| A texture slot that holds a map the editor does not read, such as a Mix map. | A line in the Material panel says which map the slot holds and that the view shows no texture for it. A Mix map gives no texture in the game either: "Put a Bitmap or a NeL Multi Bitmap in the slot in 3ds Max." | Put a Bitmap or a NeL Multi Bitmap in the slot in 3ds Max, to see its texture here. |
| A texture slot that holds a Reflect/Refract cube map. | The view draws the cube. The tooltip of the map button and a note of the load list its six bitmaps (Up, Down, Left, Right, Front, Back). The editor does not change a cube map in a `.max` file. A map whose source is Automatic gets a warning: the cube that 3ds Max renders from the scene is not exported. | Change the cube map in 3ds Max; set its source to From File with six bitmaps. |
| The placement of a map that does not reach the game as the file has it: a setting of its coordinates the export leaves out (a mirror, an Environ mapping, real-world scale, ...), an animated coordinate in a material that does not export its texture matrix, a controller the export does not read, or a texture on the map channel of an earlier texture with another placement or crop. | The tooltip of the placement rows of the slot, and for a NeL Material, but for a shared map channel, a line in the Material panel, also in the Messages tab when a node of the view shows the material: information where the export does what the NeL plug-in of 3ds Max does, a warning otherwise (see [The placement of a map](#the-placement-of-a-map)). | Nothing, for information. Otherwise what the line says: **Export texture matrix**, with **Export animated materials** on the node, for an animation (an offset, a tiling or the W angle; no export animates a turn about U or V), a map channel of its own for the texture, the setting changed in 3ds Max. |
| A Water material whose water switch is animated in the file. | A line in the Material panel: "The shader type is Water, but its water switch (bWater) is driven by a controller, which the export does not read: ...". The node exports as an ordinary mesh, and the view shows it so. | Make the switch constant in 3ds Max. |
| A file last saved by a version of 3ds Max other than 3ds Max 9 and 3ds Max 2010. | A warning in the Messages tab: "This file was last saved by a version of 3ds Max the editor does not support (Scene version 0x...). It is read the way a file of 3ds Max 9 or 3ds Max 2010 is read: what its version stores in another way is shown wrongly or not at all, ...". Its materials are read-only (see [Read-only materials and models](#read-only-materials-and-models)). | Compare the scene with what 3ds Max shows before relying on it; save the file from 3ds Max 9 or 2010 to edit it here. |
| A node with a modifier or a spline the editor does not evaluate (an Edit Spline modifier, a Circle spline, the targets of a Morpher), or a map channel of an Editable Poly that cannot be read. | The tooltip of the node in the Scene panel: "built without its Edit Spline modifier, which the editor does not evaluate ...", and a warning in the Messages tab: "Node '...': the view shows its shape without its Edit Spline modifier, which the editor does not evaluate; ...". The view shows the shape without it, as the export of the tools writes it; 3ds Max, and an export from 3ds Max, show it with it. | Collapse the modifier into the mesh in 3ds Max when the shape must be the same everywhere. |
| A node whose shape has no vertex, such as an open spline. | The tooltip of the node: "without a vertex: an open spline gives no surface, the view draws nothing of it". | Nothing, unless the node should draw something. |
| A texture of a flare that is not found. | The status bar, as for the texture of a material: "Texture *n* of the flare '...': '...' is not found: ...". | Choose the file again in 3ds Max, or add it to a texture folder. |
| A texture slot whose map is shared with another material or object. | The edit is refused with the reason (see [Saving a .max file](#saving-a-max-file)). | Make the map unique in 3ds Max, then edit it here. |
| A NeL property that names another node by a name several nodes of the scene have: a name of a LOD list, the node a bone takes its scale from. | An error in the Messages tab and on the Node page: "the node '...' names the node '...' (LOD: LOD meshes (from near to far), lod.names), and 2 nodes of the scene have that name (...). Which of them is meant is in nothing the file stores, and no export follows the reference: give each of these nodes a name of its own". The shape of a node whose LOD list names such a name is not built; in the view, **LOD Nodes** draws a red question mark at that node for each such name of its LOD list. | Give each of these nodes a name of its own, in 3ds Max or with [Renaming a node](#renaming-a-node). |
| The pivot of a radial normal group (the **Radial Normals** rows of the Node page, for the smoothing groups 29 to 32) that names no node, or a name several nodes have. | A warning in the Messages tab and on the Node page. For a name several nodes have: "Node '...': ... names '...', and 2 nodes of the scene are named so: the export takes the nearest of them to the node as the pivot." (the nearest by the translations of their transforms, the first the file stores when two are as near). For a name no node has: "No node of the scene is named '...': the export turns the normals of this smoothing group away from the origin of the object." The export builds the radial normals either way. | Give each of the nodes of that name a name of its own, or name the pivot that is meant. |
| Several nodes named Bip01, in any case of its letters, at any depth of the scene. | A warning in the Messages tab: "*n* nodes are named as parts of a skeleton, but several nodes of the file are named Bip01: the skeleton export writes nothing of this file.", with "*n* nodes are named Bip01 (the objects ... of the file): the skeleton and the animation start from the node of that name, and which of them the modelling program finds is in nothing the file stores. Rename all of them but one." as its detail. The Export line of those nodes says the same. **Export Scene** runs neither the skeleton nor the animation tool and says the mistake in its result, in amber, with the nodes and where they are. The skeleton and animation tools themselves end with an error (exit code 1), and so does the `.max` converter, so **Save As glTF...** of the file is refused and writes nothing (see [Save As glTF](#save-as-gltf)). | Rename all of the nodes of that name but one, in 3ds Max or with [Renaming a node](#renaming-a-node). |
| A PACS primitive the export does not write: one under a modifier, or one the export cannot place. | The Export line of the Node page, the place of its eye in the Scene panel and a warning in the Messages tab: "The PACS primitive of this node is under a modifier. The PACS primitive export takes a node whose object is the primitive itself, so it writes nothing for this node, and the view draws nothing for it. Remove the modifiers of the node in 3ds Max." | Remove the modifiers of the node, or make the primitive again, in 3ds Max. |
| A node that shows an object of another file (an XRef object) whose file or node is not found. The `.max` file holds no copy of such an object: 3ds Max reads it from the other file each time it loads the scene. | An error in the Messages tab: "Node '...' gives no shape: the object of another file its XRef object shows is not found, and the file holds no copy of it: ... The export fails on it.", with the path the file stores, the node it names and how the path is looked up in the graphics folder. Where the other file has several nodes of the name and the XRef stores no handle, the first of them in the file is taken, with a warning. | Put the other file where the path says, below the graphics folder, or make the XRef again in 3ds Max. For a name several nodes have, rename the nodes of the other file apart. |

## Read-only materials and models

A material, or the whole scene, can be read-only. The Material panel then says why in amber under the name and greys the controls, and the slot in the Materials panel gets an orange corner. For the whole scene, the tooltip of Save gives the reason too.

| Reason | What to do |
| --- | --- |
| The `.max` file is read-only on disk: "'...' is read-only on disk (not checked out?): it is opened read-only. Make it writable (check it out): the Material panel then offers Reload, which opens it for editing." | Make it writable. When the window gets the focus back, a bar offers **Reload** (see [Files changed on disk](#files-changed-on-disk)). |
| The file was last saved by a 3ds Max other than 3ds Max 9 or 3ds Max 2010: "This file was last saved by 3ds Max 3 (Scene version 0x2004), and this version of the editor edits the materials of files last saved by 3ds Max 9 or 3ds Max 2010 only. To edit them here, open the file in 3ds Max 9 or 3ds Max 2010 and save it there ..." | Save the file once from 3ds Max 9 or 2010, or edit it in 3ds Max. |
| The editor cannot write the file back exactly: "Saving '...' is not available: a save would not give this file's Scene stream back ..." | Edit the file in 3ds Max. |
| A material of another class than NeL Material, Standard and Multi/Sub-Object: "This material is not a NeL Material: the view shows it as it exports, and it cannot be edited here." A Standard material that cannot be edited in place says the same, with the reason after it, for example "(it is the Standard material under the NeL Material '...', which sets its values)". The Material page has the button **Convert to NeL Material** for a Standard material, greyed with its reason as its tooltip where the file does not take the conversion. | Make it a NeL Material with the button (see [Converting a Standard material](#converting-a-standard-material)), or in 3ds Max. A Standard material is otherwise edited in place: see [Standard materials](#standard-materials). |
| A NeL Material saved with an old version of the NeL Material script: "A NeL Material of script version *n* exports as the Standard material it holds: open the file in 3ds Max with the current NeL Material script and save it to edit the material here." | Open the file in 3ds Max with the current NeL Material script and save it. |
| A NeL Material whose stored data does not match the definition of the NeL Material that the file stores: "The material is not read (its stored data does not match the NeL Material definition stored in the file), so it cannot be edited here." A red line under it, also in the Messages tab, says "The stored data of this NeL Material does not match the NeL Material definition stored in the file (...): its values are not read, and the view shows the default material in its place." | Open the file in 3ds Max and save it, which rewrites the material. |
| A Multi/Sub-Object inside a Multi/Sub-Object, which the exporter builds as one material. | Change it in 3ds Max. |
| A material of a model without a name, or whose name another material of the model repeats exactly. The NeL data of a material is bound to it by its name, exactly as written (see [The sidecar](#the-sidecar)). | Give the materials names of their own in the source file and export it again. |
| The sidecar of the model, or the NeL data in a glTF file, has errors: "... has errors (see the messages): the editor does not write over it." | Repair the file, or move the sidecar away, then load the model again with **Revert to Saved**, or **Reload** on the bar that appears. |
| A lightmapped material of a glTF saved from a `.max` file. | Edit it in the `.max` file and save it as glTF again. |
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
| **Node** | The name of the node. A node of an imported model whose mesh has several primitives has a row for each, "Primitive 1", "Primitive 2", and so on. A star after the name, "Crate *", marks a node whose NeL properties or name have unsaved edits, until a save; its tooltip says which. |
| **Material** | The material of the node, or of the primitive: "(no material)" for a node without one, "(default material)" for a primitive the importer gave its own, "*n* materials" for a node whose primitives have several. |
| The eye | Whether the view shows the node. Click it to hide or show the node: this is the editor's own view of the scene, never saved into the file. A node the view filter leaves out has no eye, and the tooltip of its place says why, for example "Not shown: Lights is unchecked under Show, in the toolbar or in View > Show." (see [The view filter](#the-view-filter)). |

The tooltip of a row gives the kind and class of the node, what the NeL export makes of it, its materials, and why a node takes no material (a light, a bone, an XRef, a landscape patch). What the export makes of a node also says what the view leaves out of it (see [What the editor tells you about a scene](#what-the-editor-tells-you-about-a-scene)).

A node of an imported model that has meshes but gives no shape has a red light on its icon, and its tooltip and the Messages tab say why: its name cannot name its shape file ("The node '...' gives no shape: its name cannot name the shape file, as it holds '/', which a file name cannot hold on every system. Rename the node in the source file."), an earlier node has the same name or one that differs only by letter case, or its meshes are not ones a NeL mesh can hold (for example more texture coordinate sets than it holds). The view shows the rest of the model, but the build does not export the model until the node is fixed in the source file.

![The Scene panel with a name filter, the nodes that use the selected material in bold](/graphics/material_editor_scene_filter.png)

- **Filter by name** keeps the nodes whose name holds the text, with the nodes above them, greyed.
- **Kinds** hides kinds of nodes ("Meshes and patches", "Lights", "Bones", "Helpers" and the others; **Show All Kinds**): the children of a hidden node show under the node above it. The button says how many kinds are hidden.
- **Meshes Only** lists only the nodes the view draws with the view filter as it is, as a flat list in the order of the file.

The kinds and Meshes Only are kept for the next start. The line at the bottom counts the nodes, the rows the filters show and the selected nodes.

![A character: the lights, and the bone hierarchy folded under Bip01](/graphics/material_editor_scene_bones.png)

Bones and helpers with nothing that draws under them start folded, so that a character shows its meshes and not its skeleton. Nodes that use the material selected in the Materials panel are shown in bold on an orange background (for a sub-material, the nodes of its Multi/Sub-Object).

Select nodes with a click, Ctrl and Shift as in any list; the Node page then shows their NeL properties (see [The Node page](#the-node-page)). The right-click menu has **Assign '*material*' to Selection**, **Remove Material** and **Frame Selection**, then **Hide Selected in the View**, **Show Selected in the View**, **Show All in the View**, **Unfold All** and **Fold Bones and Helpers**.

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
| Left drag on empty space | Pan (on a touchpad without a middle button, this is the pan there is) |
| Left click on a node | Select the node under the cursor |
| Left click on empty space | Clear the selection |
| Ctrl + left click | Add the node to the selection, or take it out |
| Shift + left click | Add the node to the selection |
| Alt + left click | Take the node out of the selection |
| **Escape** | Clear the selection |
| Left click or drag on the navigation cube | Turn the view, or orbit (see [The navigation cube](#the-navigation-cube)) |
| **Z** | Frame the selected nodes, or the whole scene when none is selected (**View > Frame All** always frames the whole scene, as the view shows it) |
| **F** | Frame the selected nodes (also **View > Frame Selection**) |
| **G** | Show or hide the grid (also **View > Grid**) |
| **F3** | Wireframe, and back to the shaded mode it came from (see [Display modes](#display-modes)) |
| **F4** | Shaded + Wireframe on and off |
| **Shift+Z**, **Shift+Y** | Previous and next view (also in the View menu) |
| **Home** | The home view: the whole scene from above the front left (also **View > Orientation**) |
| **1**, **3**, **7** | The front, right and top view; with Ctrl, the back, left and bottom view (also **View > Orientation**) |

The keys work while the view has the focus: click in it first. The right button does nothing in the view.

**Selecting.** A left click on a surface selects its node at once and makes the material of that face current: for a node with a Multi/Sub-Object, the sub-material of the face. Dragging on from a node does nothing more. The Scene panel, the Materials panel and the Material panel follow, and the status bar names the node and the material. A press on empty space pans when you drag, and clears the selection when you let go without moving. A hidden node, the grid and the ground of landscape zones count as empty space: a click on the ground selects its zone when you let go. A click on the icon or a line of a light, or on a line of a PACS primitive, selects its node (see [The view filter](#the-view-filter)). With Ctrl, Shift or Alt held, a click on empty space keeps the selection, and a drag does not pan. With **View > Highlight Selection** on, which is the default, the selected nodes glow orange in the view for a moment whenever the selection changes; a material selected in the Materials panel glows the same way.

![A building standing on the grid in the plane z = 0, the grid fading into the background beyond it](/graphics/material_editor_grid.png)

**The grid.** **View > Grid** (G in the view) draws a grid in the plane z = 0 under the scene, its step a power of ten that fits the size of the scene. Its lines are a little lighter than the background color (darker on a light background), every tenth line and the axes more so, and they fade into the background beyond the scene. The choice is kept.

**Texture sets.** The **Texture set** selector, 1 to 8, switches every Multi Bitmap in the view to that set, as the game switches the seasons of vegetation: set 1 shows the file of **ID 1** of the **Additionnal bitmaps** rollout, set 2 the file of ID 2, and so on; a set without a file shows ID 1, as in the game.

**Levels of detail.** The **LOD** button after **Show** in the toolbar, also **View > LOD Level**, chooses which level the view draws of the multi-LOD shapes, the nodes with a LOD list of a `.max` file or of a glTF saved from one:

| Entry | What the view draws |
| --- | --- |
| **Finest** (the default) | Every shape at its first level and in full detail, at any distance. |
| **By Distance** | The level and the detail the game chooses by the distance of the camera, with its blends between levels. The game also lowers the detail when many objects are in view, which the view does not do. |
| **Level 2**, **Level 3**, ... | One entry for each level of the deepest multi-LOD shape of the scene: that level of every shape with a LOD list (the node itself is level 1, its LOD nodes follow in the order of the list); a shape with fewer levels shows its last, and a shape without a LOD list stays at its finest. |

A level that the shape holds as a coarse mesh is drawn as a mesh with the materials of its own node: the game draws it from the coarse texture of the build, which the editor does not make. Its entry then says "(coarse mesh)", or "(coarse mesh in some shapes)", and the Export line of its LOD node ends with ", a coarse mesh level". A scene without a multi-LOD shape has **Finest** and **By Distance**, and the line "(no shape of this file has LOD levels)". Selecting a LOD node shows its level in the shapes it is a level of, while it is selected; the selector stays as it is, and the button says so, for example "LOD: Finest (level 2 of the selection)". The framing and the selection outline are those of the level shown. **Finest** or **By Distance** is kept for the next start; a numbered level holds for the file open, and the next file opens at the kept choice. The marks of **LOD Nodes** in the view filter show the levels of each shape (see [The view filter](#the-view-filter)).

**Water.** The view builds the water shape from the material as you edit it: its maps, the bump and displace scales and speeds, the height factor and the pool. The color map of a water shape (texture slot 7, ColorAlpha) is the bitmap the slot holds, whether its switch is on or off, as the NeL plug-in of 3ds Max builds it: the export gives it the matrix that takes the plane of the water to the coordinates of the map, those of the map channel 1 of the mesh through the placement and the crop of the map. With the switch on, a map that is not a bitmap gives no water shape; and a water mesh without coordinates in the map channel 1 gives none while the slot holds a bitmap. The export says either with the remedy, and the view shows the water as the export builds it. For the reflections, see Previewing on [Creating Water Surfaces](/landscape/water_create).

The view draws every model at its finest level of detail, unless the level selector says **By Distance**, at any distance (the distance beyond which the game skips a model is not applied, so a village framed from afar shows all of it), and a skinned mesh in the pose it was skinned in, without its skeleton. A multi-LOD shape is drawn at one level alone, without a blend, at any distance: its first level, or the one the level selector chooses (see **Levels of detail** above); with **By Distance** its levels and their blends follow the distance of the camera. The mesh of a LOD node is built in the space of the node with the LOD list, as the reference exporter plugin builds it and as the game places the shape (it draws every level through the default transform of that node): the level of a LOD node that is placed, turned or scaled otherwise than the node with the list stands where the game has it, for a skinned node with the list too. More generally, the matrix of a node is composed as 3ds Max composes it, in the export and in the view: the scale along its axis system first, then the rotation, then the position. A mesh through an object offset or a modifier gizmo (XForm, UVW Map, the deformers), a collision mesh, the child of such a node and a mirrored node that is also turned are placed where 3ds Max has them wherever the rotation and the non-uniform scale of a node do not commute; the lightmaps of a scene with such nodes can differ from those of earlier versions. It takes the size of its place at once, when the window or a splitter changes size and when the panel of the tabs at the bottom opens or closes. **View > Background Color...** sets the color behind the scene; the lights are under [Lighting the view](#lighting-the-view).

## The navigation cube

![The view with the navigation cube at its top right, the home button at the corner above the cube, and the axes at the bottom left of the view](/graphics/material_editor_nav_cube.png)

The cube at the top right of the view turns with the camera and shows from where you look at the scene. Its faces are labelled **FRONT** (the -Y side of the scene), **BACK**, **LEFT** (the -X side), **RIGHT**, **TOP** and **BOTTOM**. The round button at the top right corner of its box, which the cube never reaches however it is turned, is the home view. The axes in the bottom left corner of the view turn with the cube and show X in red, Y in green and Z in blue.

- A click on the middle of a face turns the view to look straight at that side. A click on the band along an edge, or on the square at a corner, turns it to the view between the faces they join: 26 views in all. The part a click would turn to lights up under the pointer, and its tooltip names the view, for example "Turn to the top front view; drag to orbit".
- A click on the home button turns back to the first view of a scene: the whole scene, framed from above the front left.
- A left drag on the cube orbits around the point the view turns around.
- A turn keeps that point and the distance to it, and is one step of the view history: **Shift+Z** goes back to the view before it.
- Only a left press on the cube or its home button is the cube's: it neither selects nor pans, and leaves the keyboard focus where it is. The other buttons and the wheel over the cube work as anywhere in the view, and the axes take no clicks.

The top view has +Y up the screen and the bottom view -Y, so +X is to the right in the front, top and bottom views. **View > Orientation** has the home view and the six straight views, with keys of the view laid out as the numeric keypad: **Home View** (Home), **Front** (1), **Back** (Ctrl+1), **Left** (Ctrl+3), **Right** (3), **Top** (7) and **Bottom** (Ctrl+7).

**View > Navigation Cube** shows or hides the cube, its home button and the axes together. It is on by default, and the choice is kept for the next start. In a small view the three are smaller, and in a very small one none of them is shown.

## Display modes

![A pier in the display modes: shaded and textured, Shaded + Wireframe, Wireframe, Checker, Textures Off, and without the selection outline](/graphics/material_editor_view_modes.png)

The display modes change only what the view draws. They are no edit of the file, and the editor keeps them for the next start.

**The selection outline.** With **View > Selection Outline** on, which is the default, the selected nodes have an orange line around them, drawn over everything, also through what stands in front of them, as in 3ds Max. A material with cut-outs is outlined where it shows. A hidden node has no outline. When the 3D driver cannot draw the outline, the status bar says so: "The *driver* driver cannot draw the selection outline of a view of ... pixels: the selection is not outlined. Choose another driver in View > Driver, or turn View > Selection Outline off."

**Surfaces.** **View > Surfaces**, or the Surfaces button of the toolbar:

| Entry | What the view shows |
| --- | --- |
| **Shaded** | The surfaces with their materials. |
| **Shaded + Wireframe** (F4) | The surfaces with their triangle edges on top, for the mapping and the density of the mesh. |
| **Wireframe** (F3) | The triangle edges alone, the ones at the back too. F3 again goes back to the shaded mode you came from. |

The edges are the triangles as the game draws them. Over the surfaces they are dark; alone they are lighter than a dark background and darker than a light one, and the grid goes with them.

**Textures.** **View > Textures**, or the Textures button of the toolbar:

| Entry | What the view shows |
| --- | --- |
| **Textured** | The textures. |
| **Checker** | A colored checker in place of each texture, at the size of that texture: a cell is 64 texels. |
| **Textures Off** | White in place of the textures: the material colors, the vertex colors and the lighting show. |

Use the checker to check the mapping:

- **Texel density.** A cell is 64 by 64 texels of the texture the surface shows, whatever the size of that texture: smaller cells on the surface mean a denser mapping. Two surfaces whose cells look the same size have the same density.
- **Stretching.** Cells that are not square show a stretched mapping.
- **Turned and mirrored mapping.** The checker runs from orange at the top left to magenta at the top right, blue at the bottom left and green at the bottom right, darker toward the bottom. A part whose colors come in another order is turned or mirrored, and a seam shows where the colors jump.

Checker and Textures Off keep the alpha of the texture they replace, so cut-outs, transparency and the specular and user color masks look as with the textures. They keep it for up to 32 million texels of the scene; beyond that, the status bar says how many textures are shown without their alpha: "Checker and Textures Off: ... shown without their alpha channel (no cut-outs, transparency or masks): ... Textured shows them as they are."

The display modes leave alone: water, which keeps its own textures; the lightmaps, which stay under the checker or alone with **Lightmaps** on; a texture that is not found, which keeps its magenta checks; the samples of the Materials panel and the thumbnails of Select Texture, which show the textures. A click picks the faces in every mode. Landscape zones take the modes too (see [Landscape zones](#landscape-zones)).

![The window with a pier selected, in Shaded + Wireframe and Checker: the Surfaces and Textures buttons of the toolbar show the modes](/graphics/material_editor_display_window.png)

## The view filter

The **Show** button of the toolbar, also **View > Show**, chooses what of the scene the view draws. Its menu has a check for each of seventeen categories, by what the export makes of the node, and two presets at its foot:

| Entry | What the view draws |
| --- | --- |
| **Exported Shapes** | What the game draws: the shapes the export writes. With **Particle Systems** and **Landscape Zones**, this is the default. |
| **Other Shapes** | Geometry the export writes no shape of: the nodes set not to export, and the nodes of a kind no export takes. |
| **Lights** | The lights of the file: an icon on every light, with its direction, its target, its cone and its range. |
| **Collision Exteriors** | The collision meshes of the exterior, in blue. |
| **Collision Interiors** | The collision meshes of the interiors, in green. |
| **PACS Primitives** | The PACS boxes and cylinders as the game collides with them, in magenta. |
| **Portals** | The portals, the openings between the clusters of an interior, in yellow. |
| **Clusters** | The clusters, the volumes an interior is divided into, in cyan. |
| **Cameras and Dummies** | An icon on every camera, dummy and target of a `.max` file: nodes the game does not draw, which a property of another node can name or an instance group place. |
| **Bones** | The skeleton the skeleton export writes: the one node named Bip01, at any depth of the scene, and every node under it. A diamond at each joint, a line from each bone to each of its children, pale yellow, and the root ringed in orange. They follow a rename that changes which node is Bip01 at once, as the Export lines of the nodes and the line of the Messages tab about Bip01 do. |
| **Bone Scale References** | A teal line from every bone that takes its scale from another node (**Bone Scale**, with the extension of its name) to that node; a red question mark on a bone whose name with the extension names no node, or several. The export tools of this project do not read these references: they are drawn as the file holds them. The lines and marks follow an edit of the reference, and a rename that changes what its name finds, at once. |
| **Radial Normal Pivots** | A violet icon on every node that a mesh names as the pivot of its radial normals, with a line to each mesh that names it; a red question mark on a mesh whose pivot names no node, or several. The export tools read these pivots, for the shapes, the vegetables, the character LODs and the meshes of a glTF saved from a `.max` file (see [Problems of the properties](#problems-of-the-properties)). The icons, lines and marks follow an edit of a **Radial Normals** row, and a rename that changes what a pivot name finds, at once. |
| **Instance Group Helpers** | A light blue icon with the three axes of the node (red, green and blue, half a metre at the scale of the node) on every node an instance group places as an instance of a shape that is not its own: a Dummy, a particle system, a flare, a node with an Instance shape. |
| **Particle Systems** | The particle systems the file places, running as the game runs them when its budget of particles is not reached (the view puts no limit on their faces), whether the animation plays or not (see [Particle systems](#particle-systems)), and an orange icon where each one is, over the scene, which a click selects. A red question mark on one the view draws none of: it names no `.ps` file (the instance group export then names its instance after the node), its file is in none of the particle folders of the project, or the file does not load; its Export line says which. |
| **Landscape Zones** | The landscape: the zones the zone export writes of the patches of a `.max` file, as the game draws them (see [Landscape zones](#landscape-zones)). Uncheck it to see what stands on the ground. |
| **Ligo Zones** | The cells of the ligo grid, 160 m squares, in light green, for a file named as a brick of the ligo export. For a brick of a `zonematerial-` or `zonespecial-` file, the cells its mask covers, also for a brick its zone properties mirror or rotate: the export turns the patches of such a brick and their tiles without moving it, and the view shows it as authored. For a `zonetransition-` file, the nine cells of the transition scheme, each with the number of its brick, 0 to 8; a cell no brick stands on has its number and its edges in red. A click on an edge selects the patch, whose eye hides its cells; a red cell has no node behind it, and a click on it selects nothing. |
| **LOD Nodes** | A row of numbered marks at every shape that has several levels: 1 for the node with the LOD list, then one for each of its LOD nodes in the order of the list. The mark of the level the view draws is bright, the others dimmer; with **By Distance** of the level selector it follows the camera. A click on a mark selects the node of that level, and the view then shows that level of the shape while it is selected (see **Levels of detail** under [The view](#the-view)). A red question mark for each name of a LOD list that names no node (the export leaves that level out) or that several nodes have (the export builds no shape of that list), after the marks of the row of the shape of the node with the list, or at that node where it gives no multi-LOD shape; a click on it selects the node with the list, whose Node page says which name. The marks follow an edit of a LOD list, and a rename that changes what a name of a list finds, at once, as the Node page and the count of the entry do; a mark an edit gives to a node the file hides starts hidden, as at the load, and its eye shows it, also through later edits. |
| **Show Everything** | Every category: the scene as 3ds Max shows it, with the lights, the collision and the markers. |
| **Show Exported Shapes Only** | What the game draws and nothing else: the exported shapes, the particle systems and the landscape zones. |

The button says what is in force: "Show: Exported", "Show: Everything", or how many categories are checked, for example "Show: 3 of 17"; its tooltip names them and those left out. Each entry counts the nodes of the scene of its category and, where the file hides some of them, how many, for example "Collision Interiors (12, 9 hidden in the file)". An entry says "(none)" where the open file holds nothing of its category, with "The open file has none." in its tooltip; one of the red question marks counts the nodes that have it, for example "Bone Scale References (78, 2 name no node)", and for the particle systems those the view draws none of, for example "Particle Systems (3, 1 not drawn)". For a kind of file the view shows nothing of the category for, the entry says "(not shown for this kind of file)", with the reason in its tooltip (see the table below). No entry is ever greyed. The filter is a setting of the view: it holds for every file you open and is kept for the next start. A filter kept by an earlier version of the editor that showed the exported shapes shows the particle systems too. It is no edit of the file and makes no undo step.

What the filter leaves out is not drawn, picked, outlined or framed: **Frame All** frames what the view shows. In the Scene panel such a node has no eye, and **Meshes Only** leaves it out.

A node that the file hides and that the export writes no shape of starts hidden in the view, as 3ds Max shows the scene: its eye is off, so a checked category can show fewer nodes than it counts. The icon of a light, of a PACS primitive or of a marker on a node the file hides starts hidden in the same way, and so does a marker that an edit gives to such a node later, as at the load; once its eye shows it, it stays shown through later edits. Its eye shows it, and **Show All in the View**, in the right-click menu of the Scene panel, shows all of them. A node the export writes is shown whether the file hides it or not, as the export writes it either way. The editor reads no layers of a `.max` file: a node that is not hidden itself but sits on a layer the file hides is shown here, where 3ds Max does not show it.

- **Collision meshes** are drawn in the look of their kind, not with their materials: one flat color, blue for the exterior and green for the interiors, translucent, both sides, lit by the lights of the view so that their form reads. A click on one selects the node alone: it shows no material.
- **Lights** are drawn over the scene: an icon of their kind (directional, point, spot, ambient) in the color of the light, at one size on the screen at any distance, with the handles the export reads of the light. A point light shows its range as a ring where its attenuation ends (10 m for a light without attenuation, as in the game); a spot its cone, with the circles of its hotspot and falloff; a directional light an arrow; a light with a target the line to it. The selected light is drawn brighter, and a point light then also shows its range upright and where its attenuation begins. A light no export reads has its icon dimmed. What a surface covers is drawn faintly, so that a light inside a lamp is found.
- **PACS primitives** are drawn as the game collides with them: upright whatever their node is turned by, a box turned about the vertical axis only, with a cross on its floor. A primitive the export does not write, because it is under a modifier or because the export cannot place it, is not drawn: the Export line of the Node page, the place of its eye in the Scene panel and the Messages tab say why.
- A click on the icon or a line of a light, or on a line of a PACS primitive, selects its node, and **F** frames it, a light with its range. The icons and lines of the lights and of the PACS primitives are drawn over the scene only: no export writes them, and they cast nothing in the lightmap preview.
- The nodes set not to export are drawn with their materials, like any mesh. The portals and the clusters are drawn in a look of their own, as the game draws neither: translucent, yellow for a portal and cyan for a cluster, with no material to pick, as for the collision meshes.
- The icons, the lines and the diamonds of the other categories (the cameras and dummies, the bones, the references by name, the instance group helpers, the icons of the particle systems, the cells of the ligo grid and the marks of the levels) are drawn over the scene only: no export writes them, they cast nothing in the lightmap preview, and a click on one selects its node, as for a light. The eye of a node in the Scene panel hides them all, and a node may have several, of different kinds, each shown by the category of its own kind.
- A node of the skeleton is drawn where the walk of the skeleton export places it. A node neither that walk nor the placement of the instance group, PACS primitive and zone exports places, such as one under a part of a biped that is not under Bip01, has no marker, and says why on the Node page and at the place of its eye in the Scene panel. A Look At node whose target hangs under a part of a biped is placed by the walk of its own tree. What the editor cannot read of the transform of a node it places (a marker, a light, a PACS primitive, a particle system) is a warning in the Messages tab, once for each node and each part not read, with what to do: "The node '...' is placed without part of its transform: ... The view places it so, as the exports that place nodes by this matrix (instance groups, PACS primitives, lights) do."
- A node named as a part of a skeleton (its name, or the name of the top node of its tree, starts with Bip) that the walk does not reach says on its Export line that it is not under Bip01 or, in a file without a node named Bip01 or with several, that the skeleton export writes nothing of the file.

For a model other than a `.max` file, the categories show:

| Category | A glTF saved from a `.max` file | Any other model |
| --- | --- | --- |
| **Exported Shapes** | The shapes the export writes. | The shapes the export writes. |
| **Other Shapes** | The nodes set not to export. | The nodes its NeL properties set not to export. |
| **Collision Exteriors**, **Collision Interiors** | The collision meshes of the `.max` file. | The nodes its NeL properties make collision meshes. |
| **Portals**, **Clusters** | The portals and clusters of the `.max` file. | The nodes its NeL properties make portals or clusters. |
| **Lights** | Nothing: the glTF holds its lights only in the data the conversion built (see [glTF files saved from a .max file](#gltf-files-saved-from-a-max-file)). | The lights its import reads. |
| **PACS Primitives** | Nothing, for the same reason. | Nothing. |
| **LOD Nodes** | The levels of its multi-LOD shapes, as its export builds them (no question marks). | Nothing: "The editor shows these for a `.max` file only." |
| **Particle Systems** | Of a glTF of the layout 6, the particle systems its nodes name, found in the same particle folders, running where its nodes are, counted, and said and followed on disk as for a `.max` file; no icon. Of an earlier layout, nothing, and the Messages tab says why. | Nothing: "The editor shows these for a `.max` file only." |
| **Cameras and Dummies**, **Bones**, **Bone Scale References**, **Radial Normal Pivots**, **Instance Group Helpers**, **Landscape Zones**, **Ligo Zones** | Nothing: "The editor shows these for a `.max` file only." | The same. |

A glTF saved from a `.max` file is drawn as its export builds it: its water shapes, flares, remanences, MRMs and wind trees, and its multi-LOD shapes with their levels, the level selector and the marks of **LOD Nodes**, as for the `.max` file. A skinned shape keeps its skin and is drawn without a skeleton at the pose it was skinned in, while the view of the `.max` file draws a rigid build of it. A file the export refuses shows no shape; the Messages tab says why, and says what the export says of its nodes ("The export: ...").

## Playing

**View > Play Animation**, or Play on the toolbar, plays the animations of the scene: those of its nodes and of its texture placements, as the game plays them (a texture placement plays where its material exports its texture matrix, on a node that exports its animated materials: **Export animated materials**, and in a `.max` file **Allow automatic animation**), such as the moving texture of a waterfall. A glTF saved from a `.max` file plays the default animation it holds of each node flagged for automatic animation, as the shape process wrote it.

**View > While Playing**, also the arrow beside Play on the toolbar, chooses what moves by itself while the animation plays:

| Entry | What moves |
| --- | --- |
| **Water** (on by default) | The bump and displace maps of the water scroll at the speeds of its material. |

The choice is kept for the next start. Play is there in a scene without animation too when something in it would move while playing, such as water; its tooltip then says "The scene has no animation: Play moves what moves by itself in it (View > While Playing: Water)". When nothing would move, Play is greyed, and its tooltip says why, for example "The scene has no animation to play, and nothing in it moves by itself". While the scene has an animation, or shows something a check of **While Playing** would move, the arrow beside Play stays usable even when Play is greyed: in a scene with water and no animation, taking the **Water** check off greys Play, and the same menu puts the check back. When nothing in the scene could move, the whole button is greyed.

A mesh with the **Wind Tree** vertex program (see [Editing the properties](#editing-the-properties)) bends in the wind of the scene while the animation plays, and stands still otherwise. It has no check of **While Playing** and gives Play nothing to play: in a scene of such trees alone, without an animation or water, Play is greyed and the trees stand still.

Some things move in a still view, as in the game, whether anything plays or not: a flare fades in and out, and so do the shadows, and the particle systems run. The view draws a flare with its own textures; a texture of a flare that is not found is said in the status bar and the Messages tab when the scene opens, as for a material.

## Particle systems

The view runs the particle systems of a `.max` file as the game runs them: the fires, the smoke, the falling water, the sparks. Each node of a NeL particle system object names a `.ps` file. The game finds that file by its name alone, in the folder the build copies every `.ps` file of the project to; the view finds it by its name too, the case of its letters aside, in the particle folders: the folders the `PsSourceDirectories` of the projects of the build workspace list (`<project>\leveldesign\workspace\...\directories.py`), whose `.ps` files the build copies without their subfolders. The instance group export does not use these folders: it reads the file at the path the node stores, in the graphics folder. A project without a build workspace has no particle folders. The folders of the path stored in the node are not used. When several files of the particle folders have the name, the view shows the first, in the order of the projects and of their lines, and the Export line of the node and the Messages tab say so: "Node '...': several files of the particle folders are named ...: '...' and '...'. The ps process of the project '...' copies them into one folder of the game data: it keeps the file of the folder it lists first, '...', until another of them changes after that copy, which then replaces it at the next export. The view shows '...', of the folder listed first." For files of several projects, the middle sentence is "The ps processes of several projects copy them into folders of the game data of their own, and the game finds the shape by its name in one of them." The remedy: "Keep one file named ... in the particle folders."

The particles take their textures from the texture folders of the project, as a material does; a texture that is not found is drawn with the magenta checks and said in the Messages tab. Each system runs from the moment the scene opens, whether the animation plays or not, and is drawn up to its view distance from the camera, as in the game. A node the file hides shows its system, as the instance group export writes it either way. Unchecking **Particle Systems** in **Show**, or hiding the node in the Scene panel, takes the system away, with the lights it gives; showing it again starts it again. When an edit gives a node the file hides a marker that starts hidden (see [The view filter](#the-view-filter)), its particle system leaves the view with it until the eye of the node shows them.

The lights of a system light the scene around it, as in the game. What the view does not show as the game does is said once for each file in the Messages tab, as notes of "Particle system '...'": its sounds ("the view plays none of its sounds: the editor has no sound."), the global values the game gives a system while it runs (a user parameter that takes a global value stays at 0, and a force or emitter that follows a global vector, such as the wind of the weather, has it at zero), and the shapes of its mesh particles, which the editor does not read (NeL draws its stand-in, a cube). A system that ends once its particles are gone ends in the view too: "uncheck and check Particle Systems in Show to play it again".

The Export line of the node says what the instance group export writes of it and the file the view shows: "a particle system of '...', which an instance group places as an instance of the shape '...': the view shows '...'". A system the view draws none of has the red question mark of **Particle Systems**, and its Export line and the Messages tab say why:

| Case | What is said | What to do |
| --- | --- | --- |
| The node names no `.ps` file. | "a particle system that names no .ps file (the instance group export names its instance after the node)" | Give the node a `.ps` file in 3ds Max. |
| Its file is in none of the particle folders. | "Node '...': its particle system '...' is in none of the *n* folders of PsSourceDirectories of the build workspace ('...'), so the view draws none." | "Put ... into one of those folders, or give the node a .ps file of this project in 3ds Max." |
| Its file is in a folder no list names (a subfolder of a particle folder, another folder below `graphics\sfx`). | "Node '...': its particle system '...' is in none of the *n* folders of PsSourceDirectories of the build workspace ('...'): '...' is in a folder no list names, which the ps process does not copy into the game data, so the game has no shape of that name and the view draws none." | "Put ... into one of the particle folders, or list its folder '...' in PsSourceDirectories of a project's directories.py in the build workspace." |
| The file does not load. | "Node '...': its particle system is '...', which does not load (...), so the view draws none." | "Save it again from the particle editor (Object Viewer)." |
| Its system does not load. | "Node '...': its particle system is '...', whose system does not load (...), so the view draws none." | "Save it again from the particle editor (Object Viewer)." |

What the node says follows the file while the scene is open. A file fixed on disk is drawn, and its red question mark, its Export line and its message go. A file that breaks keeps the system read last, without the mark; its Export line and the Messages tab say "...: the view keeps the particle system it read last until the file is back and loads".

The view draws the particle systems of a `.max` file, and those of a glTF saved from a `.max` file in the layout 6 the same way: such a glTF names the `.ps` file of each node, which the view finds in the same particle folders and runs where the node is; its Export line, its red question mark and the Messages tab say it as above and follow the file while the scene is open. Only the remedy that gives the node another file differs: "... or give the node a .ps file of this project in its .max file and save that as glTF again." No icon is drawn for them. A glTF of an earlier layout holds the node of each particle system but not its file, which is in the instance groups the conversion built and the view does not read; the Messages tab says so. Another model has no particle systems.

## Panoply colors

The build makes the color variants of the character textures with its panoply: one file per skin, user color, hair and eye color, which the game picks for each character and item. The **Panoply** drop-down beside **Texture set** shows the textures of the scene in one of these variants. Only the view changes: nothing is saved, and nothing goes into the undo history.

![The Panoply drop-down of a Fyros armor: Off, then the colors of the Skin and of the User color](/graphics/material_editor_panoply_menu.png)

![A Fyros armor with the panoply colors off, in FY U3, FY U7 and ZO U8](/graphics/material_editor_panoply.png)

- **Off** shows the textures as they are.
- Below it comes a section for each color slot the textures of the scene have, with the colors the panoply defines for it, named as the game names them: **Skin** (FY, MA, TR, ZO), **User color** (U1 to U8, the color of the item), **Hair** (H1 to H6), **Eyes** (E1 to E8).
- Choosing a color of one slot keeps the colors of the others. A slot you never chose shows its first color, as the game does for a slot it is not told.
- The drop-down shows the variant shown, for example "FY U3", or **Off**. The choice is kept for the next start.

The colors come from the panoply settings of the build workspace of the project: the panoply folders of each `directories.py`, the configuration files they name, and whether the project is built (`projects.py` and `process.py`). They are calculated in the background as the build calculates them; each texture shows its variant as soon as it is ready, and the texture as it is until then. Choosing a color takes the textures and the masks as they are on disk then, and opening the scene again also reads the panoply settings again.

**Magenta checks** in place of a texture mean that the build would make no file of this variant for it, so the game would have none: a mask of another size than its texture, a compressed mask, a color the panoply of that texture does not define, or a texture after the one where the build stops. A texture whose panoply settings cannot be read is shown as it is.

The tooltip of the drop-down says what is shown: how many textures are in the chosen colors, how many are still being calculated, how many show magenta checks and how many are shown as they are, each with the first reason. The tooltip of a texture slot in the Material panel, and of each ID of a Multi Bitmap, ends with a line on that texture, for example "Panoply colors: shown as ..., as the build writes it.", "Panoply colors: magenta checks. ..." with the reason, or "Panoply colors: shown as it is. ..." with the reason.

The drop-down is greyed when the scene has no texture a panoply takes, and its tooltip says why: no scene, a scene in no project, a project without a build workspace, a workspace without a panoply, no texture of the scene in a panoply folder, or textures without masks.

# The Materials panel

The Materials panel, in the **Materials** tab at the bottom of the window, shows every material of the file, as sample slots: a sphere drawn by NeL with the material, under a light of its own, with the name under it. A water material shows its day environment map. The sample of a NeL Material or of a Standard material, edited in place or read-only, shows its maps as the objects of the file show them, with what their meshes carry in their UVs: in a `.max` file, the crop of each map and, where the material does not export its texture matrix, its placement (see [The placement of a map](#the-placement-of-a-map)); in a glTF saved from a `.max` file, the same as the conversion baked it (the crop alone in a glTF of an older layout, see [glTF files saved from a .max file](#gltf-files-saved-from-a-max-file)). The meshes of any other model have the UVs of the model file, and its samples show the materials as they are. The line at the top has **Assign to Selection**, **Remove Material** and the count of materials.

![The Materials tab: plain materials of the nodes, the group of a Multi/Sub-Object with its sub-materials, each with the ID of its slot, and the slots of that Multi/Sub-Object beside the samples](/graphics/material_editor_materials_groups.png)

The materials come in two sections:

- **On Nodes**: the materials the nodes of the scene use. The LOD nodes of a multi-LOD shape are among them: each level takes the materials of its own node, as the export builds the shape.
- **Not on a Node**: the materials the file holds that no node uses. In a `.max` file these are the materials of the material editor's sample slots, of the scene material library, or of an object such as a modifier; in a glTF, the materials no primitive uses. This section starts folded and stays as you leave it.

Each Multi/Sub-Object is a group of its own, with an orange bar on its left: its name and number of slots, the Multi/Sub-Object itself, then each sub-material in a slot of its own, with the **ID** of its slot on the sample. A sub-material is the same material wherever it is listed: an edit of it is an edit at every place it is used. Click the arrow or the title of a group to fold it to its title. A group of more than 40 slots, and every group of a file whose groups hold more than 400 slots in all, starts folded; selecting a material that only a folded group shows opens that group.

![The Materials panel of a large file: the plain materials of the nodes, then every Multi/Sub-Object group folded to its title](/graphics/material_editor_materials_folded.png)

The marks on a slot:

| Mark | Meaning |
| --- | --- |
| Three small stacked squares, top right | A Multi/Sub-Object. |
| An orange number, top left | The ID of the slot of a sub-material in its Multi/Sub-Object. |
| A red circle with "!", bottom left | The material has a problem, such as a texture not found (the view shows its magenta checks), or its sample cannot be drawn. The tooltip says what. Information alone gives no mark, such as a setting of a placement that the export leaves out as the NeL plug-in of 3ds Max does. |
| An orange triangle, bottom right | The material cannot be edited; the Material panel says why. |
| A dimmed sample and name | A slot of a Multi/Sub-Object that is switched off. |
| A dashed circle with three dots | The sample is still being drawn. |

![Sample slots whose samples are still being drawn](/graphics/material_editor_materials_pending.png)

The tooltip of a slot gives the name, the kind (**NeL Material**, **Standard** or **Multi/Sub-Object**), the ID of its slot, where it is used, its problem, and the reminder that it can be dragged onto a node.

Selecting a slot makes its material current: the Material panel shows it, and the Scene panel marks the nodes that use it. The selection of nodes stays as it was.

![A Standard material of the sample slots selected under Not on a Node: the Material panel says where it is held and why Convert to NeL Material is greyed for it](/graphics/material_editor_not_on_a_node.png)

## The Multi/Sub-Object panel

When the current material is a Multi/Sub-Object, or one of its sub-materials, the **Multi/Sub-Object** panel at the right of the samples, in the Materials tab, lists its slots in the order the exporter uses: a sample, the **ID** of the slot, a button with the name and kind of the sub-material, and the **On/Off** switch where the slot has one. Click a button to edit that sub-material; the Material panel then shows "(*Multi/Sub-Object*, ID *n*)" beside its name. **Number of Materials** and the switches are shown but not edited: they are changed in 3ds Max. The splitter between the samples and the panel sets their widths, which the editor keeps; for other materials the panel is not shown and the samples take the whole tab, and the selected sample stays in sight when their width changes.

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

## Textures and particle systems changed on disk

The files the view reads besides the scene are watched while the scene is open: the texture files of its materials, of its flares and of the particles of its particle systems, and the `.ps` files of its particle systems. When one is written, replaced (as an image editor saves, writing another file and renaming it), or deleted and made again, the view takes it as it is now, a moment after the program that wrote it is done with it: the materials that read it are drawn again, with their samples and the Material panel, a particle system reads its file again, and the Messages tab follows. The scene stays open as it is: its edits, its undo history, the camera, the selection and the eyes of the nodes. The status bar says "*file* changed on disk: the view shows it as it is now". Of a particle system file the view does not draw as it is now, the status bar and the log say what the view shows meanwhile, in the words of the node: "the view keeps the particle system it read last until the file loads" (or "until the file is back"); "the view draws none until the file loads", for a file that appeared where none was found, or a system that never loaded; "the view shows '*file*', the file of its name in another particle folder", when the file is gone and another of its name loads; and when that other file does not load either, that it does not, with why, "so the view draws none". On **Revert**, or on **File > Open** of a model that names a file the open one names, a change written after the new load read the file is taken once the new model is shown.

A texture file that is deleted shows the magenta checks, or the file the texture folders give for its name, and its material says it is not found, until the file is back: "'...' is no longer on disk (...): the view shows magenta checks in its place until it is back, or the file the texture folders give for its name." A `.ps` file that is deleted, or written so that it does not load, leaves the view with the system it read last, and the status bar and the Messages tab say so until the file is back and loads. A `.ps` file that is gone is looked for again in the particle folders, and another file of its name there is shown.

A texture or a `.ps` file the view looked for and did not find is watched for too, and shown when it appears: a `.ps` file of the name in a particle folder; a texture of the name, or of its stem with png, tga, dds or jpg, in a texture folder of `graphics\nel.cfg`. The view draws the `.ps` file of the first particle folder that has the name, as a load finds it: a file of the name that appears or comes back in a folder listed before the folder of the file the view reads is taken in its place.

Not watched: the folder of the path of a texture not found, outside the texture folders (taken at the next change of another file, or at **Revert to Saved**), the scene file itself (see [Files changed on disk](#files-changed-on-disk)), the `.max` files its XRef objects show (a changed one is read again at the next load, **Reload** or **Revert to Saved**), the tile bank and the tile textures of the landscape and the textures of the casters of its lighting (**Revert to Saved** reads them again), the masks of the panoply colors, which are taken at the next change of a texture or of the colors, and the shapes of mesh particles. A file on a network drive may give no notice of its changes, and is then not taken.

That a file being written is not taken half written rests on the system. On a local NTFS disk the change is seen when the program writing it closes it. A program that closes and opens the file again between its parts, or a network drive, can give a file half written, which is then read as it is. A change that keeps the size and the time of a file is not seen. The watch of a `.ps` file starts from the file as the scene's load read it, so a `.ps` file saved while the scene opens is taken; the watch of a texture starts from the file as it is when the watch starts, a moment after the scene is shown, so a texture saved in between is not taken. While the scene is open, the parent folders of the folders that hold the files the view reads cannot be renamed (Windows refuses), and renaming such a folder itself is not noticed: the view keeps what it read of its files, which are no longer followed until the scene is opened again.

# Assigning materials

To give a material to nodes:

1. Select the nodes, in the Scene panel or in the view. Selecting a node makes its own material current.
2. Then click the material in the Materials panel. The selection of nodes stays.
3. Press **Assign '*material*' to Selection** at the top of the Materials tab, or use **Edit > Assign to Selection** (Ctrl+Shift+A) or the right-click menu of the Scene panel.

Select the nodes first and the material second: a node selected after the material makes its own material current again. The panel at the right shows the Node page while you select the nodes, and the Material page once you click the material. The button and the menu entry name the material they give; when they are greyed, their tooltip says why, for example "No node is selected: select nodes in the Scene panel or in the view." **Remove Material** takes the material away from the selected nodes.

You can also drag a sample of the Materials panel onto a row of the Scene panel, or onto a surface in the view. The row, or the node under the cursor, is highlighted while the drag is over it, and the status bar says what a drop would do ("Drop to assign 'warschool' to 'Fy_bt_sheriff_ok_ascen'") or why the node cannot take it.

![A material dragged over a row of the Scene panel: the row is highlighted, and the status bar says which node a drop gives it to](/graphics/material_editor_drag_over_node.png)

![After the drop: the node shows its new material in the Scene panel and in the view](/graphics/material_editor_after_drop.png)

Each assignment is one undo step, named after the material and the nodes ("Assign 'warschool' to 'Fy_bt_sheriff_ok_ascen'"). The view builds the nodes again at once.

| File | What an assignment writes on save |
| --- | --- |
| `.max` | The material of the node. A node takes one material; a Multi/Sub-Object gives its faces theirs. Nothing is added to or removed from the scene: a material no node uses any more stays in the sample slots and the scene material library, and a node without a material exports with the exporter's default material. |
| glTF (`.gltf`, `.glb`) | The material of the primitive, in the glTF file itself (its plain glTF material index), wherever the NeL data is kept: with the NeL data in the sidecar, a save writes both files (see [NeL data in a glTF file](#nel-data-in-a-gltf-file)). A material assigned to a node goes to each of its primitives; to give one primitive its own, drop on its "Primitive *n*" row, or on its surface in the view. Nodes that show the same mesh take it together, and the undo step names them. A read-only glTF file refuses the assignment at once: "'*file*' is read-only, and a material assignment is always written into the model file (the material of a primitive is a part of the glTF, wherever its NeL data is kept): make it writable (or check it out) first." |
| Other formats (OBJ, FBX, ...) | Refused for now: "The materials of the primitives of a model of this format are a part of the model file, which the editor writes only for glTF models: assign the material in the modelling tool and export again." |

Other refusals give their reason in the tooltip or the status bar. Among them: a node that takes no material (a light, a bone, a helper, a landscape patch), a node that shows an object of another file (an XRef), a glTF saved from a `.max` file ("Assign it in the .max file and save it as glTF again."), taking the material away from a glTF primitive ("The material of a glTF primitive cannot be taken away here: ... Give it another material instead."), and a material that no primitive of the glTF uses ("No primitive uses this material, so it is not read with the model and the view cannot draw a primitive with it. Use it on a primitive in the modelling tool first.").

![A glTF model with one row per primitive, each with its material](/graphics/material_editor_gltf_primitives.png)

# Editing a material

The Material panel edits the current material: the one selected in the Materials panel, else the material of the selected node. At its top:

- **The name.** Type another name and press Enter to rename the material (one undo step); Esc puts the name back. A material of a `.max` file takes any name the file can store, the name of another material included. A material of another model is bound to its NeL data by its name, so the field is read-only, and its tooltip says "A material of a model file is bound to its sidecar entry by its name: rename it in the source file."
- **Where it is used**, for example "On 'Crate'", "On 3 nodes", "Sub-material 1 of 'exterieur'", or "Not on a node: held by the sample slots of the 3ds Max Material Editor".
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
- The triangle at the left of the button opens the placement of the slot under it: **Offset**, **Tiling** and **Angle** for U and V, the W angle, **U Tile** and **V Tile**, **Map Channel**, and **Crop** with its U, V, W and H. The angles are in degrees. What the export makes of the placement is under [The placement of a map](#the-placement-of-a-map).

![The right-click menu of a map button](/graphics/material_editor_map_button_menu.png)

![The placement of a texture slot, opened under its map button](/graphics/material_editor_placement.png)

A chosen texture is stored as `R:\graphics\<path in the graphics folder>`, in the case of the file on disk, whichever drive letter the graphics folder has on your machine. The file has to be inside the graphics folder: a file from elsewhere is refused with "is not inside the graphics folder"; copy it into the graphics folder and choose it from there. The NeL Textures rollout reminds you that the game takes TGA or DDS files.

An empty slot of a `.max` file takes no new texture map: "Texture *n* has no map: add a Bitmap to the slot in 3ds Max, then choose its file here." In the slot of another model, choosing a file makes a bitmap.

## The Select Texture dialog

![The Select Texture dialog: the texture folders of the build workspace grouped by project, the project that exports this scene first with the marks of its lists, and the thumbnails of the selected folder](/graphics/material_editor_select_texture.png)

On the left, the texture folders, grouped:

- The projects of the build workspace, each with the texture folders it lists. The projects that export the scene come first, open and marked "exports this scene"; the others are folded. Each folder carries the marks of its lists: **map**, **uncompressed**, **panoply**, **water**. A folder that is not on disk is greyed and marked **missing**; its tooltip says why.
- **Texture search paths of nel.cfg**: the folders of `graphics\nel.cfg` that no project names.
- The folder of the model, marked "folder of the model".
- **Browse folders...**, which shows a tree of the graphics folder to pick any folder of it.

The folders of the build workspace come from the `directories.py` files of `<project>\leveldesign\workspace`, the same lists the build reads. The editor reads them as text and runs nothing; an entry it does not understand is left out, and the dialog says how many were left out, with **Show them** for the list. **Filter folders and projects** narrows the list, and **Refresh** reads the workspace and the folders again. Without a workspace the dialog says so and lists the folders of `nel.cfg`.

On the right, the textures of the folder, with **Filter by file name** above them. The line at the bottom counts them, and the thumbnails still being made. **Select**, Enter or a double click takes the texture; **Cancel** leaves the slot as it was.

**Split RGB and Alpha**, right of the filter, shows each texture as two pictures side by side: its color as stored, without its alpha, so that you see the color under transparent texels too; and its alpha channel in grey. Many alpha channels hold a mask, such as the specular mask, which you see this way. Off, each texture is one picture, its alpha shown as transparency over checks. The switch is kept for the next start.

![Select Texture with Split RGB and Alpha: the bark textures without alpha marked "no alpha", the branches with their alpha in grey](/graphics/material_editor_select_texture_split.png)

- A texture without an alpha channel shows a hatched box marked **no alpha** in place of its alpha, so that it is not taken for a texture with a full alpha.
- A grey texture of 8 bits shows a hatched box marked **no color** in place of its color: NeL loads such a file as an alpha channel without color, and the game draws it black with its grey as transparency. Off, the dialog shows it that way too.
- The tooltip of each texture says "With an alpha channel", "No alpha channel", or "A grey picture: NeL loads it as an alpha channel, without color".

![Grey mask textures with Split RGB and Alpha: "no color" beside their alpha](/graphics/material_editor_select_texture_no_color.png)

The title names the slot: "Select Texture: Texture 1", or "Select Texture: Texture 1, ID 2" for an ID of a Multi Bitmap. The dialog opens on the folder of the slot's file with the file selected, or else on the folder you used last, and keeps its size. Thumbnails are made in the background and kept in a cache in your user profile, so a folder opens fast the next time.

## The Color Selector

![The Color Selector: the hue and blackness field with the whiteness strip, the Red, Green, Blue, Hue, Sat and Value sliders, the New and Original swatches, Reset and Close](/graphics/material_editor_color_selector.png)

The **Color Selector** is the color selector of the older versions of 3ds Max: the hue and blackness field with the whiteness strip beside it, the **Red**, **Green**, **Blue**, **Hue**, **Sat** and **Value** sliders with their spinners (0 to 255), the **New** and **Original** swatches, **Reset** and **Close**. Its title names the swatch, for example "Color Selector: Diffuse".

- The material and the view follow the color while you move it.
- **Reset**, or a click on **Original**, returns to the color the swatch had when the dialog opened on it.
- The dialog stays open beside the window, and there is only one: clicking another swatch moves it there.
- Everything you do in it, until you close it or move it to another swatch or another material, is one undo step.

The Lights tab uses the same dialog for the colors of the lights.

## Values animated in the file

In a `.max` file, a parameter can be driven by an animation controller instead of a stored value. The exporter reads an On/Off controller, and a Linear or Bezier Float controller, at frame 0. The editor shows and edits that value, and a line under the material's name says so, for example "Diffuse color: driven by a Bezier Float controller: its value at frame 0 is used" ("an On/Off controller" for a switch). A save writes the new value at frame 0:

- an On/Off controller keeps its toggle frames, so the states after them are inverted too;
- a Float controller changes the key that gives the value at frame 0. A value at frame 0 that lies between two keys cannot be edited.

The save lists what it did as a note (see [Notes after a save](#notes-after-a-save)). A parameter driven by another kind of controller is greyed: the exporter does not read it, so an edit would not reach the game.

The texture placement of a slot can be animated too (offset, tiling and W angle with keys, as for a waterfall). Its spinners are greyed, and the reason says whether View > Play Animation moves the texture. In a NeL Material that exports its texture matrix: "... is animated in the file (*n* keys): View > Play Animation plays it on a node that exports its animated materials (Export animated materials, and in a .max file Allow automatic animation); its keys cannot be edited here." In any other material: "... is animated in the file (*n* keys), but the material exports no texture matrix: View > Play Animation does not move it, nor does the game; its keys cannot be edited here." The export takes such a coordinate at frame 0 (see [The placement of a map](#the-placement-of-a-map)). In a material that does not export its texture matrix, that value is baked into the UVs of the mesh and the texture does not move in the game: the tooltip of the placement rows says so after the reason, for a NeL Material with what to turn on to export the animation (**Export texture matrix**, and **Export animated materials** on the nodes that show the material, in the **Animation** rollout of the Node page), and the Material panel of a NeL Material has a warning (see [The placement of a map](#the-placement-of-a-map)). With **Export texture matrix** on, the tooltip says that the texture matrix starts at the value at frame 0 and that the animation moves it on a node with **Export animated materials**, the texture staying still on any other node. For the Diffuse map of a Standard material, which has no texture matrix, it says that the texture does not move, and that a NeL Material with **Export texture matrix** exports the animation. A U or V angle with keys is animated by no export: the tooltip says that its value at frame 0 goes into the texture coordinates, or into the texture matrix of a material that exports it, and that the texture does not turn. These sentences are those of a `.max` file. For a glTF saved from a `.max` file, the tooltip says that the value at frame 0 is in the texture matrix, or in the UVs the conversion baked (nowhere, in a glTF of an older layout), and that the animation is the default animation the glTF holds as the conversion built it, which the keys shown do not build again: change it in the `.max` file and save that as glTF again. For another model file, the value at frame 0 is in the texture matrix or applied nowhere, and the tooltip says that the export of a model file writes no animation of its materials, so the texture does not move in the game.

The editor shows a scene file at the frame it was saved at: the frame the time slider was on when the file was saved, as it was on screen then. For a file saved at frame 0, as almost every file is, that is frame 0, and everything above applies as written. For a file saved at another frame, the Messages tab says so when the file opens and the status bar says "open at frame 50": the view, the samples, the Node page and every export show and write the values of that frame, and the notes of an animated value say "its value at frame 50 is used". A build that runs the NeL plug-in of 3ds Max from a script opens every file at frame 0 and exports it there, so its exports of such a file differ from the editor's: save the file at frame 0 for the two to agree, or look at it with **View > Show Frame 0** (below). Where the file does not hold the value of a controller with keys at the saved frame, the editor does not guess: the node is left out of the view, or the material is not read and the view shows the default material in its place, with an error naming the node or the material, the controller and the frame; the export fails on the same. In such a file the keys of an animated value cannot be edited.

**View > Show Frame 0** shows a file saved at another frame as that build exports it. The file is read again at frame 0, as Revert reads it, so the shapes, the materials, the samples and the notes of the Node page are those of frame 0. The status bar says "open at frame 50, shown at frame 0", and **Export Scene**, **Export Scene and Lightmaps** and **Save As glTF** run the export tools with `--frame 0`. Choose the command again to go back to the frame the file was saved at. Save or revert your edits first, as the file is read again. The choice belongs to the open scene only: it is not written into the file, and every open starts at the frame the file was saved at. The keys of an animated value of such a file are edited at neither frame, because the file keeps the values of its saved frame. A file saved at frame 0 has nothing to switch, and a file that stores no time can be shown at frame 0 too. The export tools take the same choice as an option: `--frame <n>` reads the scene at frame *n* instead of the frame it was saved at.

## The placement of a map

The placement of a texture slot, its offset, tiling and angles, goes into the shapes in one of two ways, as the NeL plug-in of 3ds Max exports it:

- With **Export texture matrix** on, it is the texture matrix of the stage, which the game applies to the texture; an animation of the placement (its offsets, tilings and W angle; no export animates a turn about U or V) moves it on a node with **Export animated materials**, in the **Animation** rollout of the Node page (the shape process writes the animation of a node with **Allow automatic animation**); that row has a note on a node of a `.max` file where the animation does not play (see [Editing the properties](#editing-the-properties)). The UVs of the mesh carry the crop alone.
- Otherwise, in every Standard material and in a NeL Material with **Export texture matrix** off, the export bakes it into the UVs of the mesh, and the crop after it. A placement at its defaults leaves the coordinates of the map channel as the file stores them, before the crop.

In a `.max` file, an edit of the offset, the tiling or an angle of a map whose placement is in the UVs builds the shapes that show the material again, as an edit of the crop does, and so does switching **Export texture matrix**: the view shows the map as the shapes of the export have it, and its sample shows it the same way (see [The Materials panel](#the-materials-panel)). In other models the placement in the UVs is part of the mesh (see [Parameters that are part of the mesh](#parameters-that-are-part-of-the-mesh)).

Every map of a mesh is exported with its placement, including a map that a texture slot of a NeL Material holds alone, which the Standard material under the NeL Material does not show. The NeL plug-in of 3ds Max exports it too; shapes of the game data that were exported from 3ds Max can lack the placement of such a map, and differ there from the shapes the export tools write. The color map of a water shape takes its placement and crop into the matrix of the map instead: see Water under [The view](#the-view).

A coordinate driven by a Linear Float or Bezier Float controller is taken at frame 0: between two keys, at the value between them for a Linear Float controller and at the earlier key for a Bezier Float one (see [Values animated in the file](#values-animated-in-the-file)). A coordinate driven by another controller has its default: 0 for an offset or an angle, 1 for a tiling.

**What does not reach the game as the file has it.** Where the export does not give a map the placement its rows show, the tooltip of those rows (the offsets, tilings and angles, and the map channel) says so after their own text, for a texture slot of a NeL Material and for the Diffuse map of a Standard material. The Material panel of a NeL Material lists the same under its name, as information or as a warning, except a shared map channel, which only the rows say; the Messages tab lists these lines too for a material that a node of the view shows, as the view builds that material when the scene opens:

| In the file | What the export does | In the Material panel |
| --- | --- | --- |
| A mirror, an Environ mapping with its UVW axes, or a Texture mapping other than the map channel (planar from object XYZ or world XYZ, the vertex color channel) | Puts the map on its map channel with its offset, tiling and angles alone, as the NeL plug-in of 3ds Max does: a mirrored map is not mirrored. | Information: there is nothing to put right, and the material gets no mark in the Materials panel. |
| Real-world scale, or UVW axes other than UV on a Texture map | Leaves it out. The NeL plug-in of 3ds Max puts it into the UVs, so its shapes differ. | A warning. |
| Noise, **Show Map on Back** off, or a bit of the placement that no setting is known to set | Leaves it out. What the NeL plug-in of 3ds Max makes of it is not known. | A warning. |
| An animated coordinate, in a material that does not export its texture matrix | Bakes its value at frame 0 into the UVs: the animation is not exported. | A warning. |
| A coordinate driven by a controller the export does not read: any but a Linear Float or Bezier Float controller | Uses its default. | A warning. |
| A texture on the map channel of an earlier texture of the material, with another placement or crop | The object stores the coordinates of that map channel once, placed as the earlier texture: the placement and crop of this one are not exported. An object whose other materials use the two textures on different map channels stores both, and the placement is exported there. | Nothing: the tooltip of the rows says it. |

The lines of the Material panel name the slot and the map, for example the information "texture slot 1 '*map*' (*file*): its placement stores UVW axes WU, Environ mapping (screen), which is not exported, as in the shapes written by the reference exporter plugin: in the texture coordinates of the mesh the map is on its map channel with its offset, its tiling and its angles alone (offset 0 0, tiling 1 1, angles 0 0 0)", or the warning "texture slot 1 '*map*' (*file*): V offset (Bezier Float, 0.25 at frame 0) is animated in the file and the material does not export its texture matrix: the value at frame 0 is baked into the texture coordinates of the mesh, the animation is not exported". The tooltip of the rows says it in its own words, for example "The file sets UVW axes WU, Environ mapping (screen) for this map, which is not exported: the texture is exported on its map channel with its offset, tiling and angles alone, as the 3ds Max plugin exports it.", or for a shared map channel "The placement and crop of this texture are not exported: it uses map channel 1, as Texture 1 before it does, so the object stores those texture coordinates once, placed as Texture 1. Give this texture a map channel of its own, or turn on Export texture matrix. ..."

The export tools say the same once per map and file, with the file, the material, the texture slot (or the Diffuse map of a Standard material) and the map: information as a `NOTE:` line, the rest as `WARNING:` lines, the shared map channel with the first node it concerns: "WARNING: material '...' in ..., on node '...': texture slot 2 '...' (...): it has the map channel of an earlier texture (map channel 1), so the mesh stores those texture coordinates once, with the placement and crop of that texture; its own placement (...) and crop are not exported. ...". **Export Scene** lists the warnings among what the tools said, in amber, and leaves the notes out of its result window (see [Exporting the scene](#exporting-the-scene)).

## Greyed controls

A greyed control says why in its tooltip. Besides the rules of the NeL Material rollouts, the reasons are:

- The parameter came with a later version of the NeL Material script: "... came with version 15 of the NeL Material script; this material is of the older version 14 and has no such parameter." This is the case of the realtime reflection parameters of the **Water** group in materials of version 14, such as those of the original Ryzom files.
- A `.max` save cannot write it (see [Saving a .max file](#saving-a-max-file)).
- It is part of the mesh of a model file (see [Parameters that are part of the mesh](#parameters-that-are-part-of-the-mesh)).

When an edit is refused, the control goes back to the stored value, the reason pops up beside it, and the status bar shows it for a few seconds.

## Standard materials

A Standard material of a `.max` file is edited in place, for what the export reads of it: the values a NeL Material shares with it, its Diffuse map, and whether it has an Opacity and a Specular map that are switched on. The Material page says so under the name: "A Standard material. The export reads the values below, its Diffuse map, and whether it has an Opacity and a Specular map that are switched on.", followed by what the export makes of the material as it is now, for example "The export makes of it: the Normal shader, not alpha tested (...), the texture '...' from its Diffuse map." It has two rollouts:

| Rollout | What it holds |
| --- | --- |
| **Standard Material** | The controls of **NeL Basic Parameters**: **2-Sided**, **Ambient**, **Diffuse**, **Opacity**, **Specular**, **Level**, **Glossiness**, **Self Illum** and **Use Color**, with the ranges 3ds Max gives a Standard material (a **Level** up to 999, a **Glossiness** up to 100). |
| **Maps** | **Diffuse**: its switch, its map button and the placement under it, which work as for a texture slot of a NeL Material (Select Texture, a dropped file, the right-click menu, the placement and the crop); the files of a Diffuse map that is a NeL Multi Bitmap are in **Additionnal bitmaps**. **Opacity** and **Specular**: their switches, and what the slot holds, or "No map". |

What the export does with them (the first three as the tooltips of the switches say):

- The Diffuse map, switched on, is the texture of the material when it is a Bitmap or a NeL Multi Bitmap.
- An Opacity map, switched on, makes the export alpha test the material when its Diffuse map is the texture; the alpha tested is that of the diffuse texture. An opacity below 99 alpha tests it too. The Opacity map itself is not exported.
- A Specular map, switched on, gives the material the Specular shader. The Specular map itself is not exported.
- The export of a Standard material writes no texture matrix: it bakes the placement of the Diffuse map, its offset, tiling and angles, and its crop into the UVs of the mesh, as the NeL plug-in of 3ds Max does. An edit of them builds the shapes that show the material again, and the view shows it as the export writes it (see [The placement of a map](#the-placement-of-a-map)).

Each edit is an undo step, and the view, the sample and the shapes show the material as the export builds it. A save writes the values, the switches, the Diffuse map and the name into the Standard material, and reads them back; the file keeps a plain Standard material.

Refused, with the reason:

- the switch of a slot that holds no map: "the Opacity map slot holds no map, so there is nothing to switch on or off";
- a map put into an empty slot, taken out of a slot or replaced by one of another kind: "the editor does not put a map into a slot of a Standard material of a .max file, take it out or replace it: change it in 3ds Max";
- an edit of the Diffuse map while the Specular map shows the same map: "... give the Specular map a map of its own in 3ds Max";
- a Diffuse map that another material or object also uses, as for a texture slot of a NeL Material (see [What a save writes](#what-a-save-writes)); the other map slots of the same Standard material may show it, as the bump map of some zone materials does, and show the edit too;
- a value driven by an animation controller: the control shows the value the export uses for it, greyed;
- any setting a Standard material does not have: "... is a setting of a NeL Material, which a Standard material does not have. To use it, make the material a NeL Material in 3ds Max." (the button **Convert to NeL Material** does it here)

A Standard material is read-only, with the reason in amber under its name, when it is the Standard material under a NeL Material (it follows that material, see [What a save writes](#what-a-save-writes)), when another object uses its parts, and in a file that cannot be saved. The Ambient map is neither shown nor written: the export does not read it. A setting a Standard material does not have is edited on a NeL Material: **Convert to NeL Material** makes the material one (see [Converting a Standard material](#converting-a-standard-material)).

## Converting a Standard material

The Material page of a Standard material of a `.max` file has the button **Convert to NeL Material**, near the top. It makes the material a NeL Material, in the file as 3ds Max keeps one: a NeL Material of the script version 14, the version of the NeL Materials of the project's files, over the existing Standard material. Every node and every slot of a Multi/Sub-Object that held the Standard material then holds the NeL Material, and so does the scene's material library. The Standard material stays in the file, as the material under the NeL Material, as for every NeL Material. The conversion is one undo step: the material keeps its place in the panels, its page becomes the rollouts of the NeL Material (see [Editing a material](#editing-a-material)), and the view builds its shapes as the export builds those of a NeL Material. The file is written at the next save, and undone, also after a save, the file is the one that was loaded, byte for byte.

The NeL Material has the parameters the NeL Material script gives a material it brings up from a Standard material:

- the ten values of a Standard material, those of **NeL Basic Parameters**;
- the Diffuse map as texture slot 1, switched as its map slot is;
- the Specular shader, with the Specular map as texture slot 2, when the Specular map is switched on;
- **Alpha Blend** on when the opacity is below 100 or the material has an Opacity map, with the blend functions of its opacity type;
- everything else as a new NeL Material has it.

The tooltip of the button says, before you press it, what the conversion changes besides, a sentence each: what takes the NeL Material (so many nodes and slots, and the library); that a file without a NeL Material gets the definition of the NeL Material script; that a sample slot of the Material Editor of 3ds Max that shows the material goes on showing the Standard material, so that edits made there do not reach the NeL Material's values (to edit it there, get the NeL Material from the scene into the slot); that a material the export alpha tests as a Standard material is alpha blended as a NeL Material (check it in the view); that the shader is Specular, with the map as its second texture, where the export of a Standard material uses that shader without the map; that the exported shape changes in its texture stage settings and in the blend functions of an opaque Subtractive or Additive material, and looks the same; and that a value a controller drives takes the value the export uses for it, the animation staying on the Standard material.

The button is greyed, with the reason as its tooltip, where the file does not take the conversion. The reasons say what is wrong, then "Make it one in 3ds Max: in its Material Editor, change the type from Standard to NeL Material and keep the old material as sub-material." They are among others: a material no node and no slot holds (a NeL Material nothing uses is one 3ds Max does not keep), a material that stores no name, a basic value that a controller drives that the editor cannot read, a Standard material the editor does not edit in place (see above), a file whose stored definition of the NeL Material script is another than the one a NeL Material of version 14 is made of, and a file that takes no edits. A material that was put on nodes, or taken off nodes, since the file was loaded is not converted yet: "Save the file, close it and open it again, then convert it."

A save writes the conversion, with its notes under the material's name: a sample slot that still shows the Standard material, and a material that was alpha tested and is alpha blended now. Models other than `.max` files have no Standard materials to convert: their materials are NeL Materials here already ("The materials of a model file are NeL Materials here already.").

# The Node page

The **Node** page of the panel at the right edits the NeL properties of the selected nodes: the settings the export reads on a node, which 3ds Max shows in the **Node Properties** of the NeL plug-in (see [Introduction to the NeL Plugins for 3ds Max](/graphics/plugin_max)), such as the LOD list, the instance group, the collision switches, the settings of a light or of a vegetable. Selecting nodes in the Scene panel shows the page, and so do **View > Node Properties** (Ctrl+Shift+N) and the **Node** tab at the right edge of the window. Without a selection, the page says "Select nodes in the Scene panel or in the view to edit their NeL properties."

At its top:

- **The name** of the node, or how many nodes are selected with the first names. The name of one node of a `.max` file is a field: see [Renaming a node](#renaming-a-node).
- **The class** of the node, as the file names it.
- **Export**: what the export makes of the node, as the tooltip of the Scene panel says it, or "Export: differs between the *n* nodes".
- In red or amber, what is wrong with the properties (see [Problems of the properties](#problems-of-the-properties)), why the nodes take no edit, and how many rows have their caption in amber, rows the export does not follow, or not wholly: the rows of a model file its export does not wholly follow (see [Node properties of other models](#node-properties-of-other-models)), and on a LOD node of a `.max` file **Export animated materials** (see [Editing the properties](#editing-the-properties)). A line of its own counts the rows whose caption is underlined: the export follows a change of them, and the tooltip of each says what the export makes of its value, as for **Export animated materials** on a node of a `.max` file. For a landscape patch, the page adds "A landscape patch: edit it in the Zone Painter."

Then come the rollouts of the Node Properties, in their order, with their groups and captions: **LOD & MRM**, **Accelerator**, **Instance**, **Lighting**, **LMC**, **Vegetable**, **VertexProgram**, **Misc** and **Animation**. Only what the export reads on the selected nodes is shown: a light shows the rows of a light, a mesh those of a mesh. A rollout that is about some of the selected nodes only says so in its first line, for example "Read on 2 of the 5 selected nodes." **LOD & MRM** and **Instance** start open; the editor remembers which rollouts are open.

## Editing the properties

- An edit applies at once and is one undo step, as on the Material page: a spinner drag, a session of the Color Selector, a typed value, a check box. The Scene panel, the Export line and the view follow it: a node set not to export, or put into a LOD list, is built again as the export makes it.
- **Several nodes** are edited at once: a value goes to every selected node the export reads the row on. A control whose nodes hold different values shows it, as a partly checked box, an empty field with "(several values)" or a hatched swatch, and its tooltip lists the values with the number of nodes of each. A mixed spinner starts from the value of the first node.
- **Defaults.** A value the file does not store is the default the export uses: its caption is in italics, and its tooltip says "Not stored in the file: the export uses this default." **Reset to Default**, in the right-click menu of the caption (of the box of a switch), takes a stored value out of the nodes, so that the export uses the default again. It is greyed where it changes nothing: "Nothing is stored: the export uses the default already." A `.max` file stores eight rows of the **Accelerator** rollout together in one entry (**Accelerator** and its switches): Reset sets such a row to its default instead, as its tooltip says.
- **The rules of the dialog** grey a row the export does not read with the values of the others, with the reason in its tooltip, for example "Read when Active MRM is on and Coarse mesh is off." A row that holds another value than its default stays in reach, so that it can be put right.
- **The LOD list**, **LOD meshes (from near to far)**, has **Add Selected** (select the node first and its LOD meshes after it, with Ctrl in the Scene panel), **Remove**, **Up** and **Down**; a double click on a name selects the node of that name. A LOD list holds 10 names at most: when it is full, **Add Selected** is greyed and says so. When the selected nodes hold different lists, the list of the first is shown, with **Make the Same as '...'**, which gives that list to all of them.
- **The three levels of a Wind Tree value** share one row under the name of the value, for example "Frequency (levels 0, 1, 2)"; the menu of that name resets the three together.
- **Vertex program** and the rows of the **Wind Tree** group, in the **VertexProgram** rollout, are read by the shape export: a node whose **Vertex program** is **Wind Tree** gives its mesh the wind tree vertex program with these values (the frequencies and their wind factors, times **Frequency scale**; the distances XY and Z of each level, times **Distance scale**; the biases; **Specular lighting**), and each level of a multi-LOD shape takes the program of its own node. Another value of **Vertex program** gives no program, and the export says so. In a `.max` file, an edit of one of these rows builds the shape again in the view. In a glTF saved from a `.max` file, an edit of a **Wind Tree** row changes the shape the export builds from it, while a changed **Vertex program** is refused by the export: change it in the `.max` file and save that as glTF again. The export of another model reads none of these rows, and their tooltips say so (see [Node properties of other models](#node-properties-of-other-models)).
- The rows of **Radial Normals** (**Smooth group 29** to **Smooth group 32**) name the node that is the pivot of the radial normals of the faces of that smoothing group. The export builds them for the shapes, the vegetables and the character LODs of a `.max` file, and for the meshes of a glTF saved from it (see [Problems of the properties](#problems-of-the-properties) for a pivot name that names no node or several).
- **Skeleton root** and **Unherit scale** are greyed for a `.max` file, which does not store them: the export finds the skeleton of a `.max` file by the name of its root, Bip01 (the one node of that name, at any depth of the scene, in any case of its letters), and takes the scale rule of a bone from its transform.
- **Export animated materials**, in the **Animation** rollout, has a note on a node of a `.max` file that gives a shape and shows a NeL Material that exports its texture matrix with keys on an offset, a tiling or the W angle of an enabled texture slot, itself or as a sub-material of a Multi/Sub-Object: its caption is underlined, its tooltip says what the export makes of the value, and the header of the page counts it in a line of its own. With the switch off: "The texture animation of '*material*' does not play on this node until Export animated materials is on: the shape process writes the tracks of the texture matrix of a material into the animation of a node with this switch alone. Until then the texture stays at its value at frame 0." With the switch on, where the shape process writes no animation of the node: "The texture animation of '*material*' does not play on this node: Allow automatic animation is off, so the shape process writes no animation of it, and the texture stays at its value at frame 0.", the reason being instead "the node is flagged not to export" or "the node is a collision mesh". On a LOD node the row has an amber note instead where its NeL Material moves its texture and no material of the node with the LOD list has its name: the default animation of a multi-LOD shape is that of the node with the LOD list, with the tracks of the materials that node shows, so the texture of that level does not move, whatever the switch says, as with the NeL plug-in of 3ds Max: "This node is a level of the multi-LOD shape of '...': the shape process reads Export animated materials on '...' alone, ... For it to play, '...' shows a material of that name (in a Multi/Sub-Object)." The placement rows of such a material name those levels too. The notes follow an edit of the node, an edit of its material or of the material of the node with the LOD list, and an assignment at once. With several nodes selected, the row shows the note they all have; where the nodes differ, it says on how many of them there is one, with the first of their names, for example "What the export makes of this value has a note on 2 of the 5 selected nodes: '...', '...'. Select one of them alone to read it."
- **Stored properties without effect.** The last line of the page counts what the nodes store of rows the export does not read on them, for example "2 stored properties have no effect on a light." **Show** lists them, each with **Remove**, which takes it out of the file.

A refused edit is said in the status bar and beside the control, which goes back to what the nodes hold: a value outside its range, a name of an instance group that cannot name its file, a LOD list that would name its own node or close a ring of LOD lists, or a value the file cannot hold. After every edit, the control shows what the nodes hold: a text as the file stores it, a number as it reads back.

An edit of any NeL property of a light of a `.max` file, such as **RealTime light**, **LightMap light** or **Light group**, and the rename of a light, read the lights of the file again: the **File lights** of the Lights tab then list them as they are now, with their new names. A light switched off there stays off through the rename of its node, its undo and its redo.

## Problems of the properties

The page shows, in red for an error and amber for a warning, what is wrong with the properties of the selected nodes as they are now, and the LOD list marks the names a problem is about, with the problem in their tooltip:

- a name that several nodes of the scene have, in a LOD list or as the node a bone takes its scale from: no export follows such a reference, and the shape of a node whose LOD list names a shared name is not built. Give each node a name of its own.
- the pivot of a radial normal group that several nodes have the name of: a warning, not an error. The export takes the nearest of those nodes to the node, by the translations of their transforms (the first the file stores when two are as near), and the text says so. Give each of these nodes a name of its own to say which is meant.
- the pivot of a radial normal group that no node has the name of: a warning too. The export turns the normals of that smoothing group away from the origin of the object.
- a name in a LOD list that no node has: the export leaves that level out of the shape, and **LOD Nodes** draws a red question mark at the end of the row of the shape (at the node, where it gives no multi-LOD shape);
- a LOD list that names its own node, or LOD lists that name each other in a ring: a node in a LOD list gives no shape of its own, so the export writes no shape of any of them;
- the LOD list of a node that is itself in a LOD list, which no build reads: the problem says what to move where.

The Messages tab keeps what the opening said; the Node page shows the problems after your edits.

## Renaming a node

The name of one selected node of a `.max` file is a field at the top of the Node page. Type another name and press Enter, or leave the field, to rename the node; Esc gives the name back. A rename is one undo step, named after it, for example "Rename 'RenLod1' to 'tree_lod1' (and in 1 LOD list)".

What names the node by its name follows it in the same step: the names in LOD lists, the pivots of radial normal groups and the bone scale references that named this node and no other. A bone names the node it takes its scale from by its own name and the **Bone reference name extension**: when you rename the bone, or the node it names, the extension changes so that the bone keeps naming that node. Nothing else of the file changes: the other objects of the file hold a node by reference.

When the rename changes more for the export than the name of the node, the editor asks first, with a sentence for each change: "Rename '...' to '...'? The export changes with the name:", with **Rename** and **Cancel**. **Cancel** leaves the node as it is. The changes it names:

- a reference by name that names other nodes after the rename: a name in a LOD list that named no node and now names this one makes it a LOD, so the export writes no shape of its own of it; a name several nodes shared now names the one left; where several nodes are left with the name of the pivot of a radial normal group, the pivot is the nearest of them, which may be another node than before, and the rename says so: "..., a name *n* nodes have now, so that the export takes the nearest of them to '...' as the pivot: renamed to '...', '...' is no longer one of them, and the export takes the nearest of the *m* nodes that still have the name.";
- an **Instance shape** that names the shape of the old name (the Node page keeps saying so while the name differs);
- the skeleton: the node named Bip01, wherever it is in the scene and in any case of its letters, is the root of the skeleton and of its animation. The root renamed away leaves no skeleton of the file, and its animation without that node and those under it; a node renamed to Bip01 becomes the root; of several nodes of the name, one renamed away leaves the exports starting from the one left (while several have the name, they write neither the skeleton nor the animation). A name that starts with Bip makes a node a part of a skeleton;
- the entries a node flagged for the skeleton weight template gives its template (`<name>.rotquat`, `<name>.pos` and `<name>.scale`), and, for a node the animation export takes with **Prefix tracks with node name** on and no **Instance name**, the start of the names of its animation tracks, and of those of every node under it;
- the shape an instance group places for the node, when it has no **Instance shape**: the name of the node;
- the zone the zone export writes of a patch (the zone number comes from the name of the patch): the rename says the zone the export then writes, or that it writes none, and the zones in the view follow the rename;
- a mesh the node is a morph target of: the track of the blend shape is named after the target, and the animations of other files name the old one;
- the files the export writes under the name of the node: its shape, vegetable, character LOD and default animation. The files of an earlier export stay, and what names them in other files does not follow;
- the names an instance group takes from the node: that of its instance when it has no **Instance name**, of a cluster, of a dynamic portal;
- other files: an XRef object of another file finds the node by its name, and the editor opens no other file to look.

Refused, with the reason in the status bar and beside the field:

- no name, or a name another node of the scene has, whatever the case of its letters: "Another node of the scene is named '...' (...): the export names the files of a node after it, and two names that differ only by the case of their letters name one file and are one name to a LOD list. Choose a name no other node has.";
- a name that cannot name a file, for a node the export names a file after;
- a rename that a reference cannot follow, for example a bone scale reference that no extension would make name its node;
- a name that would make a LOD list name its own node, or close a ring of LOD lists;
- Bip01, in any case of its letters, for a node while another node of the scene has that name, wherever it is: with two nodes of the name, which of them 3ds Max finds is in nothing the file stores, and the exports write neither the skeleton nor the animation. The refusal names the node that has the name and where it is.

The LOD lists, the pivots and the bone scale extensions of a `.max` file are 8-bit text in the Windows-1252 code page. A name with a character outside it is taken as typed for the node, but the references that follow hold `_` for that character and so name no node: the rename says so, and is refused where such a reference would name another node.

The Scene panel, the LOD lists of the page, the Export line and the view follow the new name at once; with a name filter set in the Scene panel, a node renamed out of the filter leaves the list, and one renamed into it is listed. The File lights of the Lights tab show the new name of a light (see [Editing the properties](#editing-the-properties)). The Messages tab keeps the old name until the file is loaded again. A rename does not change the labels the file once made from the name of a node, such as the names of the bulge angles of a Physique modifier or the channels of a Morpher; no export reads them.

The field is read-only for several nodes, with their names in its tooltip, and for a node of a model file: a model binds its nodes to their NeL data by their names, so the editor does not rename them. Rename the node in the tool the model is made with (for a glTF saved from a `.max` file, in the `.max` file), and export again.

## Node properties of other models

A model other than a `.max` file keeps the NeL properties of its nodes beside the NeL data of its materials: a glTF in the extras of each node, any model in its sidecar, in an entry of the node's name (see [The sidecar](#the-sidecar)). A node keeps its properties where they are; a node without any gets them where the NeL data of the model is kept, as the **NeL data:** selector of the Material page says. A glTF saved from a `.max` file keeps them in the file. The selector moves the NeL data of the materials only: the properties of the nodes stay where they are.

The page shows the same rows as for a `.max` file, by the kinds of the nodes. The export of a model file does not follow every row as the export of a `.max` file does: such a row has its caption in amber, its tooltip says what the export leaves out (for example that the export of a model file writes no collision mesh, or that a glTF saved from a `.max` file holds its instance groups as they were built from that file), and the header of the page counts these rows. The view follows an edit of the rows the import reads, such as the switches that keep a node out of the shapes, without a save.

Refused, with the reason:

- a node whose properties are in both the model file and the sidecar: keep them in one of the two;
- in a sidecar, a node without a name, a name several nodes have, or two nodes whose names differ only by letter case, which the export refuses as ambiguous: "... Give one of the two nodes another name in the source file, or set the property on one of them alone.";
- a node the editor cannot match to a node of the glTF file;
- a second **Skeleton root**: the export takes one, from the model file and its sidecar alike;
- in a glTF saved from a `.max` file, **Skeleton root** and **Unherit scale**, which a `.max` file does not store; and every row of a glTF that an earlier version of the tools saved from a `.max` file: "This glTF was saved from a .max file by an earlier version of the tools: its export does not read the NeL properties of its nodes, so a change of them would change nothing. Save the .max file as glTF again, then edit the properties in the new file."

A save writes the properties of the nodes you edited, into the glTF file, where it changes the extras of those nodes and keeps every other byte, or into the sidecar, where it keeps the other entries; every node is read back as the export reads it before the files are replaced. Properties that earlier tools stored under older keys of a node, such as `nel_instance_name`, are written as properties, and a note of the save names them. **Save As glTF...** takes the unsaved properties of the nodes into the copy.

# Undo, redo and revert

- Every edit can be undone: **Edit > Undo** (Ctrl+Z), **Edit > Redo** (Ctrl+Y), or the toolbar. The menu names the edit, for example "Undo Diffuse color" or "Undo Assign 'Wood' to 'Crate'".
- One action is one step: a spinner drag, holding an arrow, a burst of wheel notches or arrow keys on one spinner (it ends after a short pause, or when you use another control), a typed value, everything done in the Color Selector before it closes, a color drop or swap, a preset, a shader type, a texture choice, a rename, an assignment, a switch of where the NeL data is kept, an edit on the Node page, a Reset or a Remove there, and the rename of a node with the references that follow it.
- Undoing past a save marks the scene as having unsaved edits again. A file opened in place of the scene starts with a history of its own.
- **File > Revert to Saved** (also on the toolbar) loads the scene again from disk and clears its history. With unsaved edits it asks first: "Drop the unsaved edits of *file* (*n* steps) and load the file again? This cannot be undone." Answer **Drop the Edits** or **Cancel**. It is greyed when there are no edits and the file did not change on disk. While the scene loads again, it stays shown, read-only.
- The selection, the nodes hidden in the view, the view filter, the lighting, the background color, the texture set and the camera, with the turns of the navigation cube, are not edits of the file: they are not undone and are never saved into it.

# Saving a .max file

**File > Save** (Ctrl+S, or the toolbar) saves the scene. Save is greyed when there is nothing to save or when the scene cannot be saved, and its tooltip says which.

## What a save writes

- Every parameter of the rollouts of an existing NeL Material, in the NeL Material script version the material has (14 or 15).
- The shader type, with the hidden flags that follow it.
- The names of NeL Materials, Standard materials and Multi/Sub-Objects.
- The values, the map switches and the Diffuse map of a Standard material you edited (see [Standard materials](#standard-materials)).
- The material of each node you assigned one to.
- The NeL properties of the nodes you edited on the Node page, and the name of each node you renamed, with the references by name that followed it (see [The Node page](#the-node-page)).
- In the texture slots: **Enabled**, **EnvMap**, and clearing a slot. For a texture map that only this slot uses: the bitmap file, the eight files of a Multi Bitmap, the placement (offset, tiling, angles, **U Tile** and **V Tile**, map channel) and the crop with its Apply switch.
- The Standard material inside each NeL Material, which 3ds Max shows in its viewports and sample slots, is kept in step: two-sided, opacity, ambient, diffuse, specular, level, glossiness, self-illumination, and its maps, as the NeL Material script keeps them: the diffuse and ambient maps show texture slot 1 and the specular map slot 2, with their **Enabled** switches. The commonest edit, a new texture file in a slot, changes the texture map the slot holds, which the Standard material shows already: nothing changes in the Standard material, and the save gives no note.

Everything else in the file stays as it was: the objects, their geometry and modifiers, the properties and names of the nodes you did not edit, the other materials, and the animation apart from the values you edited. Nothing is added to or removed from the scene. The file keeps the 3ds Max version it was saved in.

**Who saved the file, and its thumbnail.** A `.max` file records who saved it last: the Windows user name, the computer name and the licence of the 3ds Max that saved it, and the user and computer names again in its file properties. A save by the editor writes a generic saver there instead (user `Ryzom Core`, computer `RYZOMCORE`, no licence): the editor is the last saver, and the names of whoever last used 3ds Max on the file would be wrong. The record of who created the file stays, unless it names a licence: then it becomes the generic one as well. The save writes no time of its own, so the same edit of the same file gives the same bytes on any day. The thumbnail of the file, which 3ds Max and Windows show in their file dialogs, becomes a picture of the scene as the view of the editor shows it at the save, without the cube, the handles and the other marks of the editor; when the view cannot give a picture, the thumbnail stays as it was and the Messages tab says so. The command-line tools that save a `.max` file write the same saver and leave the thumbnail.

A file saved in 3ds Max carries the names and the licence of that installation again. Before such a file goes into a public repository, run `pipeline_max_clean_saver <file.max>` on it: it writes the generic saver and changes nothing else (`--check` only says whether a file names another saver).

**Text of 8 bits.** A `.max` file keeps some of its text as 8-bit characters, in the Windows-1252 code page: the file names of a NeL Multi Bitmap, and the texts of the NeL properties of the nodes (the LOD lists, the instance group and the other names). A character this code page does not have is stored as `_`: the field shows the text as stored right after the edit, the undo step says "(a character the file cannot store was replaced by '_')", and the notes of the next save name the text as stored. The path of a Bitmap and the names of materials and nodes hold every character and are written as typed; a Bitmap also keeps an older 8-bit copy of its path, which a note of the save names when it cannot hold the path.

A texture map that another slot, material or modifier also uses is not changed in place, as that would change the others as well. The edit is taken only when the file holds another texture map with exactly the new values: the slot then points to that one. Otherwise it is refused, and the reason names what else uses the map: "the texmap '...' is also used by ...: editing it here would change that too", or "the texmap '...': a part of it is also used by ...: editing it here would change that too". The file and the placement of a map are checked apart: a placement that another slot uses refuses an edit of the placement only. When the file holds objects the editor does not read, it cannot tell who else uses a map, and the edit is refused: "the file holds ..., which the editor does not read: the texmap may be used there too, so it is not edited here".

Older versions of the NeL Material script gave the Standard material under a NeL Material a copy of the map of texture slot 1 (and of slot 2 for the specular map). Such a copy belongs to the material: a new file or crop in the slot is written into it too, so that 3ds Max shows the new texture, and a note of the save says so.

## Checks around a save

1. The file on disk must still be the one that was loaded or last saved. Otherwise the save is refused and the changed-on-disk bar appears.
2. Every edit must be one the file can take. Otherwise nothing is written, and the error lists the edits that cannot be: "Nothing was written: *n* change(s) of '...' cannot be written into the file".
3. The new file is written beside the old one, read back and checked, then put in its place in one step. If the editor or the system stops in the middle, the temporary file stays beside the file; the next load says so in the Messages tab: "'...' is left from a save of '...' that did not end, and the editor does not read it: compare it with the file, then remove it." The editor never removes it itself.
4. The saved file is read again the way the exporter reads it, and every material, every node's material, and the NeL properties and the name of every node are compared with what the editor shows. If anything differs, the save fails and the file is put back: "The file was put back as it was before the save."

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
| A load still runs in the background (of a file you replaced while it loaded), or the lightmap preview is reading a scene | "'...' was not saved: another file is loading in the background, or the lightmap preview is reading the scene. Save again when it is done (the status bar says when)." | Wait until the status bar says it is done, and save again. |
| An export of the scene runs (a model other than a `.max` file is read where it is) | Save is greyed: "The export reads ... and its sidecar where they are: saving waits until the export ends (or cancel it), so that the export reads one version of them." | Wait for the end of the export, or cancel it. |

## Notes after a save

What a save did that you may want to check is listed under the material's name as "Last save: ..." lines, and in the status bar, until the next save or a revert. For example:

- a value driven by a controller, whose animation changed around frame 0;
- a value of the Standard material inside a NeL Material that is animated or shared and so was not kept in step: 3ds Max shows the old value there, and the export reads the NeL values;
- a Standard material under a NeL Material whose maps did not follow its texture slots before, which older versions of the script did not keep: "... the Standard material under the NeL Material now shows texture slot 1 in its diffuse and ambient maps, as 3ds Max does when the material's rollout is opened; the maps it showed before stay in the file". 3ds Max does the same when the rollout of that material is opened;
- a map of that Standard material that followed its texture slot, and that the save could not keep in step with the slot you changed (a Standard material shared with another material, for example): "... the Standard material under the NeL Material no longer matches texture slot 1 in its diffuse map; 3ds Max brings it in line when the material's rollout is opened". A map that did not follow its slot before gets no note;
- a copy of the slot's map in that Standard material that showed another file or crop: "...: the Standard material under the NeL Material showed '...' for this slot, not the slot's file; it now shows '...' too", or "...: the Standard material under the NeL Material showed another crop for this slot than the slot's; it now shows the slot's crop too";
- a text stored with `_` for characters the file cannot hold: "Texture 1, file 2: '...' is stored as '...' (the file keeps this text in the Windows-1252 code page; what it cannot hold is replaced by '_').", or for a NeL property "'...': ... is stored as ...: a .max file keeps this text in the Windows-1252 code page, and 1 of its characters that this code page does not have was replaced by '_'.";
- a bitmap path that its older 8-bit copy cannot hold: "...: the path '...' is stored in full. The file also keeps an older copy of it as 8-bit text, which cannot hold every character of this path: there '_' stands for each of them. Should 3ds Max not find the texture, give it a path of Western European characters";
- a new file for ID 1 of a NeL Multi Bitmap: "...: 3ds Max shows the previous image of ID 1 of the NeL Multi Bitmap until Get or a texture set is used there; the export takes the new file". In 3ds Max, click **Get** in the **Additionnal bitmaps** rollout, or choose a texture set, to see the new file;
- a Standard material made a NeL Material, written for the first time: "'...' is still shown as a Standard material in a sample slot of the 3ds Max Material Editor: edits made there do not reach the NeL Material's values. To edit the NeL Material in 3ds Max, get it from the scene into the slot there.", where a sample slot shows it, and "'...' was alpha tested as a Standard material and is alpha blended as a NeL Material, as the NeL Material script converts it: check it in the view.", where it was alpha tested;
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
| A Standard material | Its Basic Parameters show the new values, and its Maps rollout the switches and the Diffuse map. |
| A converted Standard material | The nodes and the slots of its Multi/Sub-Object show a NeL Material of its name, with the Standard material under it and the values written; a sample slot that showed the Standard material still shows it. |
| A NeL property of a node | The **Node Properties** of the NeL plug-in show the new value for the node; a property you reset shows its default. |
| A renamed node | The node has its new name, and the LOD lists, radial normal groups and bone scales that named it show the new name. |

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

- Two materials of a model named "Wood" and "wood" are two materials, but a sidecar cannot hold the NeL data of both. A note in the Messages tab says so when the model opens: "The materials 'Wood' and 'wood' have names that differ only by letter case: they are two materials, but a sidecar cannot hold the NeL data of both ...", and a save of both into the sidecar is refused: "The materials 'Wood' and 'wood' have names that differ only by letter case, which the export refuses in a sidecar as ambiguous: rename one of them". For a glTF, keep their NeL data in the model file; otherwise rename one in the source file.
- An entry whose name differs from a material's only by letter case is not used, and a warning in the Messages tab says so: "The sidecar entry 'wood' matches no material of the model, which has 'Wood': names bind exactly as written, so it is not used ...". Write the name with the same letter case in both.
- A sidecar with two entries of one name, or whose names differ only by letter case, has errors, and the model opens read-only: "... the name differs only by letter case from the earlier entry '...', which the export refuses as ambiguous: remove or rename one of them".
- The NeL properties of the nodes are bound the same way: two nodes whose names differ only by letter case cannot both have an entry, and an edit of the properties of both is refused with the two names (see [Node properties of other models](#node-properties-of-other-models)).

A save writes the full NeL data of the materials you edited, and the NeL properties of the nodes you edited. The other materials keep what they had, and a material that had no NeL data and was not edited gets none, so the build converts it as before. Everything else in an existing sidecar stays: the entries of other materials and nodes, and what other tools keep in an entry. Before a new sidecar takes the place of the old one, it is read back the way the build reads it; if anything differs, nothing is saved. A read-only sidecar is refused: "The sidecar '...' is read-only: make it writable (or check it out), then save again." No backup copy of a sidecar is made.

A sidecar is written with its numbers at the precision of a float, the precision the export reads them at. A save that would change a number the sidecar holds, such as one another tool wrote that a float cannot hold, is refused with the number, its place and what it would become: "The sidecar was not saved: the sidecar '...' holds ... in ... of the entry of the node '...', which the save would write as ...: the editor writes the numbers of a sidecar as floats, the precision the export reads them at. Change that number in the sidecar to one a float holds, or take it out, then save again. '...' is as before."

## Materials without NeL data

A material that has no NeL data yet starts as a new NeL Material with the colors, the opacity, the two-sided setting and the diffuse texture of the model's material. Its Material panel says so: "No NeL data: a new NeL Material with the colors, the opacity and the diffuse texture of the model's material. Saving an edit writes its NeL data." Until you edit and save it, the build converts the model's own material, which can look different from the view.

A material whose NeL data was written by another tool, without the parameters of the rollouts, is imported from what that data determines, and the panel lists what it could not determine. Saving an edit writes the full data. The placement of a slot is read from the texture matrix of its stage, where the material has one. A matrix that has no inverse, for example with a tiling of 0, gives no offset, and the panel says so: "Texture 1 placement: the stored texture matrix has no inverse (its U tiling is 0): its offset and W angle cannot be read from it and are shown as 0, so the material built from these values has another texture matrix".

## NeL data in a glTF file

![The Material panel of a glTF model: the NeL data selector on "in file", and the note of what a save writes and where the material assignments go](/graphics/material_editor_nel_data_selector.png)

A glTF model can also keep the NeL data in its own materials. For a model that is not a `.max` file, the Material panel has the selector **NeL data:** at the top, with **in file** and **sidecar**:

- A glTF keeps its data where it is: in the file, in the sidecar, or, when both hold data, in the sidecar, which overrides the file. A note under the selector says so.
- A glTF that holds no NeL data yet takes your last choice; until you choose, that is the sidecar.
- Switching is one undo step. The note under the selector says what the next save does, for example "Saving moves the NeL data of the materials into the model file and takes it out of the sidecar." A sidecar left with nothing else is removed; one that holds other things keeps them.
- A save into the file changes only the NeL data of the written materials and the materials of the primitives you assigned. Every other byte of the file stays, the buffers and the binary part of a `.glb` included.
- The material of a primitive is always written into the glTF file, wherever the NeL data is kept, and the note says so: "Material assignments are always written into the model file '*file*'." While the data is in the sidecar, the tooltip of **Save** names both files ("Saving writes the NeL data of the materials into the sidecar '...' and the material assignments into the model file '...'."), and the "Last save:" lines under the material's name say which files were written, for example "Two files were written: the material assignments into the model file '...' (an assignment always goes into the model file), the NeL data of the materials into the sidecar '...'." A save with assignments and no edited material writes the model file alone.

For models of other formats the selector shows **sidecar**, greyed with the reason.

**File > Save NeL Data in Sidecar** and **File > Save NeL Data in Model File** do the switch and the save in one go: the selector moves (one undo step, which also becomes your choice for the next glTF without NeL data), then the file is saved. Their tooltips say what they do: "Move the NeL data of the materials into the sidecar '...' and save; *file* becomes a plain glTF", or "Move the NeL data of the materials into *file* itself and save". When the data is in that place already, the entry only saves the edits, and without edits it is greyed: "The NeL data of *file* is in the model file already." (or "is in its sidecar already."). For a `.max` file both are greyed: "A .max file keeps the NeL data of its materials in itself."

## glTF files saved from a .max file

A glTF saved from a `.max` file, by the `.max` converter of the build or by **Save As glTF...**, keeps its NeL data in the file: the editor edits its materials there, and the selector is greyed with "This glTF was saved from a .max file: its export reads the NeL data in the file itself, never a sidecar." The export does not read a sidecar beside such a file, and the editor warns about one.

Every node of the `.max` file is a node of the glTF, with its name, its place in the hierarchy, its transform, the kind of its object and the NeL properties it stores. The Scene panel shows the nodes as the `.max` file has them (a node the conversion wrote under another name, because a node before it has the same name, is shown by its name in the `.max` file), and the Node page edits their properties in the glTF (see [Node properties of other models](#node-properties-of-other-models)). A glTF of the layout 6 says which nodes the `.max` file hides; the Scene panel and the view take it. A shape or a collision mesh in an instance group says it on its Export line, for example "a shape, in the instance group '...'", as in the `.max` file. Only the meshes come with their geometry:

- A light, a PACS primitive or a particle system is a node without its object. The lights are in the instance groups and the lightmap scene the conversion built, the PACS primitives in the PACS data it built, the particle systems in its instance groups. None of these follows a change of the glTF, and the view of such a glTF draws no light and no PACS primitive. The view runs the particle systems of a glTF of the layout 6 from the `.ps` files its nodes name (see [Particle systems](#particle-systems)).
- A flare, a water surface or a remanence is in it as the shape the conversion built.
- A camera, a helper or a bone is a node with its transform; the skeleton is the one the conversion built. A target camera, a target light and a tape helper are turned toward their target, with their roll and their scale; a camera on a biped, under its head or on its centre of mass, is turned as the skeleton of the file holds it.

What you edit in such a glTF is its materials, but for those of its lightmapped objects, and the NeL properties of its nodes, with what its export does not follow said on the Node page. Its lights, PACS primitives, particle systems, flares, water surfaces and remanences, the names of its nodes, its assignments and its animation keys are changed in the `.max` file, which is then saved as glTF again.

The conversion bakes the placement and the crop of the maps into the UVs of the meshes where the material does not export its texture matrix, as the shape export does (see [The placement of a map](#the-placement-of-a-map)). A glTF that an earlier version of the tools saved from a `.max` file has an older layout of its NeL data, whose UVs carry the crop of the maps but not their placement, and nothing in it says which maps had one. The editor and the build use such a file as it is: a placed map of a material that does not export its texture matrix shows and exports without its placement. The Messages tab warns of it, as the shape process does: "The model '...' has the layout 3 of the NeL data, from before the placement of a map (its offset, tiling and angles) went into the texture coordinates of a mesh (the layout 4): a placed map of a material that does not export its texture matrix is unplaced in what is built from this file, and the file does not say whether it has such a map. Convert the .max file to glTF again". Save the `.max` file as glTF again to have the placements.

A glTF of the layout 5 or later holds the mesh of a LOD node in the space of the node with the LOD list, as the build makes the level of the shape, while a glTF viewer draws the mesh of a LOD node where its node is. A glTF of an earlier layout has the mesh of a LOD node in the node's own space, and nothing in it says whether that node is placed otherwise than the node with the list: the build writes no multi-LOD shape with a level of a LOD node from it, with an error that names the LOD node ("it is a multi-LOD shape with a level of the LOD node '...', and the file has the layout 4 of the NeL data: it was written before LOD levels were placed in the space of the node with the LOD list ... Convert the .max file again"). A multi-LOD shape whose LOD nodes give no level of their own, and every other shape of such a file, are built as before.

A glTF of an earlier layout than 6 says neither which nodes the `.max` file hides nor the files of its particle systems, and the Messages tab says so: "This glTF has the layout ... of the NeL data, which does not say which nodes its .max file hides, nor the files of its particle systems: the Scene panel and the view show every node, and the view runs no particle system.", with "Save the .max file as glTF again."

**In a `.glb`.** A glTF saved from a `.max` file is told by its mark (`nel_source` in the `extras` of its `asset`), in a `.gltf` and in a `.glb` alike, and by its bytes, not by its name. No tool writes such a `.glb`, but one packed from the converter's `.gltf` and its `.bin` (the `.bin` as the binary chunk, the buffer without a `uri`) is opened, edited and saved as the `.gltf` is: its NeL data in the file and never in a sidecar, its binary chunk kept byte for byte by a save, **Export Scene** running the converter's steps, and **Save As glTF...** writing a copy of the kind the file is. A name that does not fit the bytes, a binary glTF named `.gltf` or a glTF text named `.glb`, is a warning of the load, "'...': it is a binary glTF (a .glb) named .gltf: it is read as the .glb it is. Rename it to .glb", and the file is read as its bytes say.

**What the export can read of it.** The export reads the buffers of such a glTF as the format gives them: a file beside the glTF, a base64 data URI, or the binary chunk of a `.glb`. Where it cannot read a file (a buffer it cannot find, a file or data shorter than its buffer, a container the format does not allow), the load says so in a warning, "The export of this glTF fails: ...", with what to do, and **Export Scene** and **Export Scene and Lightmaps** are greyed with the reason until the buffer is put right. The warnings of the export are said too: "The export reads this glTF with a warning: ...". A save into such a file is refused only for what it makes worse: the note of the save says "The export of this glTF still fails: ..." for a fault the file had before it.

**What the build checks.** `mesh_export` reads such a glTF only through checks of what the file says: every member has the type the converter writes, every index is below what it names, every count fits what it counts, and a number that must be a value of the engine (a shader, a blend factor, a depth test, a wrap mode, a filter, and the like) is one of its values. A file that fails a check is refused whole: an error line with the place of the value in the file, the value and its limit, and "Nothing of the file is written: write the file again with the converter", exit code 1, and none of its outputs is written (each is made in a temporary file beside its place, which takes its place once the whole file is read). What the route says of one node stays an error of that node, and the other outputs are written. A shape or a default animation that such a glTF holds as the bytes of its file is read as the editor reads it: bytes that do not read, or that hold more than the shape or the animation, are an error of that node ("ERROR: ...: node '...': the shape it holds as the bytes of its file (...nel_shape_blob) does not read (...): it is not written. Write the file again with the converter"); no file of it is written, the other outputs are, and `mesh_export` ends with exit code 1. A default animation whose track gives a value of another type than the channel of its name (a `pos` track of quaternions, a morph factor of vectors), which the editor refuses to play, is refused the same way: an error line with the node, the entry and the track, its animation file is not written, the shape of the node and the other outputs are, and the exit code is 1.

## Parameters that are part of the mesh

For a model other than a `.max` file, the build makes the mesh from the model file, not from the NeL data. The parameters that are part of the mesh are greyed:

| Parameter | Why |
| --- | --- |
| **Map Channel** of a slot | It chooses the UVs of the mesh the stage reads. |
| **Crop** of a slot | In a glTF saved from a `.max` file, it is baked into the UVs. Another model has the UVs of its file: the export applies no crop to them. |
| Offset, tiling and angles of a slot, when **Export texture matrix** is off | In a glTF saved from a `.max` file, they are baked into the UVs, but in a glTF of an older layout, whose UVs carry the crop alone: there they are applied nowhere (see [glTF files saved from a .max file](#gltf-files-saved-from-a-max-file)). Another model has the UVs of its file: without a texture matrix the export applies no placement to them. |
| **Color Vertex** | It is decided when the mesh is built. |
| **Alpha Vertex**, **Alpha Vertex Channel** | They are baked into the vertices. |
| **Lightmap Texture Channel** | It chooses the UVs the lightmap reads. |
| **Export texture matrix**, in a glTF saved from a `.max` file | When the glTF was saved, it decided whether the placements went into the texture matrix or into the UVs; in a glTF of an older layout, into the texture matrix or nowhere. |

The tooltip ends with what to do: "This is part of the mesh, which the export builds from the model file and not from its NeL data: change it in the modelling tool and export again." For a glTF saved from a `.max` file: "This is part of the mesh stored in this glTF when it was saved from its .max file: change it in the .max file and save it as glTF again." Turning **Export texture matrix** off while a slot has an offset, tiling or angle other than the default is refused for the same reason: set the placement back first.

## What the build does with it

The shape process exports the model with the NeL data of its sidecar or of its glTF file, the properties of its nodes among it, and exports it again when the sidecar is newer than its last export. The format is described under The NeL sidecar of a model on [NeL-Specific glTF Extras](/drafts/nel_gltf_extras).

# Save As glTF and exporting

## Save As glTF

**File > Save As glTF...** writes the scene as a glTF model with the NeL data of its materials inside, and the editor then continues on the new file.

- **A `.max` file** is converted by the `.max` converter of the build, from the file as saved, with the options the build gives it for that file. Its glTF is written at the name you choose, with its buffer `<name>.bin` beside it. What it holds of the `.max` file, and what you can edit in it, is under [glTF files saved from a .max file](#gltf-files-saved-from-a-max-file). When the scene has unsaved edits, the editor asks first: "*file* has unsaved edits. Save As glTF reads the file on disk: save it first?", with **Save and Save As glTF** and **Cancel**. The conversion runs in the background: the status bar shows "Saving *file* as glTF..." with **Cancel**, and you can go on working. The zones of a ligo brick are made by the converter in a folder of its own in the temporary folder of the system, `pipeline_max_export_gltf_zone.<process>.<time>.<n>`, made new for each run and removed with its files when the run ends, so that a file an earlier run left is never taken into the glTF; folders that earlier versions left there can be deleted. A folder that cannot be made or removed is an error with its path and the remedy ("set TEMP to a folder that exists and that this account can write to"), and the converter fails. It fails too where an export tool of the build fails on the same file: a node the shape export is asked to write (or a LOD node of one) whose material it does not read; a node the shape export is asked to write and does not build (an object kind not built yet, such as a Circle spline or a Boolean object, a skinning not read, a special shape or a level of a multi-LOD shape not built, numbers of an MRM, a remanence trail or a LOD list the build refuses, a skinned MRM with more vertices than the skin manager holds, a name that cannot name its file); a vegetable or a character LOD not built; a collision node not read or a collision group not built; an instance group not built, or whose name cannot name its file; a ligo brick the zone tool refuses, or a file of a brick that cannot be written; several nodes named Bip01; PACS primitives, skeleton weights or a lightmap scene not made. **Save As glTF** of such a file is refused, and nothing is written: the status bar says "*file* could not be saved as glTF: the tool failed (exit code 1): ..." with the first error line of the converter, which names the file, the node and the reason: they say what to change in the `.max` file before it is saved as glTF again.
- **A glTF model** (`.gltf` or `.glb`) is copied with your edits: the NeL data of its materials goes inside, also what its sidecar held, the materials of its primitives are as you assigned them, and the NeL properties of its nodes as you edited them. Its buffers are copied beside it and named after it: `<name>.bin`, or `<name>_<n>.bin` when there are several. A `.glb` stays a `.glb`, the kind being told by the bytes of the file and not by its name. The model and its sidecar stay as they were last saved. The images keep their names; when they lie beside the model, a note says "The images the glTF names beside the model (...) are not copied: the editor and the NeL tools find the textures in the project's texture folders; a glTF viewer looks for them beside the file."
- **Other formats** are refused: "*file* is not a glTF. Export it as glTF from the modelling tool, then open that file."

The file dialog proposes the name of the scene in its folder, and asks before it replaces a file. When the glTF is written, it opens in place of the scene, with an undo history of its own: the steps of the old scene are not kept, and the tooltip of the entry says so before. The status bar says "Saved as *name* (*n* files written): the editor continues on it with an undo history of its own; *file* on disk is as it was last saved." What the converter said of a `.max` file, such as a part it left out, is shown with the new scene as an error to dismiss: "Save As glTF of *file* said: ...". A kind of output the file has none of, such as skeleton weights, collision geometry or PACS primitives, is not said.

If you edit or save the `.max` file while it is converted, the glTF does not have those changes, and the editor asks before it opens the glTF, for example: "... got edits while it was saved as glTF: they are not in ..., which was made from ... as saved before them. Save the edits into ... and continue on ... without them?", with **Save and Open the glTF** and **Cancel** (**Open the glTF** when the file was saved meanwhile). **Cancel** keeps the scene as it is; the glTF stays written.

Refused before anything is written, with the reason in the status bar:

| Case | Message (shortened) |
| --- | --- |
| The scene's files changed on disk since it was opened | "... Reload the scene first: Save As glTF reads the files on disk." |
| The name of the open file | "'...' is the open file: File > Save writes it, and Save NeL Data in Model File moves its NeL data into it." |
| The name of a sidecar | "'...' is the name of a sidecar ('<model>.nel.gltf'), which belongs to a model and is never one: choose another name." |
| A name outside every project | "The editor would not open '...' (...): save it inside a project." |
| A read-only file | "'...' is read-only: make it writable (or check it out), then save again." |
| A sidecar beside the new name | "A sidecar '...' lies beside '...': its entries would override the NeL data written into the glTF. Choose another name, or move the sidecar away first." |
| A buffer name that another model beside it uses | "'...' is also a file of the model '...' beside the target: replacing it would change that model. Choose another name." |
| A glTF whose sidecar holds more than the NeL data of materials, such as the properties of its nodes | "The sidecar '...' holds more than the NeL data of materials (...), which a copy with its data inside cannot hold: keep the model with its sidecar, or move that data into the glTF in the modelling tool first." |
| A `.max` file without the `.max` converter beside the editor | "The export tool ... is missing: the editor looks for it at '...'. Install the NeL tools with the editor, then try again." |

## Exporting the scene

**File > Export Scene...** writes into a folder you choose what the export tools of the build make of the scene, as the build would, so that you can look at the shapes in a viewer, or try them, without running the build. **File > Export Scene and Lightmaps...** also calculates the lightmaps, as the lightmap step of the build does.

1. When the scene has unsaved edits, the editor asks: "*file* has unsaved edits. Export Scene reads the file on disk: save it first?", with **Save and Export Scene** and **Cancel**. The tools read the file on disk.
2. Choose the folder. The dialog starts in the folder you last exported this project to.
3. The tools run in the background, one after the other. The status bar shows the step, for example "Exporting *file*: Shapes (1 of *n*)", with **Cancel**, and the window stays usable. **Cancel** stops the tool, and nothing is written.
4. At the end, the window "Export of *file*" lists what happened, with **Show in Folder** and **Close**. Its first line goes to the status bar too.

Each kind of output goes into a folder of its own inside the folder you chose:

| Folder | What |
| --- | --- |
| `shape` | One shape per exported object, named after it in lower case. With the lightmaps, the lightmapped shapes replace the plain ones. |
| `shape_coarse` | The shapes of the objects whose LODs hold a coarse mesh. |
| `shape_anim` | The default animations of the objects flagged for automatic animation. |
| `lightmap` | The lightmaps (**Export Scene and Lightmaps...** only); an object with several levels of detail gets the lightmaps of each level, named after the node of that level. |
| `skel`, `anim`, `swt` | The skeleton of the node named Bip01 (the one, wherever it is in the scene), the animation of the file and the skeleton weight template, when the scene has them. With several nodes named Bip01 the skeleton and the animation are not exported (see below). |
| `clod`, `veget` | Character LODs and vegetables, when the scene has them. |
| `ig`, `cmb`, `pacs_prim` | Instance groups, collision meshes and PACS primitives, when the scene has them. |
| `zone`, `zoneligo` | The zone of a landscape scene, and the ligo description of a ligo brick. |

The result window says, for each step, how many files it wrote or why it wrote nothing ("nothing of this kind in the file"), and the errors the tool reported for each object. Under "Not exported for this file:" it lists the kinds that do not apply, and why. Then come what the tools said, and what you need to look at the shapes: they name their textures by file name, and the export copies none, so give your viewer the texture folders of the project, and the folder `lightmap`. What failed, the errors the tools reported and what was not written are in red; what the tools said besides, what was left undone and the older lightmaps that could not be removed are in amber. A tool also fails when it cannot write one of its files, and its step is then listed as failed.

The files are put in place only at the end, each in one move, so a file in the folder is never half written. A step that fails writes nothing, and the files already in the folder stay; the lightmapper keeps the objects it lit and lists those it could not. A read-only file in the folder is not replaced, and the window says so. When the lightmapped shape of an object is put in place, its older lightmaps in `lightmap` are removed, as the build removes them.

The options of the lightmaps (lumel size, oversampling, shadows) are those of the `process.py` of the project of the build workspace that exports the folder of the scene. The window names that project, or says that the tools' own defaults were used.

A model other than a `.max` file is exported by `mesh_export`, as the shape process of the build does; only a glTF saved from a `.max` file carries lightmaps. The export reads such a model where it is, so **Save** waits until the export ends.

Refused before any tool runs, with the reason in the tooltip of the entry and in the status bar:

| Case | Message (shortened) | What to do |
| --- | --- | --- |
| The scene's files changed on disk since it was opened | "... Reload the scene first: the export reads the files on disk." | **Reload**, then export. |
| An object or instance group whose name cannot name its file | "*file* is not exported: the names of these parts cannot name their files: ... Rename them in 3ds Max, save, then export again." | Rename them in 3ds Max. |
| A model whose nodes give no shape | "*file* is not exported: ...", with the reason of each node | Fix the nodes in the source file (see [The Scene panel](#the-scene-panel)). |
| **Export Scene and Lightmaps...** of a model without a lightmap setup | "This model has no lightmap setup (which surfaces take lightmaps, their UV channel, the lights): use Export Scene, or export its .max file with its lightmaps." | Use **Export Scene...**, or export the `.max` file. |
| A missing export tool | "The export tool ... is missing: the editor looks for it at '...'. Install the NeL tools with the editor, then try again." | Put the tools package beside the editor. |
| Another export or Save As glTF runs | "An export runs: wait for it to end, or cancel it." | Wait, or cancel it. |

A name cannot name a file when it holds a slash or a backslash, one of the characters `:` `*` `?` `"` `<` `>` and the vertical bar, a control character, or when it is a device name of Windows, such as `CON` or `NUL`. Dots, spaces and letters of any language are fine. The export tools refuse such names too, so a name never makes them write outside their folder: a tool that meets one names the object in an error line and ends with an error, and the result window shows its step as failed, for example "Shapes: failed, nothing of it was written: the tool failed (exit code 1): ...". The lightmapper keeps what it wrote of the other objects: "failed for some objects, *n* files written: ...".

A tool fails in the same way for a node it was asked to write and did not build. The shape tool does for a node whose shape is not built (an object it does not read as a mesh, a skinning it does not read, a remanence, a flare or a water surface it does not build yet, a level of a multi-LOD shape it leaves out), the character LOD, vegetable and collision tools for a node flagged for them whose mesh is not built or read. The tool says an error line that names the node and the reason, for example "ERROR: node '...': its shape is not built: its water is not built", writes the files of the other nodes and ends with exit code 1, so the result window shows its step as failed with those lines, and none of its files is written. Only nodes of geometry are taken as vegetables, character LODs and collision meshes, as the scripts of the build take them: a helper, a shape or a light that carries the flag and has no modifier that could make geometry of it is passed by without a word.

With several nodes named Bip01, **Export Scene** runs neither the skeleton tool nor the animation tool, lists the two kinds among those not exported, and says the mistake of the file on a line of its own in amber, with the nodes and where they are; the tools themselves refuse such a file with an error and exit code 1. With one, the skeleton export starts from it wherever it is in the scene, and the animation export takes it first, with the nodes under it.

Lines of the tools that start with WARNING are listed under what the tools said. A transform controller that the tools do not read is said once for each node and controller, with the value used instead: "WARNING: node '...': its position controller ... is not read; no position used". The animation tool lists at its end every animated controller it does not sample, each once: "animated controller the exporter does not read, its animation is not exported: *class* of *owner* (*value type*)". The skeleton tool places a bone with the scale that the reference skeleton export gives it, the stretch composed with its axis system. The tools turn a node with a Look At controller (a target camera, a target light, a tape helper, a Look At bone) toward its target by the axis its controller sets (X, Y or Z, flipped or not), with its roll and its scale (read with the Z axis not flipped); without a target, toward the origin, for a node at the top of the scene or under a father at the origin of the world. Where the result is not confirmed, a warning says why, for example "WARNING: node '...': its Look At controller turns its flipped Y axis toward the target, which is not read (how its X and Z axes turn then is not confirmed); no rotation used" or "... takes its target '...' as the up node, and the target is turned or scaled (whether the up axis then follows the target is not confirmed); no rotation used", and the node is placed by its position and its scale (a roll controller that is not read gives roll 0). In a skeleton, a Look At bone whose target the walk places after it is not turned, and the warning says why and what to do, for example "... is a part of the biped that the skeleton walk places after this node, so its place is not known when the node is read; no rotation used. Give the node a target the walk places before it: ...".

# Lighting the view

The view is lit the way the game lights models: one sun for the scene, point lights, and a limit of lights per model (3 in the game) beyond which the light of the others is merged into the model's ambient. The lights come in three sets, and every light is switched on its own, in any combination.

Every light is in the **Lights** tab of the panel at the left. The light bulb of the toolbar, **Lighting**, opens a menu of what is switched often: **View Lights**, **Scene Lights** and **File Lights**, each checked while every light of its set is on (a click switches the whole set on, or off when all of it is on; a set without a light is greyed, with the reason as its tooltip, for example "This file has no lights."), **Lightmaps**, the presets, with the one the lighting matches marked, **Reset Lighting**, and **Lights Panel**, which shows the Lights tab. **View > Lighting** has a switch for each light (the **View Lights**, **Scene Lights** and **File Lights** menus, each with **All On** and **All Off**), **Lightmaps**, **Lightmap Settings**, the presets, **Reset Lighting** and **Lights Panel**.

![The menu of the light bulb of the toolbar: the three sets of lights, Lightmaps, the presets, Reset Lighting and Lights Panel](/graphics/material_editor_lights_menu.png)

![The Lights tab at the width a window 1280 pixels wide gives it at first, with Lightmaps off: the preset, Ambient and Lights per model; the View, Scene and File lights, each on two lines with its switch, color, role and direction; the summary line](/graphics/material_editor_lighting_panel_off.png)

| Set | Lights | Where they are |
| --- | --- | --- |
| **View lights** | **Key** (directional), **Fill** (point), **Camera** (point, off by default) | They follow the camera. **Az°** turns from behind the camera toward its left, **El°** rises above the view direction. The Camera light sits at the camera; its two spinners are where its light starts to fade and where it ends, in metres (12 and 20, as the player's light in the game). |
| **Scene lights** | **Sun** (directional), **Fill** and **Back** (point) | They stay in place around the model. **Az°** turns from +X toward +Y, **El°** rises above the horizontal. |
| **File lights** | The lights stored in the model | Where the file places them. They are all switched on when a model first opens in a run; opened again in the same run, a model keeps the lights you switched off. |

Each light has a row: its switch; a color swatch (the diffuse color, or the ambient one for an ambient light) that opens the Color Selector; an arrow with **Diffuse Color...**, **Ambient Color...**, **Specular Color...** and, for the built-in lights, **Reset This Light**; its role; and its direction, the Camera light's distances, or what the light of the file is (for example "point 2–5 m"). The check box of a set switches all its lights, and shows a partial state when some are on. A light of the file that could not be read is greyed.

The tab takes the width of the panel and never scrolls sideways. Where the tab is as wide as the columns of the lights, a light is one line. In a narrower tab, such as the one a window 1280 pixels wide gives the panel at first, every light is two lines: its switch, its name, its color and its arrow, and under them, further in, its role and its direction or what the light of the file is. All the lights wrap together, so the columns of the sets stay in line. In a tab narrower still, the names, the roles and the items of the two drop-downs are cut short, a name in its middle so that names that differ at their end stay apart, each whole in its tooltip, and **Lights per model** goes under **Ambient**. The lights of the file are listed in a box of their own, which scrolls up and down when they take more room than it has, and the tab scrolls up and down when it is higher than the panel.

At the top of the tab are **Preset** and **Reset**, the **Lightmaps** switch with the settings of its calculation (see [Lightmaps](#lightmaps)), **Ambient**, and **Lights per model** (1 to 6).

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
| not read | Its settings could not be read. |

The line at the bottom of the tab names the sun and counts the models on which lights were merged.

The editor keeps the built-in lights, the ambient, the lights per model and the Lightmaps switch for the next start, never the lights of a file.

**Tips.**

- To judge a material as it will look in the game, use **Day**, **Dusk** or **Night** with the lights of the file and 3 lights per model, and orbit around the model: the Scene lights stay where they are.
- **Neutral Studio** follows the camera, so the side you look at is always lit: good for working on colors and textures.
- Use **Flat** for unlit and self-illuminated materials, and to see a texture without shading.
- For **Specular** and **Glossiness**, turn the Key light with **Az°** and **El°** until the highlight sits where you want it.
- For screenshots of your work, switch on exactly the lights you want, hide the nodes you do not want with the eye of the Scene panel, set **View > Background Color...**, turn **View > Highlight Selection** off so that no selection glows, and turn **View > Navigation Cube** off to hide the cube, its home button and the axes. The lighting stays for the next start.

# Lightmaps

Materials with the LightMap shader get their lightmaps from the lightmapper of the build. The editor can calculate the same lightmaps and show them.

![A lightmapped building with Lightmaps off: its LightMap materials drawn as Normal materials lit by the lights of the view](/graphics/material_editor_lightmaps_off.png)

![The same building with Lightmaps on: its lightmaps calculated by the editor](/graphics/material_editor_lightmaps_on.png)

- With **Lightmaps** off, which is the default, a LightMap material is drawn as a Normal material lit by the lights switched on. Its Material panel says so: "Lightmaps is off: the view shows this material without its lightmaps, ..."
- Switch **Lightmaps** on in the Lights tab, in the menu of the light bulb of the toolbar or in **View > Lighting**. The editor calculates the lightmaps of the scene in the background, and each object shows its lightmaps as soon as they are finished, one after the other. The Lights tab and the status bar show the progress ("Lightmaps (fast): 12 of 24 receivers (50%).") and the end ("Lightmaps (fast): 24 of 24 receivers lit, in 0.2 s, with the lightmapper's defaults: shadows, lumels of 0.25 m, no oversampling, lighting limit 0."). Animations go on playing meanwhile.
- Nothing is written to disk. The result is a preview of what the build's lightmapper calculates, from the materials as you edited them, unsaved edits included.
- Beside **Lightmaps**, a drop-down chooses the settings of the calculation, and so does **View > Lighting > Lightmap Settings**. The editor keeps the choice for the next start.
  - **As the project builds them** (the default): the lightmap settings the build gives the project that exports the file, from the `process.py` of that project in the build workspace (shadows, lumel size, oversampling, lighting limit), so that the view shows the lightmaps the export writes. Oversampling and the soft shadows of the sun (lighting limit 1) cost time outdoors: a jungle village brick took 9.6 s where Fast took 0.7 s, and a lacustre brick with oversampling 8 took 27.5 s where Fast took 2.5 s. An interior lit by its lamps takes about as long with either.
  - **Fast**: the lightmapper's defaults (shadows, lumels of 0.25 m, no oversampling, lighting limit 0): hard shadows, quicker, for a first look.
- Changing the settings calculates every object again, unless both give the same settings (a project that uses the defaults); the lightmaps of one setting are never shown for the other. The status line says which settings a calculation used and how long it took: "Lightmaps (as the project builds them): 11 of 11 receivers lit, in 9.6 s, with the settings of ecosystems/jungle: shadows, lumels of 0.25 m, no oversampling, lighting limit 1."
- When the file is in no project of the build workspace, or the project's settings cannot be read, the lightmaps are calculated with the fast settings and the status line says why and what to do ("Lightmaps (fast: the project's settings are not known): ... Choose Fast to calculate with these settings without this note."). A project that exports the file without lighting gives it no lightmaps: the status line says so, and **Fast** shows the lightmaps the file would have.
- Switching Lightmaps off shows the Normal stand-ins again. The switch is kept for the next start.
- A LightMap material without a texture in its first stage is drawn with a white texture while Lightmaps is on.
- An object with several levels of detail is lightmapped level by level, as the NeL plug-in of 3ds Max lightmapped each level of such a shape: each level with the lightmaps of its own node, so that the level selector (see **Levels of detail** under [The view](#the-view)) shows each level with its own lightmaps.

![The Lights tab dragged wider, each light on one line, with Lightmaps on and the Sun of the Scene lights switched on: the role of each light in the lightmaps, and the Lightmap layers](/graphics/material_editor_lighting_panel.png)

## Layers

The lightmapper makes one layer of lightmaps per light group of the lights, and one per animated light. The game switches and tints these groups, for day and night. The Lights tab lists the layers under **Lightmap layers**: their names are "Group 0", "Group 0, *animated light*", "Scene Sun" for a Scene light in a layer of its own, or "Scene lights" when the Scene lights share one. The check box of a layer switches it, and the swatch of a layer of the file tints it, both at once, without a calculation.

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
| The texture file of the first stage of a blended or alpha tested material that casts shadows, changed on disk (its alpha makes the shadow) | Calculates again |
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

- A level of detail that is a coarse mesh has no lightmap UVs, and the game draws it without lightmaps; where its materials take lightmaps, the note of the object says that the view's picture of its lightmaps is not the game's.
- Objects with no face of a LightMap material, or whose lightmap UVs are missing or out of range, are drawn without lightmaps: black but for the Camera light, as in the game.
- Skinned meshes are never lightmapped, nor an object with several levels of detail one of which is skinned.
- An object whose calculation fails keeps its Normal stand-in, and the line under the switch counts it ("... *n* failed"); the other objects are lit. The tooltip of that line lists each object that failed with its reason ("Receivers that failed:"), and its link **Show them** lists them in the Lights tab (**Hide them** folds the list). While Lightmaps is on, the Scene panel marks the nodes of those objects with the red light, and their tooltip says "Its lightmaps failed: ...".

The line under the Lightmaps switch mentions problems of the scene; its tooltip lists them. One of them is a set of levels or objects whose lightmaps the export names alike, as their files are named after their nodes: "In the export, the lightmaps of '...' (level 1 of '...') and '...' (level 2 of '...') are named alike (..._<n>.tga), and so are their logs: the files written last replace the others, and the removal of the older lightmaps of a shape may remove layers another of them uses. Give each level a node of its own. The view shows each with the lightmaps calculated for it."

## Which models

- A `.max` file with at least one LightMap material: its scene as the export collects it.
- A glTF saved from a `.max` file: the lightmap scene stored in it when it was saved, with the materials as they were then.
- Other models carry no lightmap scene.

The same switch also lights the landscape zones of a scene that has their tile bank: see [Lighting a landscape](#lighting-a-landscape). When the scene has nothing for either, the switch is greyed, and its tooltip says what each of the two misses: "Lightmaps has nothing to light in this scene. Shapes: ... Landscape: ...", for example "Shapes: No material of the model has the LightMap shader. Landscape: The scene has no landscape zones." For a model other than a `.max` file the shapes' part reads "A model file carries no lightmap scene: ... Lightmaps are shown for .max files and for the glTF files saved from them: open the .max file for its lightmaps."

# Landscape zones

![A ligo brick of the Matis capital: the ground of its zone with its tiles, and the buildings of the file standing on it, with Particle Systems unchecked under Show](/graphics/material_editor_zones_window.png)

A `.max` file with NeL patch meshes opens like any other scene: a zone, or a ligo brick with the buildings, trees and props that stand on it, such as the tree arch at the entrance of the Matis capital. The view draws the ground as the Zone Painter does, with its tiles and their colors, as the zone export writes it, and the meshes of the file stand on it. The meshes are shown, selected and edited as in any scene. **Landscape Zones** is a category of the view filter (see [The view filter](#the-view-filter)), checked by default and by **Show Exported Shapes Only**: uncheck it to see what stands on the ground without it. A model file has no zones, and its entry says so.

**The tile bank.** The tiles come from the tile bank of the ecosystem: for a file in `landscape\ligo\<ecosystem>\max`, the bank `landscape\_texture_tiles\<ecosystem>\<ecosystem>.bank` of the graphics folder, with the textures of the spring season. A tile whose texture is not found shows the checks of a missing texture, and a warning in the Messages tab counts them: "... tile textures of the '...' tile bank are missing from landscape/_texture_tiles (first: '...'); those tiles show the missing-texture pattern." When there is no bank, for a file elsewhere or a bank that is not in the graphics folder, the zones are drawn in a check pattern, without their tiles and unlit, and the Messages tab says why: "The zones are shown in a check pattern, without their tiles: a tile bank is found only for a scene in landscape/ligo/<ecosystem>/max of the graphics folder." The micro-vegetation of the tiles is not shown, which a note in the Messages tab says: "The micro-vegetation of the tiles is not shown."

![The Messages tab of a zone: the warning of the tile textures not found and the note of the micro-vegetation, both about the scene](/graphics/material_editor_messages_zone.png)

**What the zone export says.** The messages of the zone export about the file are in the Messages tab too, in an artist's words, for example "The scene has *n* patches that are not frozen; the export takes one. Freeze the neighbour bricks", or "The name of the patch '...' gives no zone number (a zone is named like 193_EE)". So are the parts of a patch the export and the view leave out: "A modifier ... on the patch '...' is not a NeL patch modifier: the export, and the view, leave it out, so the zone is the patch without it. Collapse it into the patch, or remove it, in 3ds Max.", and a patch placed by a transform controller the export does not read: "The patch '...' is placed without part of its transform: ...", said once for each patch and controller. The export reads a Position/Rotation/Scale controller of key controllers, a Position XYZ, an Euler XYZ and a Scale XYZ controller as the reference zone export does, and a patch stands where they put it. A click on one of these two selects the patch.

**What the Scene panel says.** A patch is listed with the meshes and patches. Its tooltip says what the zone export makes of it, for example "the zone brick 'jungle-1' the export writes (zones/jungle-1.zone, zoneligos/jungle-1.ligozone)", "the zone the export writes (zone number ..., from the patch's name)", or why the export writes no zone of it, for example "a frozen neighbour brick: the export does not write it; shown dimmed".

**Dimmed zones.** A zone the export does not write as it is shown is drawn at half its colors, so that you do not take it for the exported zone: a frozen neighbour brick, a patch the zone export does not take (it takes the first one of the scene only), a brick it fails on, and a brick it mirrors, turns or moves onto the transition scheme, which is shown as it is placed in the file.

**No material.** A patch takes no material: its look is the tiles and colors painted on it, and no zone export reads a material. Assigning one is refused: "'...' is a landscape patch: its look comes from the tiles and colors painted on it, so a material does nothing in the game." A scene of zones alone lists no material, and the Materials panel says why: "No node of this scene takes a material: its patches are landscape zones, which take their look from the tiles and colors painted on them." The tiles and their colors are painted in the Zone Painter.

**Selecting.** A click on the ground selects its zone, and the selection outline follows the border of the zone. A left drag on the ground pans, as on empty space. The eye of the Scene panel hides a zone, and **F** frames it.

**The display modes.** Shaded + Wireframe and Wireframe show the triangles the landscape draws now: they follow the camera, finer close by. Checker puts the checker on each tile at the size of the tile's picture (128 or 256 texels), so the density of the tiles reads as the density of a texture on a mesh. Textures Off shows the tile colors and the lighting of the ground. A dimmed zone stays dimmed, and zones drawn without a tile bank keep their check pattern.

![The ground of a ligo brick and its buildings in the display modes: shaded and textured, Shaded + Wireframe, Checker and Textures Off](/graphics/material_editor_zone_modes.png)

## Lighting a landscape

The ground is lit by the sun of the view that stands in the world: the sun of the Scene or File lights when one is on, else the **Sun** of the Scene lights, on or off. A light that turns with the camera never lights the ground, so orbiting does not change it; the meshes take the lights as usual. The point lights, the Camera light among them, light the ground within their reach. With **Lightmaps** off, the ground is lit from the sun on its slopes, without shadows; when the direction or the colors of the sun change, it is lit again.

With **Lightmaps** on, the editor lights the zones as the zone lighting step of the build does, with the shadows of the ground itself and of the meshes that the instance groups of the file place on it (those that cast shadows). It works in a separate process and shows each zone as soon as it is lit; moving the sun lights the zones again. The status bar and the line under the Lightmaps switch of the Lights tab say what runs, under the line of the shapes' lightmaps when the scene has those too: "Landscape: lighting zone 1 of *n*, *m* meshes casting shadows. ...", then the end, "Landscape: *n* of *n* zones lit in ... s, *m* meshes casting shadows. ...".

![The ground of a ligo brick with Lightmaps off; with Lightmaps on and the meshes hidden, their shadows on the ground; and with the meshes](/graphics/material_editor_zone_lightmaps.png)

The preview is the file alone, and the status line says what it leaves out: "This scene alone, lit by the Scene Sun, without neighbour zones, continent placement or the scene's point lights, the sky at the default intensity (0.25; the builds use 0.20); material edits made since the scene was opened do not change the shadows." A texture that cuts the shadow of a mesh (its leaves) and is not found is named: "... shadow texture(s) not found, so those shadows differ from the export's: ...". Without a tile bank the ground is not lit: "Landscape: not lit, its tile bank is not found." The lightmaps of the meshes are calculated without the landscape, as the tools calculate them.

**The switch in a scene of zones.** The **Lightmaps** switch is there for a scene of zones alone, as soon as the zones have their tile bank; it then lights the zones only, and the status shows the landscape's line alone. Without a tile bank, and without a LightMap material, the switch is greyed, and its tooltip ends with the landscape's part: "Landscape: The landscape zones are not lit without their tile bank. ...", with what was looked for and where.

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
| "the node '...' names the node '...' (...), and *n* nodes of the scene have that name (...). Which of them is meant is in nothing the file stores, ..." | A LOD list or a bone scale reference names a name several nodes have. | Give each of these nodes a name of its own. |
| "Node '...': ... names '...', and *n* nodes of the scene are named so: the export takes the nearest of them to the node as the pivot." | The pivot of a radial normal group names a name several nodes have: a warning, the export goes on. | Give each of these nodes a name of its own, to say which is meant. |
| "No node of the scene is named '...': the export turns the normals of this smoothing group away from the origin of the object." | The pivot of a radial normal group names no node. | Name a node of the scene as the pivot. |
| "*n* nodes are named as parts of a skeleton, but several nodes of the file are named Bip01: the skeleton export writes nothing of this file." | Several nodes of the file are named Bip01. | Rename all of them but one. |
| "The patch '...' is placed without part of its transform: ..." | A transform controller of the patch that the zone export does not read: the patch stands without that part, in the export and in the view. | Give the patch a Position/Rotation/Scale controller of key controllers, Position XYZ, Euler XYZ or Scale XYZ. |
| "*file* is not exported: the export cannot read it: ..." | A glTF saved from a `.max` file that the export refuses (see [glTF files saved from a .max file](#gltf-files-saved-from-a-max-file)). | Do as the message says, usually save the `.max` file as glTF again. |
| "The PACS primitive of this node is under a modifier. ..." | The PACS primitive export writes nothing for this node, and the view draws nothing for it. | Remove the modifiers of the node in 3ds Max. |
| "This file was last saved by a version of 3ds Max the editor does not support (Scene version 0x...). ..." | The file is read as a file of 3ds Max 9 or 2010; what its version stores otherwise may be shown wrongly. | Compare the scene with 3ds Max; save it from 3ds Max 9 or 2010 to edit it here. |
| "The materials '...' and '...' have names that differ only by letter case ..." | A sidecar cannot hold the NeL data of both. | For a glTF, keep the NeL data in the file; else rename one in the source file. |
| "The sidecar entry '...' matches no material of the model, which has '...': names bind exactly as written ..." | The letter case of the entry and of the material differ. | Write the name the same way in both. |
| "The names of the nodes '...' and '...' differ only by letter case, and the sidecar '...' would hold an entry for each: ..." | An edit of the NeL properties would give the sidecar two entries the export refuses as ambiguous. | Set the property on one of the two nodes alone, or rename one in the source file. |
| "The sidecar was not saved: the sidecar '...' holds ... which the save would write as ..." | A number of the sidecar does not hold in a float, the precision the editor writes. | Change that number in the sidecar, or take it out, then save again. |
| "'...' is left from a save of '...' that did not end ..." | A save was stopped in the middle; its temporary file stayed. | Compare it with the file, then remove it. |
| "'...nel.cfg' does not exist: textures are found by their paths only, not by their names in the texture folders." | The graphics folder has no `nel.cfg`. | Check the graphics folder; without the file, textures stored by name only are not found. |
| "*file* cannot be opened: Loading '...' would stop the editor (...), so it is not opened." | The libraries cannot read this file. | Open it in 3ds Max or the modelling tool; save it again from there. |
| "Loading '...' did not finish within 300 s, so it is not opened." | The file takes too long to load. | Open it again to retry. |
| "'...' cannot be read as a .max file: no scene was found in it (...)" | The file is not a `.max` file, or it is damaged. | Check the file. |
| "*n* textures of *m* materials are not found: the view shows magenta checks in their place, the Material panel lists them. The first: ..." | Textures of the model are not found. | Look at the Material panel of each material: it says what was looked for and what to do. |
| "Texture *n* of '*material*': '*file*' is not found: ..." | The file of the slot is not where the material says, nor in the texture folders. | Choose the texture again, or add the file to a texture folder. |
| "'*file*' is found as different files in several texture folders of graphics/nel.cfg." | Several texture folders have different files of that name. | Remove or rename the duplicates, or choose the texture by its path. |
| "Texture *n* of '*material*' has a bitmap without a file." | The slot holds a bitmap with no file. | Choose its texture. |
| "... is not inside the graphics folder" | You chose or dropped a texture from outside the graphics folder. | Copy it into the graphics folder and choose it from there. |
| "Texture *n* has no map: add a Bitmap to the slot in 3ds Max, then choose its file here." | A `.max` file does not take a new texture map in an empty slot. | Put a Bitmap into the slot in 3ds Max; then its file can be chosen here. |
| "texture slot *n* '...' (...): its placement stores ..., which ..." | The export leaves out a setting of the placement of the map: information where the NeL plug-in of 3ds Max leaves it out too, a warning otherwise. | Nothing, for information; see [The placement of a map](#the-placement-of-a-map). |
| "texture slot *n* '...' (...): ... is animated in the file and the material does not export its texture matrix: the value at frame 0 is baked into the texture coordinates of the mesh, the animation is not exported" | The texture does not move in the game. | For an offset, a tiling or the W angle, turn on **Export texture matrix**, and **Export animated materials** in the **Animation** rollout of the Node page of the nodes that show the material (the shape process writes the animation of a node with **Allow automatic animation**), to export the animation. A turn about U or V is animated by no export. |
| "The model '...' has the layout *n* of the NeL data, from before the placement of a map (its offset, tiling and angles) went into the texture coordinates of a mesh ..." | A glTF that an earlier version of the tools saved from a `.max` file: its placed maps show and export without their placement. | Save the `.max` file as glTF again. |
| "Texture *n* placement: the stored texture matrix has no inverse ..." | The NeL data of the material holds a texture matrix that gives no offset: the offset is shown as 0, and the W angle too where a tiling is 0. | Set the placement the slot should have before you save an edit of the material. |
| "No node is selected: select nodes in the Scene panel or in the view." | An assignment or a framing without selected nodes. | Select nodes first. |
| "'*node*' cannot take it: ..." | The node cannot take the material, with the reason. | See [Assigning materials](#assigning-materials). |
| "Rename '...' to '...'? The export changes with the name: ..." | The rename of a node changes more for the export than its name. | Read the list, then **Rename** or **Cancel** (see [Renaming a node](#renaming-a-node)). |
| "Another node of the scene is named '...' (...): ..." | Two nodes cannot share a name, whatever the case of its letters. | Choose a name no other node has. |
| "A model file binds its nodes to their NeL data, in the sidecar or in the file, by their names, so the editor does not rename them: ..." | The node of a model file is not renamed here. | Rename it in the tool the model is made with, and export again. |
| "'...' is read-only, and a material assignment is always written into the model file ..." | The glTF file is read-only, and an assignment goes into it. | Make the file writable (check it out), then assign again. |
| "*file* changed on disk since it was loaded." | Another program wrote the file. | **Reload**, or **Overwrite**. |
| "The version on disk now is replaced without a copy: the backup '...' (...) holds an older version of the file and is kept as it is. Copy the file first to keep the version on disk now." (on the bar and in the tooltip of Overwrite) | An **Overwrite** would replace what the other program wrote, and the complete `.bak` keeps an older version. | Copy the file first if you want to keep that version, then **Overwrite**; or **Reload**. |
| "The version on disk now is copied to the backup '...' before it is replaced.", "The backup '...' is not a complete file: the version on disk now is copied there before it is replaced." (tooltip of Overwrite) | An **Overwrite** copies what the other program wrote to the `.bak` first. | Nothing; the `.bak` holds that version afterwards. |
| "*file* can be written now: it was read-only on disk when it was loaded." | The file was made writable. | **Reload** to edit it. |
| "This scene cannot be saved: *reason*" (tooltip of Save) | The scene is read-only. | See [Read-only materials and models](#read-only-materials-and-models). |
| "Nothing was written: *n* change(s) of '...' cannot be written into the file" | Some edits cannot be saved into this `.max` file; the list says which. | Undo those edits, or make them in 3ds Max. |
| "Saving '...' failed: the saved file does not read back with the edits ... The file was put back as it was before the save." | The check after the save found a difference; the file is unchanged. | Report the file and the message. |
| "'...' was not saved: another file is loading in the background, or the lightmap preview is reading the scene. ..." | Another job holds the build the save needs. | Save again when the status bar says it is done. |
| "The sidecar '...' is read-only: make it writable (or check it out), then save again." | The sidecar file is read-only. | Make it writable, then save. |
| "The sidecar '...' has errors (see the messages): the editor does not write over it." | The sidecar cannot be read. | Repair it or move it away, then load the model again with **Revert to Saved** or **Reload**. |
| "The *driver* driver cannot be loaded: ... Choose another driver in View > Driver, or start with --driver." | The 3D driver does not start on this machine. | Choose another driver and start again. |
| "The *driver* driver cannot draw the selection outline of a view of ... pixels: ..." | The driver cannot draw the outline at this size of the view. | Choose another driver in **View > Driver**, or turn **View > Selection Outline** off. |
| "Checker and Textures Off: ... shown without their alpha channel (no cut-outs, transparency or masks): ..." | The scene has more textures with alpha than the view keeps for the display modes. | Use **Textured** to see their cut-outs and masks. |
| "The export tool ... is missing: the editor looks for it at '...'. ..." | **Export Scene** or **Save As glTF...** of a `.max` file needs a tool that is not beside the editor. | Install the tools package with the editor. |
| "*file* could not be saved as glTF: the tool failed (exit code 1): ..." | The `.max` converter failed on the file where an export tool of the build fails too, for the node and the reason the line gives; nothing is written (see [Save As glTF](#save-as-gltf)). | Change what the line names in the `.max` file, save it, and save it as glTF again. |
| "*file* is not exported: the names of these parts cannot name their files: ..." | An object or an instance group has a name no file can have. | Rename it in 3ds Max, save, and export again. |
| "Landscape: not lit, its tile bank is not found." | The zones of the scene have no tile bank, so they are not lit. | Open a zone of `landscape\ligo\<ecosystem>\max` whose bank is in the graphics folder. |
| Errors about a cache folder or a cache file | The thumbnail or probe cache in your user profile cannot be written. | Check the rights of the NeL folder of your profile; the editor keeps working without the cache. |

# Driving the editor from a program

A program on the same machine, such as a test script, can drive the editor through its control endpoint (`nl_material_editor --ctrl-listen`), described on [Material Editor Control Endpoint](/development/material_editor_control).

# Not yet

The editor does not do these yet:

- put a new texture map into an empty slot of a `.max` file, or turn a Bitmap of a `.max` file into a Multi Bitmap or back, unless the file holds a texture map with the same values;
- make cube maps;
- add, remove or reorder sub-materials, or switch their slots on and off;
- create a material;
- rename a texture map;
- assign materials in models of formats other than glTF, or in a glTF saved from a `.max` file; take the material away from a glTF primitive;
- make a value animated or constant, or edit animation keys: the timeline editor;
- preview the lightmaps of models other than `.max` files and the glTF files saved from them.

# See also

- [NeL Material Parameters](/drafts/nel_material_parameters): every parameter of the rollouts, the shader types, the presets and the texture slots
- [NeL-Specific glTF Extras](/drafts/nel_gltf_extras): the sidecar of a model and the NeL data in a glTF file
- [Creating Water Surfaces](/landscape/water_create): the water material
- [Introduction to the NeL Plugins for 3ds Max](/graphics/plugin_max)
- [Quick Start for Windows](/development/quickstart_windows)
- [NeL Material Editor: Design](/drafts/material_editor_design): how the editor works inside
- [Material Editor Control Endpoint](/development/material_editor_control)
