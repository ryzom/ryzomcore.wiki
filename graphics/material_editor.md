---
title: NeL Material Editor
description: Artists' guide to the NeL Material Editor: editing the NeL materials of the .max files and other models of the graphics folder, previewing them with the lights and lightmaps of the game, and saving them
published: true
date: 2026-11-30T00:00:00.000Z
tags: 
editor: markdown
dateCreated: 2026-11-30T00:00:00.000Z
---

The **NeL Material Editor** (`nl_material_editor`) edits the NeL materials of the models in the graphics folder of a Ryzom Core project without 3ds Max. It shows a material in the rollouts of the NeL Material you know from 3ds Max, draws the model with the NeL engine as the game draws it, and saves the materials back into the model's own files:

| Model | What a save writes |
| --- | --- |
| `.max` file | The same `.max` file, in place: the values of its existing NeL materials. |
| glTF model (`.gltf`, `.glb`) | The NeL data of its materials, in the file itself or in its sidecar beside it, as you choose (see [Saving other models](#saving-other-models)). |
| Any other model the editor reads (`.3ds`, `.ase`, `.blend`, `.dae`, `.fbx`, `.lwo`, `.obj`, `.ply`, `.stl`, `.x`) | Its sidecar beside it, `<model file name>.nel.gltf`. The model file is not changed. |

The editor works in the graphics folder only. It reads the source files there, exports nothing, reads no export or build output, and the only project files it writes are the ones you save. The build turns the saved files into shapes as usual.

What each parameter does at export, with its default and range, is on [NeL Material Parameters](/drafts/nel_material_parameters). This page is about the tool.

# Starting the editor

## From the quick start

The editor is built with the other tools of the quick start (see Run the tools on [Quick Start for Windows](/development/quickstart_windows)). Open the tools terminal with **cmd_tools.bat** in the project folder and type:

```
nl_material_editor
```

It opens on the project, with the graphics folder in **Browse**. It can also be given one file or folder to open, and a few options:

| Command | What it does |
| --- | --- |
| `nl_material_editor R:\graphics\stuff\tryker\decors\constructions\lod\tr_embarquadere.max` | Opens that model. A path from the current folder works too. |
| `nl_material_editor R:\graphics\stuff\tryker` | Opens with that folder selected in Browse. |
| `nl_material_editor --root <project folder>` | Works on another project. |
| `nl_material_editor --graphics <folder>` | Works on a graphics folder that is not inside a project, such as a bare graphics checkout. |
| `nl_material_editor --driver direct3d` | Uses that 3D driver for this run: `opengl`, `opengl3` or `direct3d`. |
| `nl_material_editor --help` | Lists the options. |

Artists who do not build the code get the editor in the tools package: **redist\\all.bat** (or **redist\\nel_tools_win_x64.bat** alone) puts it, with its Qt runtime and drivers, into **redist\\nel_tools_win_x64**. Start `nl_material_editor.exe` from there. It needs nothing beside it and no configuration: its settings, its log and its caches are in your user profile.

## How it finds the project

The project root is the nearest folder, going up, that contains a `.nel` folder: from `--root` when it is given, else from the file or folder you open, else from the folder the editor starts in. The graphics folder is `graphics` inside the root. Starting below **R:\\** works as well.

The editor never creates a `.nel` folder. Started outside a project, it says that no project root was found, in Browse and in the status bar, and offers nothing to browse: start it inside the project, or give `--root` or `--graphics`. **File > Recent Roots** switches to a project opened before; the open models are closed first, and you are asked about unsaved edits.

The texture folders are the `DatabaseTextureSearchPaths` of `graphics\nel.cfg`, as for the exporters. Without that file the editor says so once and finds textures only by the paths the materials store.

## The 3D driver

**View > Driver** chooses **OpenGL**, **OpenGL 3** or **Direct3D**. The choice is kept and applies from the next start; `--driver` chooses for one run. When a driver cannot start, the view says why: choose another one.

# The window

![The NeL Material Editor with a .max file open: Browse, Models and Materials on the left, the view with the Multi/Sub-Object panel under it in the centre, the Material panel on the right](/graphics/material_editor_window.png)

| Place | Panel | What it is for |
| --- | --- | --- |
| Left, top | **Browse** | The folders of the graphics folder. Folders whose name starts with a dot are left out. |
| Left, middle | **Models** | The models of the selected folder. Sidecars (`*.nel.gltf`) are not listed. A model with unsaved edits has a star; one that did not open has its own icon and the reason in its tooltip. |
| Left, bottom | **Materials** | A sample slot for each material of the shown model (see [Materials and sub-materials](#materials-and-sub-materials)). |
| Centre | The view | The model, drawn by NeL. Until a model is shown it draws a sphere. |
| Centre, bottom | **Multi/Sub-Object** | The slots of the selected Multi/Sub-Object. Hidden for other materials. |
| Right | **Material** | The rollouts of the selected material or sub-material, with **Revert** and **Save** at the bottom. |

The panels are separated by splitters you can drag; their sizes are remembered, and **View > Reset Layout** puts them back. **View > Theme** chooses **System**, **Light** or **Dark**.

The toolbar has, from the left: undo and redo; save, save all and revert; frame all and the background colour; the light bulb, **Lighting**, which drops down the Lighting panel; play; and the **Texture set** selector. The menus:

| Menu | Entries |
| --- | --- |
| **File** | **Save** (Ctrl+S), **Save All** (Ctrl+Shift+S), **Revert**, **Recent Roots**, **Exit** |
| **Edit** | **Undo** (Ctrl+Z), **Redo** (Ctrl+Y) |
| **View** | **Frame All**, **Previous View**, **Next View**, **Highlight Selection**, **Play Animation**, **Background Colour...**, **Lighting**, **Driver**, **Theme**, **Reset Layout** |
| **Help** | **About NeL Material Editor** |

The title bar names the shown model, with a star when it has unsaved edits, and the project.

The status bar shows passing hints on the left: what opens, what was saved, why an edit was refused. On the right it shows the state of the lightmaps when they are on, and the last error with a red light. An error stays until you press **Dismiss**; when it is long, its tooltip has the whole text. Errors also go to the editor's log, `%LOCALAPPDATA%\NeL\nl_material_editor.log`.

# Opening models

1. Select a folder in **Browse**. **Models** lists its `.max` files and the other models the editor reads. The editor remembers the last folder of each project.
2. Select a model. It opens in the background, and the window stays usable meanwhile: Models and the status bar show the stage ("Loading in a child process", then "Reading the scene and building its shapes").
3. When it is open, the view shows the whole model from three quarters above, **Materials** lists its materials, and the status bar says "*file* open".

What is wrong with the model as a whole is said once in the status bar, for example how many textures were not found. The details are with each material, in the Material panel.

## A model that does not open

A model is first loaded by a separate process of the editor, so that a file the libraries cannot read does not take the editor down. When the model does not open, Models marks it, and its tooltip and the status bar say why: "*file* cannot be opened: *reason*". [Messages and problems](#messages-and-problems) lists the common reasons. Click the model again in Models to try again from the start.

## Several models

Selecting another model keeps the ones opened before, with their edits and their undo history; selecting one of them again shows it at once. **Save All** saves every model with unsaved edits. Models stay open until you close the editor or switch to another project. When you close the editor with unsaved edits, it asks once for all of them: **Save All**, **Discard** or **Cancel**.

## Read-only materials and models

A material, or a whole model, can be read-only. The Material panel then says why in amber under the title and greys the controls, and the slot in Materials gets an orange corner. For a whole model, the tooltip of Save gives the reason too.

| Reason | What to do |
| --- | --- |
| The `.max` file is read-only on disk: "... is read-only (not checked out?): it is opened read-only ..." | Make it writable (check it out), then open it again: start the editor again, or open the project again from **File > Recent Roots**. |
| The file was last saved by a 3ds Max other than 3ds Max 9 or 3ds Max 2010. Its NeL materials say "the edits were checked on files of the Scene versions 0x200e and 0x2012, this file is ..." (0x200e is 3ds Max 9, 0x2012 is 3ds Max 2010). | Edit the file in 3ds Max, or save it once from 3ds Max 9 or 2010 to edit it here. |
| The editor cannot write the file back exactly: "Saving '...' is not available: a save would not give this file's Scene stream back ..." | Edit the file in 3ds Max. |
| A material of another class, such as a Standard material: "A material of another class than the NeL Material, shown as the exporter builds it: it cannot be edited here." The panel shows **Convert to NeL Material**, greyed with its reason. | Make it a NeL Material in 3ds Max. |
| A NeL Material saved with an old version of the NeL Material script: "A NeL Material of script version *n* is built as the Standard material it holds ..." | Open the file in 3ds Max with the current NeL Material script and save it. |
| A Multi/Sub-Object inside a Multi/Sub-Object, which the exporter builds as one material. | Change it in 3ds Max. |
| A material of a model without a name, or whose name another material of the model repeats (ignoring case). The NeL data of a material is bound to it by its name. | Give the materials names of their own in the source file and export it again. |
| The sidecar of the model, or the NeL data in a glTF file, has errors: "... has errors (see the messages): the editor does not write over it." | Repair the file, or move the sidecar away, then load the model again with **Revert**, or **Reload** on the bar that appears. |
| A lightmapped material of a glTF written by the `.max` converter. | Edit it in the `.max` file and convert it again. |
| "The file is being loaded again: it takes edits when the load is done." | Wait for the load. |

Single parameters can be greyed too, each with its reason: see [Greyed controls](#greyed-controls).

## Files changed on disk

When the window gets the focus back and when it shows a model, the editor checks whether the model's files changed on disk, for example because 3ds Max or version control wrote them. If so, a bar at the top of the Material panel says "*file* changed on disk since it was loaded." with two buttons:

- **Reload** loads the file again. The edits made here are dropped.
- **Overwrite** saves the edits made here over the file on disk. A `.max` file gets the edits applied to the file as it was loaded, so what the other program wrote is lost. Overwrite is greyed when there are no edits.

A Save in this state is refused with the same choice. A glTF model whose NeL data is kept in the file itself is not overwritten this way: reload it, then edit again.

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
| **Z** | Frame the whole model (also **View > Frame All** and the toolbar) |
| **Shift+Z**, **Shift+Y** | Previous and next view (also in the View menu) |
| Left click | Select the material under the cursor |

The keys work while the view has the focus: click in it first. The left and right buttons never move the view.

**Picking.** A left click on a surface selects its material: in Materials, and for a sub-material also its slot in Multi/Sub-Object. The Material panel shows it, and the status bar names it. With **View > Highlight Selection** on, which is the default, the selected material glows orange in the view for a moment whenever the selection changes.

**Animation.** **Play Animation** (toolbar and View menu) plays the animations the game plays on the model by itself, such as the moving texture of a waterfall. Without such an animation it is greyed with "The model has no animation to play".

**Texture sets.** The **Texture set** selector, 0 to 7, switches every Multi Bitmap in the view to that set, as the game switches the seasons of vegetation. Set 0 shows the file of **ID 1** of the **Additionnal bitmaps** rollout, set 1 the file of ID 2, and so on; a set without a file shows ID 1, as the game does.

**Water.** The view builds the water shape from the material as you edit it: its maps, the bump and displace scales and speeds, the height factor and the pool. For the reflections, see Previewing on [Creating Water Surfaces](/landscape/water_create).

The view draws every model at its finest level of detail, and a skinned mesh in the pose it was skinned in, without its skeleton. **View > Background Colour...** sets the colour behind the model; the lights are under [Lighting the view](#lighting-the-view).

# Materials and sub-materials

**Materials** has a slot for each material of the model: for a `.max` file, the materials of the objects the export builds. Each slot shows a sphere drawn by NeL with the material, under a light of its own, and the name under it. A water material shows its day environment map. The marks in the corners of a slot:

| Mark | Meaning |
| --- | --- |
| Three small stacked squares, top right | A Multi/Sub-Object. |
| Orange triangle, bottom right | The material cannot be edited; its tooltip says why. |

The tooltip of a slot gives the name, the kind (**NeL Material**, **Standard** or **Multi/Sub-Object**) and the first problem of the material.

Selecting a slot shows the material in the Material panel. Selecting a Multi/Sub-Object opens the **Multi/Sub-Object** panel under the view and selects its first sub-material. The panel lists the slots in the order the exporter uses: a sample, the **ID** of the slot, a button with the name and kind of the sub-material, and the **On/Off** switch where the slot has one. Click a button to edit that sub-material; the Material panel title then reads "*sub-material* (*Multi/Sub-Object*, ID *n*)", with the names of both. **Number of Materials** and the switches are shown but not edited: they are changed in 3ds Max.

**Multi Bitmap textures.** A texture slot that holds a NeL Multi Bitmap shows "Nel Multi Bitmap" on its map button. Clicking the button opens the **Additionnal bitmaps** rollout (spelled as in the NeL Material script) under **NeL Textures**, with the files of **ID 1** to **ID 8**:

![The NeL Textures rollout with a Multi Bitmap in Texture 1, and the Additionnal bitmaps rollout with the files of its IDs](/graphics/material_editor_multi_bitmap.png)

- **Get** chooses the file of that ID in the Select Texture dialog.
- **View** shows the file in the file manager.
- A right click on a file gives **Clear**.

Use the **Texture set** selector of the toolbar to see each set in the view.

**Missing textures.** A texture file that is not found is drawn with a placeholder in the view. Its map button gets a red frame, and the tooltip says what was looked for and where. The Material panel lists the problem under the title, with what to do. For a Multi Bitmap, the missing ID is written in red, and the tooltip of the map button says, for each missing ID, that the view shows ID 1 for that set, as the game does, or NeL's dummy texture when ID 1 is missing too.

# Editing a material

The Material panel shows the rollouts of the NeL Material in the order of 3ds Max. Click the title of a rollout to open or close it; the editor remembers which are open.

![The NeL Material rollout of a LightMap material, with the Light, Alpha, Z buffer, Water and Extended groups](/graphics/material_editor_nel_material_rollout.png)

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

**Colour swatches**:

- Click a swatch to open the Color Selector on it.
- Drag a swatch onto another one to copy its colour there. Hold Shift when you drop to swap the two colours.

**Map buttons** show the name of the texture map and its file, or **None**:

- Click to choose a file in the Select Texture dialog. For a Multi Bitmap, the click opens its **Additionnal bitmaps** rollout instead.
- Drop one texture file (`.tga`, `.png`, `.dds`, `.jpg` or `.jpeg`) from the file manager onto the button.
- Right click for **Clear**, **Copy** (the path of the file), **Paste** (a path from the clipboard), **Show in Folder**, and **Bitmap** or **Multi Bitmap** to change the kind of texture map.
- The triangle at the left of the button opens the placement of the slot under it: **Offset**, **Tiling** and **Angle** for U and V, the W angle, **U Tile** and **V Tile**, **Map Channel**, and **Crop** with its U, V, W and H. The angles are in degrees.

A chosen texture is stored as `R:\graphics\<path in the graphics folder>`, in the case of the file on disk, whichever drive letter the graphics folder has on your machine. The file has to be inside the graphics folder: a file from elsewhere is refused with "is not inside the graphics folder"; copy it into the graphics folder and choose it from there. The NeL Textures rollout reminds you that the game takes TGA or DDS files.

## The Select Texture dialog

![The Select Texture dialog: the texture folders on the left, the thumbnails of the selected folder on the right with the file of the slot selected](/graphics/material_editor_select_texture.png)

- On the left, the folders: the texture folders of `graphics\nel.cfg`, the folder of the model ("(folder of the model)"), and **Browse folders...**, which shows a tree of the graphics folder to pick any folder of it.
- On the right, the textures of the folder, with **Filter by file name** above them. The line at the bottom counts them, and the thumbnails still being made.
- **Select**, Enter or a double click takes the texture; **Cancel** leaves the slot as it was.

The title names the slot: "Select Texture: Texture 1", or "Select Texture: Texture 1, ID 2" for an ID of a Multi Bitmap. The dialog opens on the folder of the slot's file with the file selected, or else on the folder you used last, and keeps its size. Thumbnails are made in the background and kept in a cache in your user profile, so a folder opens fast the next time.

## The Color Selector

![The Color Selector: the hue and blackness field with the whiteness strip, the Red, Green, Blue, Hue, Sat and Value sliders, the New and Original swatches, Reset and Close](/graphics/material_editor_color_selector.png)

The **Color Selector** is the colour selector of the older versions of 3ds Max: the hue and blackness field with the whiteness strip beside it, the **Red**, **Green**, **Blue**, **Hue**, **Sat** and **Value** sliders with their spinners (0 to 255), the **New** and **Original** swatches, **Reset** and **Close**. Its title names the swatch, for example "Color Selector: Diffuse".

- The material and the view follow the colour while you move it.
- **Reset**, or a click on **Original**, returns to the colour the swatch had when the dialog opened on it.
- The dialog stays open beside the window, and there is only one: clicking another swatch moves it there.
- Everything you do in it, until you close it or move it to another swatch or another material, is one undo step.

The Lighting panel uses the same dialog for the colours of the lights.

## Values animated in the file

In a `.max` file, a parameter can be driven by an animation controller instead of a stored value. The exporter reads an On/Off controller, and a Linear or Bezier Float controller, at frame 0. The editor shows and edits that value, and the tooltip of the control says that it is "controller-backed". A save writes the new value at frame 0:

- an On/Off controller keeps its toggle frames, so the states after them are inverted too;
- a Float controller changes the key that gives the value at frame 0. A value at frame 0 that lies between two keys cannot be edited.

The save lists what it did as a note (see [Notes after a save](#notes-after-a-save)). A parameter driven by another kind of controller is greyed: the exporter does not read it, so an edit would not reach the game.

The texture placement of a slot can be animated too (offset, tiling and W angle with keys, as for a waterfall). Its spinners are greyed with "is animated (*n* keys)": **Play Animation** shows the animation, and the keys are edited in 3ds Max.

## Greyed controls

A greyed control says why in its tooltip. Besides the rules of the NeL Material rollouts, the reasons are:

- The parameter came with a later version of the NeL Material script: "... came with version 15 of the NeL Material script; this material is of version 14, which the file keeps." This is the case of the realtime reflection parameters of the **Water** group in materials of version 14, such as those of the original Ryzom files.
- A `.max` save cannot write it (see [Saving a .max file](#saving-a-max-file)).
- It is part of the mesh of a model file (see [Parameters that are part of the mesh](#parameters-that-are-part-of-the-mesh)).

When an edit is refused, the control goes back to the stored value, the reason pops up beside it, and the status bar shows it for a few seconds.

# Undo, redo and revert

- Every edit of a material can be undone: **Edit > Undo** (Ctrl+Z), **Edit > Redo** (Ctrl+Y), or the toolbar. The menu names the edit, for example "Undo Diffuse colour".
- A spinner drag, holding an arrow, everything done in the Color Selector before it closes, a colour drop or swap, a preset, a shader type, a texture choice and a switch of where the NeL data is kept are one step each. A typed value, a wheel step and a key press on a spinner are a step each.
- Each open model has its own history. Undo acts on the shown model; the histories of the others stay as they are.
- Undoing past a save marks the model as having unsaved edits again.
- **Revert** (File menu, toolbar, or the button of the Material panel) loads the model again from disk and clears its history. With unsaved edits it asks first: "Drop the unsaved edits of *file* (*n* steps) and load the file again? This cannot be undone." Answer **Drop the Edits** or **Cancel**. Revert is greyed when there are no edits and the file did not change on disk. While the model loads again, its last state stays shown, read-only.
- The lighting, the background colour, the texture set and the camera are settings of the view, not edits of a model: they are not undone and are never saved into a model.

# Saving a .max file

**Save** (Ctrl+S, the toolbar, or the button of the Material panel) saves the shown model; **Save All** saves every model with unsaved edits. Save is greyed when there is nothing to save or when the model cannot be saved, and its tooltip says which.

## What a save writes

- Every parameter of the rollouts of an existing NeL Material, in the NeL Material script version the material has (14 or 15).
- The shader type, with the hidden flags that follow it.
- In the texture slots: **Enabled**, **EnvMap**, and clearing a slot. For a texture map that only this slot uses: the bitmap file, the eight files of a Multi Bitmap (ASCII names only), the placement (offset, tiling, angles, **U Tile** and **V Tile**, map channel) and the crop with its Apply switch.
- The Standard material inside each NeL Material, which 3ds Max shows in its viewports and sample slots, is kept in step: two-sided, opacity, ambient, diffuse, specular, level, glossiness, self-illumination, and the diffuse map, which follows texture slot 1.

Everything else in the file stays as it was: the objects, their geometry and modifiers, the node properties, the other materials, and the animation apart from the values you edited. The file keeps the 3ds Max version it was saved in.

A texture map that another slot, material or modifier also uses is not changed in place, as that would change the others as well. The edit is taken only when the file holds another texture map with exactly the new values: the slot then points to that one. Otherwise it is refused, and the reason names what else uses the map.

## Checks around a save

1. The file on disk must still be the one that was loaded or last saved. Otherwise the save is refused and the changed-on-disk bar appears.
2. Every edit must be one the file can take. Otherwise nothing is written, and the error lists the edits that cannot be: "Nothing was written: *n* change(s) of '...' cannot be written into the file".
3. The new file is written beside the old one, read back and checked, then put in its place in one step.
4. The saved file is read again the way the exporter reads it, and every material is compared with what the editor shows. If anything differs, the save fails and the file is put back: "The file was put back as it was before the save."

## The backup

The first save of a file copies the file as it was to `<file>.max.bak` beside it, for example `tr_embarquadere.max.bak`. While that copy is a complete file, later saves keep it, so it holds the file as it was before the editor first changed it. To go back to it:

1. In the file manager, copy `<file>.max.bak` over `<file>.max`.
2. In the editor, the Material panel shows that the file changed on disk: press **Reload**.

When you are happy with the saved file, delete the `.bak`: the next save makes a new one. The `.bak` is not part of the model; do not commit it.

## Files that cannot be saved

| Case | What you see | What to do |
| --- | --- | --- |
| The file is read-only on disk | The model opens read-only (see [Read-only materials and models](#read-only-materials-and-models)). | Make it writable, then open it again. |
| The file was last saved by a 3ds Max other than 9 or 2010 | Its NeL materials are read-only. | Save it from 3ds Max 9 or 2010, or edit it in 3ds Max. |
| The editor cannot write the file back exactly | The model opens read-only: "Saving '...' is not available: ...". | Edit it in 3ds Max. |
| The file changed on disk | The changed-on-disk bar. | **Reload**, or **Overwrite**. |
| Another model is being loaded, or the lightmap preview is reading a scene | "'...' was not saved: a model loads in the background, or the lightmap preview reads a scene, ... Save again when it is done (the status bar says when)." | Wait until the status bar says it is done, and save again. |

## Notes after a save

What a save did that you may want to check is listed under the material's title as "Last save: ..." lines, and in the status bar, until the next save or a revert. For example:

- a value driven by a controller, whose animation changed around frame 0;
- a value of the Standard material inside a NeL Material that is animated or shared and so was not kept in step: 3ds Max shows the old value there, and the export reads the NeL values;
- a `.bak` that was not a complete file and now holds the file as it was before this save.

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

A save writes the full NeL data of the materials you edited. The other materials keep what they had, and a material that had no NeL data and was not edited gets none, so the build converts it as before. Everything else in an existing sidecar stays: the entries of other materials and the node properties among it. Before a new sidecar takes the place of the old one, it is read back the way the build reads it; if anything differs, nothing is saved. A read-only sidecar is refused: "The sidecar '...' is read-only: make it writable (or check it out), then save again." No backup copy of a sidecar is made.

## Materials without NeL data

A material that has no NeL data yet starts as a new NeL Material with the colours, the opacity, the two-sided setting and the diffuse texture of the model's material. Its Material panel says so: "No NeL data: a new NeL Material with the colours, the opacity and the diffuse texture of the model's material. Saving an edit writes its NeL data." Until you edit and save it, the build converts the model's own material, which can look different from the view.

A material whose NeL data was written by another tool, without the parameters of the rollouts, is imported from what that data determines, and the panel lists what it could not determine. Saving an edit writes the full data.

## NeL data in a glTF file

A glTF model can also keep the NeL data in its own materials. For a model that is not a `.max` file, the Material panel has the selector **NeL data:** at the top, with **in file** and **sidecar**:

- A glTF keeps its data where it is: in the file, in the sidecar, or, when both hold data, in the sidecar, which overrides the file. A note under the selector says so.
- A glTF that holds no NeL data yet takes your last choice; until you choose, that is the sidecar.
- Switching is one undo step. The note under the selector says what the next save does, for example "Saving moves the NeL data of the materials into the model file and takes it out of the sidecar." A sidecar left with nothing else is removed; one that holds other things keeps them.
- A save into the file changes only the NeL data of the written materials. Every other byte of the file stays, the buffers and the binary part of a `.glb` included.

For models of other formats the selector shows **sidecar**, greyed with the reason.

## glTF files of the .max converter

A glTF written by the `.max` converter is the file the build reads instead of the `.max` file, and it keeps its NeL data in the file: the editor edits its materials there, and the selector is greyed with "This glTF was written by the .max converter ...". The build does not read a sidecar beside such a file, and the editor warns about one. The materials of its lightmapped objects and its animation keys are edited in the `.max` file, which is then converted again.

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

The light bulb of the toolbar, **Lighting**, drops down the Lighting panel; it closes when you click elsewhere. **View > Lighting** has the same switches (the **View Lights**, **Scene Lights** and **File Lights** menus, each with **All On** and **All Off**), **Lightmaps**, the presets, **Reset Lighting** and **Lighting Panel...**.

![The Lighting panel with Lightmaps on: the preset, Ambient and Lights per model; the View, Scene and File lights with their switches, colours, roles and directions; the Lightmap layers; the summary line](/graphics/material_editor_lighting_panel.png)

| Set | Lights | Where they are |
| --- | --- | --- |
| **View lights** | **Key** (directional), **Fill** (point), **Camera** (point, off by default) | They follow the camera. **Az°** turns from behind the camera toward its left, **El°** rises above the view direction. The Camera light sits at the camera; its two spinners are where its light starts to fade and where it ends, in metres (12 and 20, as the player's light in the game). |
| **Scene lights** | **Sun** (directional), **Fill** and **Back** (point) | They stay in place around the model. **Az°** turns from +X toward +Y, **El°** rises above the horizontal. |
| **File lights** | The lights stored in the model | Where the file places them. They are all switched on whenever a model opens. |

Each light has a row: its switch; a colour swatch (the diffuse colour, or the ambient one for an ambient light) that opens the Color Selector; an arrow with **Diffuse Colour...**, **Ambient Colour...**, **Specular Colour...** and, for the built-in lights, **Reset This Light**; its role; and its direction, the Camera light's distances, or what the light of the file is (for example "point 2–5 m"). The check box of a set switches all its lights, and shows a partial state when some are on. A light of the file that could not be read is greyed.

At the top of the panel are **Preset** and **Reset**, the **Lightmaps** switch (see [Lightmaps](#lightmaps)), **Ambient**, and **Lights per model** (1 to 6).

| Preset | Lights |
| --- | --- |
| **Neutral Studio** | The Key and Fill of the View set, with a neutral ambient. This is the lighting of a first start. |
| **Day**, **Dusk**, **Night** | The Sun of the Scene set, with the colours of the sun of the game's continents at that time. |
| **Flat** | No light and a white ambient, for unlit and self-illuminated materials. |

A preset sets the switches and colours of all the built-in lights (the Camera light goes off too) and the ambient. It leaves their directions and the lights of the file alone. The preset shows **Custom** when the lights match none. **Reset** puts the built-in lights back in their places with Neutral Studio and switches the lights of the file on.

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
- **Neutral Studio** follows the camera, so the side you look at is always lit: good for working on colours and textures.
- Use **Flat** for unlit and self-illuminated materials, and to see a texture without shading.
- For **Specular** and **Glossiness**, turn the Key light with **Az°** and **El°** until the highlight sits where you want it.
- For screenshots of your work, switch on exactly the lights you want, set **View > Background Colour...**, turn **View > Highlight Selection** off so that no selection glows, and close the Lighting panel. The setup stays for the next start.

# Lightmaps

Materials with the LightMap shader get their lightmaps from the lightmapper of the build. The editor can calculate the same lightmaps and show them.

![A lightmapped building with Lightmaps off: its LightMap materials drawn as Normal materials lit by the lights of the view](/graphics/material_editor_lightmaps_off.png)

![The same building with Lightmaps on: its lightmaps calculated by the editor](/graphics/material_editor_lightmaps_on.png)

- With **Lightmaps** off, which is the default, a LightMap material is drawn as a Normal material lit by the lights switched on. Its Material panel says so.
- Switch **Lightmaps** on in the Lighting panel or in **View > Lighting**. The editor calculates the lightmaps of the shown model in the background, and each object shows its lightmaps as soon as they are ready. The Lighting panel and the status bar show the progress ("Lightmaps: 12 of 24 receivers (50%).") and the end ("Lightmaps: 24 of 24 receivers lit, in 0.2 s.").
- Nothing is written to disk. The result is a preview of what the build's lightmapper calculates with its default settings, from the materials as you edited them, unsaved edits included.
- Switching Lightmaps off shows the Normal stand-ins again. The switch is kept for the next start.
- A LightMap material without a texture in its first stage is drawn with a white texture while Lightmaps is on.

## Layers

The lightmapper makes one layer of lightmaps per light group of the lights, and one per animated light. The game switches and tints these groups, for day and night. The Lighting panel lists the layers under **Lightmap layers**: their names are "Group 0", "Group 0, *animated light*", "Scene Sun" for a Scene light in a layer of its own, or "Scene lights" when the Scene lights share one. The check box of a layer switches it, and the swatch of a layer of the file tints it, both at once, without a calculation.

![The workshop with all its lightmap layers on](/graphics/material_editor_layers_all.png)

![The same workshop with the layer of group 1 switched off](/graphics/material_editor_layer_off.png)

## What calculates again

| Change | Effect |
| --- | --- |
| The check box or colour of a layer | At once |
| The switch of a light of the file that is alone in its layer | At once: it switches its layer |
| The switch of a light of the file that shares its layer | Calculates the lightmaps again |
| A Scene light in a layer of its own: its switch and diffuse colour | At once; its ambient and specular colours do not reach lightmaps |
| A Scene light: its direction or distance | Calculates again |
| Scene lights that share one layer: their switches and colours | Calculates again |
| A material edit that changes what the lightmapper reads (shader, blend, alpha test, opacity, diffuse, two-sided, stained glass, the texture of the first stage), Revert, Reload | Calculates again |
| Other material edits | At once |

A calculation starts when the changes settle ("Lightmaps: calculating again when the changes settle."). A calculation that is running when a new one is needed is cancelled, so an outdated result is never shown. When you show another model, the calculation of the first one pauses, and it goes on when you show that model again.

## The Scene lights in the lightmaps

The Scene lights that are switched on are baked into the lightmaps too:

- each in a layer of its own, when the layers of the file leave room for three more;
- all in one shared layer, with their colours, when there is room for one;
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

To see a lightmapped interior as a player sees it at night: Lightmaps on, the layers as you want them, and the Camera light on.

## What is not lightmapped

- Objects with several levels of detail keep their Normal stand-in.
- Objects with no face of a LightMap material, or whose lightmap UVs are missing or out of range, are drawn without lightmaps: black but for the Camera light, as in the game.
- Skinned meshes are never lightmapped.

The line under the Lightmaps switch mentions problems of the scene; its tooltip lists them.

## Which models

- A `.max` file with at least one LightMap material: its scene as the export collects it. A `.max` file without one has the switch greyed: "No material of the model has the LightMap shader: it has nothing to lightmap."
- A glTF of the `.max` converter: the lightmap scene the converter stored in it, with the materials as they were converted.
- Other models carry no lightmap scene, and the switch is greyed: "A model read through assimp carries no lightmap scene ... Open the .max file for its lightmaps."

# Messages and problems

| Message (shortened) | What it means | What to do |
| --- | --- | --- |
| "No project root above '...': no folder from there upward contains a '.nel' folder." | The editor was started outside a project. | Start it inside the project, or give `--root` or `--graphics`. |
| "The project root '...' has no graphics folder" | The project has no `graphics` folder. | Check the graphics out into the project, or give `--graphics`. |
| "'...nel.cfg' does not exist: textures are found by their paths only, not by their names in the texture folders." | The graphics folder has no `nel.cfg`. | Check the graphics folder; without the file, textures stored by name only are not found. |
| "'...' is outside the graphics folder '...': the editor works in the graphics folder only." | A file or folder outside the graphics folder was given to open. | Open a model of the graphics folder. |
| "*file* cannot be opened: Loading '...' stopped the probe process (...): the editor does not open it." | The libraries cannot read this file. | Open it in 3ds Max or the modelling tool; save it again from there. |
| "Loading '...' did not finish within 300 s: the probe was stopped." | The file takes too long to load. | Click the model again to retry. |
| "'...' cannot be read as a .max file: the .max library finds no scene in it" | The file is not a `.max` file, or it is damaged. | Check the file. |
| "*n* textures of *m* materials are not found: the view shows the placeholder for them ..." | Textures of the model are not found. | Look at the Material panel of each material: it says what was looked for. |
| "Texture slot *n*, '*path*': ... not found in '...'" | The file of the slot is not where the material says. | Update the graphics folder, or choose the texture again. |
| "... is in none of the *n* texture folders" | The material stores only the file name, and none of the texture folders has the file. | Add the texture to a texture folder of `graphics\nel.cfg`, or choose it again. |
| "... is found as *n* different files" | Several texture folders have different files of that name. | Remove or rename the duplicates, or choose the texture by its path. |
| "Texture slot *n* has a bitmap without a file." | The slot holds a bitmap with no file. | Choose its texture. |
| "... is not inside the graphics folder" | You chose or dropped a texture from outside the graphics folder. | Copy it into the graphics folder and choose it from there. |
| "the slot holds no texmap: a texmap of another kind is a structural edit" | A `.max` file does not take a new texture map in an empty slot (see [Not yet](#not-yet)). | Put a texture map into the slot in 3ds Max; then its file can be changed here. |
| "*file* changed on disk since it was loaded." | Another program wrote the file. | **Reload**, or **Overwrite**. |
| "This model cannot be saved: *reason*" (tooltip of Save) | The model is read-only. | See [Read-only materials and models](#read-only-materials-and-models). |
| "Nothing was written: *n* change(s) of '...' cannot be written into the file" | Some edits cannot be saved into this `.max` file; the list says which. | Undo those edits, or make them in 3ds Max. |
| "Saving '...' failed: the saved file does not read back as the document ... The file was put back as it was before the save." | The check after the save found a difference; the file is unchanged. | Report the file and the message. |
| "'...' was not saved: a model loads in the background, or the lightmap preview reads a scene ..." | Another job holds the build the save needs. | Save again when the status bar says it is done. |
| "The sidecar '...' is read-only: make it writable (or check it out), then save again." | The sidecar file is read-only. | Make it writable, then save. |
| "The sidecar '...' has errors (see the messages): the editor does not write over it." | The sidecar cannot be read. | Repair it or move it away, then load the model again with **Revert** or **Reload**. |
| "The *driver* driver cannot be loaded: ... Choose another driver in View > Driver, or start with --driver." | The 3D driver does not start on this machine. | Choose another driver and start again. |
| "The other project was not opened: the models of this one have unsaved edits." | You answered Cancel when switching projects. | Save or discard the edits first. |
| Errors about a cache folder or a cache file | The thumbnail or probe cache in your user profile cannot be written. | Check the rights of the NeL folder of your profile; the editor keeps working without the cache. |

# Driving the editor from a program

A program on the same machine, such as a test script, can drive the editor through its control endpoint (`nl_material_editor --ctrl-listen`), described on [Material Editor Control Endpoint](/development/material_editor_control).

# Not yet

The editor does not do these yet:

- put a new texture map into an empty slot of a `.max` file, or turn a Bitmap of a `.max` file into a Multi Bitmap or back, unless the file holds a texture map with the same values;
- make cube maps;
- add, remove or reorder sub-materials, or switch their slots on and off;
- create a material, or convert a Standard material (**Convert to NeL Material** stays greyed);
- rename a material or a texture map;
- make a value animated or constant, or edit animation keys: the timeline editor;
- preview lightmaps of models read through assimp, other than the glTF files of the `.max` converter;
- close a single model.

# See also

- [NeL Material Parameters](/drafts/nel_material_parameters): every parameter of the rollouts, the shader types, the presets and the texture slots
- [NeL-Specific glTF Extras](/drafts/nel_gltf_extras): the sidecar of a model and the NeL data in a glTF file
- [Creating Water Surfaces](/landscape/water_create): the water material
- [Introduction to the NeL Plugins for 3ds Max](/graphics/plugin_max)
- [Quick Start for Windows](/development/quickstart_windows)
- [NeL Material Editor: Design](/drafts/material_editor_design): how the editor works inside
- [Material Editor Control Endpoint](/development/material_editor_control)
