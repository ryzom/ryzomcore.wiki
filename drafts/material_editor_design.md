---
title: "NeL Material Editor: Design"
description: Design and state of the NeL Material Editor, a Qt tool that edits the NeL materials of the models in a project's graphics folder, in the .max files themselves or in a materials sidecar beside any other model file
published: true
date: 2026-11-29T00:00:00.000Z
tags: 
editor: markdown
dateCreated: 2026-11-29T00:00:00.000Z
---

The NeL Material Editor (`nl_material_editor`, `nel/tools/3d/material_editor`) is a standalone Qt application. An artist browses the graphics folder of a project, selects a model file, sees it in a NeL viewport, edits its NeL materials in panels laid out like the rollouts of the NeL Material script, and saves. It replaces the editing of materials in the modelling program's material editor, and it is the authoring tool for the materials sidecar of [NeL-Specific glTF Extras](./nel_gltf_extras).

This page records the design and says, for each part, whether it exists. **Implemented** means the code is there (the test programs are listed under Tests); **designed, not implemented yet** means the design is settled and the code is not. Where the design leaves a decision to the maintainer, the point is listed under Open points with the default the code uses.

The parameters the editor edits, their defaults, ranges and effect at export are on [NeL Material Parameters](./nel_material_parameters). The artists' user guide is not written yet; the interface is still changing.

# Purpose and place in the pipeline

| Source file in the graphics folder | What the editor writes | Read by |
|---|---|---|
| `model.max` | The same file, edited in place (designed, not implemented yet) | The `.max` exporters |
| `tree.obj`, or any other file assimp reads | `tree.obj.materials.gltf` beside it; the model file is not changed (implemented) | `mesh_export --materials` |

- The input is source files of the project's graphics folder: `.max` files and the model files that assimp reads. The editor reads nothing else: no pipeline export directory and no build output. Models are evaluated and built for NeL in memory when they are opened.
- A `.max` file is edited in place: the materials inside the scene file change (**designed, not implemented yet**; see Saving).
- A model file of any other format keeps its file untouched. Its materials are saved in a glTF sidecar beside it (**implemented**).
- It is not a plugin of Ryzom Core Studio and shares nothing with it.
- Out of scope: node properties (a separate tool that writes the same sidecar format, see [NeL-Specific glTF Extras](./nel_gltf_extras)), landscape, particle systems, lightmap calculation, editing geometry or UVs.

Requirements the design follows:

- Open `.max` files directly, edit their NeL materials and save them; open any file assimp reads and save its materials as metadata.
- Find the project root by the parent folder that holds `.nel`; never rely on a drive letter being mapped. `R:` is the project root at NeL level, and the old `W:/database` remapping to `R:/graphics` is understood.
- An interactive NeL viewport with the navigation of the Zone Painter; the old-style material selector (sample slots); a material panel that is laid out like the rollouts of the NeL Material script and matches its exposed properties. No generic property browser: purpose-built editing components that artists who used the old tooling already know.
- Multi/Sub-Object materials, multi bitmap switching and every other special feature that material export supports.
- A task-oriented interface that prefers sidebars and toolbars over pop-up windows for common tasks.
- A fully functional and reliable undo stack.
- The graphics folder is the only input. Unit tests and integration tests.
- A stretch goal: full editing of material animation (moving UVs, as used for waterfalls) with a timeline editor.

## Status

| Part | State |
|---|---|
| Window, panels, menus, toolbar, status bar, settings | Implemented |
| NeL viewport, navigation, lighting, picking, highlight, texture set selector, playback of default animations | Implemented |
| Materials grid with sample slots, Multi/Sub-Object panel, Material panel with all rollouts, Select Texture and Colour Selector dialogs | Implemented |
| `nel_material` library: parameter catalogue, logic, build, JSON codec; the shape exporter builds its materials with it | Implemented |
| Loading `.max` files and assimp models in memory, with the probe in a child process | Implemented |
| Document model, undo and redo | Implemented |
| Reading and writing the sidecar | Implemented |
| Saving `.max` files, in every stage | Designed, not implemented yet. The Save action is disabled with the reason "Saving .max files is not available yet". |
| Adding, removing and reordering sub-materials, new materials, converting a Standard material | The commands and the panel actions exist and are tested on a test backend; neither file backend enables them yet (the tooltips say so). |
| Animation timeline | Designed, not implemented yet. Play already runs the default animations of the model. |
| Shape process: skipping `*.materials.gltf` as models, passing a model's sidecar to `mesh_export --materials`, counting its modification time | Designed, not implemented yet. `mesh_export --materials` exists. |

# Window layout

One main window with three columns and no file dialog in the normal flow. The proportions of the maintainer's sketch are the default (the left column a quarter of the width, the right column 30 percent); the splitters are resizable and their sizes are remembered.

![material_editor_sketch.png](/drafts/material_editor_sketch.png)

| Place | Panel | Content |
|---|---|---|
| left, top | Browse | The directory tree of `<root>/graphics`, folders only. |
| left, middle | Models | The model files of the selected folder: `.max` and the formats assimp reads. A star marks a model with unsaved edits; a model that did not open carries the reason as its tooltip. Files named `*.materials.gltf` are sidecars, not models. |
| left, bottom | Materials | A grid of sample slots, a sphere with the name under it, one per material of the open model. A Multi/Sub-Object is one slot with a mark in a corner; a material that cannot be edited has a mark in another corner. |
| centre | Viewport | The model rendered by NeL. |
| centre, bottom | Multi/Sub-Object | "Number of Materials" and one row per slot, in the exporter's order: a small sample, the stored id, a button with the name and type of the sub-material, and the on/off switch where the slot has one. Shown for a selected Multi/Sub-Object. |
| right | Material | The rollouts of the NeL Material script for the selected material or sub-material, in a scroll area, each collapsible and remembered. Above them the reason why the material cannot be edited and what is wrong with it; a bar when the file changed on disk (Reload, Overwrite); "Convert to NeL Material" for a Standard material. Revert and Save at the bottom. |
| under the viewport | Timeline | The strip of the animation timeline. **Designed, not implemented yet**; the window has the place for it. |

The toolbar carries undo, redo, save, save all, revert, frame, background colour, key light, play, and the texture set selector (sets 0 to 7). The menus add the recent project roots, the view history, highlight selection, the light direction and colours, the choice of the 3D driver and of the theme (light, dark, system), and a reset of the layout. The status bar shows hints and the last error, which stays until it is dismissed and is also written to the log.

The formats Models lists are the extensions `max`, `3ds`, `ase`, `blend`, `dae`, `fbx`, `glb`, `gltf`, `lwo`, `obj`, `ply`, `stl` and `x`. The list is provisional (see Open points).

## Dialogs and why they are dialogs

The task-oriented layout avoids pop-ups for common tasks. Two tasks stay dialogs by the maintainer's decision: choosing a texture is not an always-on task, and this is not a painting application, so choosing a colour does not need a docked panel either. Both follow the behaviour of the old tooling.

- **Select Texture** is modelled on the texture browser of the earlier material editor. On the left a list of texture folders: the `DatabaseTextureSearchPaths` of `graphics/nel.cfg`, the folder of the current model, and a last entry that opens a folder tree to pick any folder of the graphics folder. On the right the thumbnails of the selected folder with a filter field. Select, Enter or a double click takes the texture; Cancel leaves. The size of the dialog and the folder shown last are remembered. The thumbnails are made on worker threads and kept in a cache (see Settings and storage).
- **Colour Selector** is modelled on the colour selector of the modelling program in its older versions: a hue-by-blackness field with a whiteness strip, Red, Green, Blue, Hue, Sat and Value sliders with spinners, a swatch of the new and the original colour, Reset and Close. It is modeless and there is one of them: clicking another swatch moves it. The material and the viewport follow the colour while the dialog is open, and the whole session until it is closed or moved is one undo step.

The controls of the Material panel are the legacy ones: the spinner (an edit field with arrows, vertical drag, right click to the minimum, Ctrl for fine and Alt for finer steps), the colour swatch (a click opens the Colour Selector, a drag copies or swaps a colour), the map button (shows the texmap and its file; a click opens Select Texture; a dropped file is taken), check boxes, drop-down lists, radio buttons and group boxes.

# Architecture

| Library | Role |
|---|---|
| `nel_material` (static, NeL and `nel_gltf`, no Qt) | `material_params`: every parameter of the script as typed data, per material. `material_catalogue`: the one table that describes each parameter (name, block, type, default, range, label, rollout, items, script version, export fallback). `material_logic`: the derived flags, the enable rules, the presets. `material_build`: parameters to `NL3D::CMaterial` and the mesh-side information. `material_script_json`: parameters to and from the sidecar's JSON object. |
| `nl_material_editor_widgets` (Qt) | The rollout layout engine, the spinner, swatch, map button, group box, the Colour Selector, the Select Texture dialog, the thumbnail cache and provider. |
| `nl_material_editor_doc` (Qt Core and Gui, no widgets) | Sessions and documents, the material node tree, the undo commands, the two backends, the sidecar reader and writer, the probe. |
| `nl_material_editor_lib` (Qt Widgets) | The window and its panels, the viewport (`CViewportCore` without Qt, the widget, the navigation input, the sample renderer, the scene binding), the bindings of the panels to documents. `nl_material_editor` is its `main.cpp`. |
| existing libraries | `pipeline_max` and `pipeline_max_export_common` read the `.max` files; `pipeline_max_export_shape` extracts materials and builds shapes (`MAXSHAPE::buildSceneShapes`); `mesh_utils` imports and builds the assimp models; `nel_gltf` holds the glTF codec; `nelpipeline` holds `CProjectConfig` and `CAssetPaths`. |

## One implementation of "script parameters to material"

The build of a NeL material from its script parameters exists once, in `nel_material/material_build.cpp`. The shape exporter reads the scene objects into a `NLMTL::CMaterialParams` (extraction, `pipeline_max_export_shape/material_build.cpp`) and calls the same build; the editor's preview and the sidecar writer call it too. The split was made so that every exporter output stays byte-identical to what it was before: the exporters pass the option `CheckValues = false`, so their materials reach NL3D as they always did, its asserts included, while the editor refuses values NL3D would stop on and says which and how to correct them.

## The document model

Undo is not tied to widgets. Every change is a command on a document, and widgets only display the model and send edit requests.

- A document is one open model file. It holds a tree of material nodes with stable ids that are never reused within the document, the shapes built in memory, and a `QUndoStack`. The session holds one document per open model, and a `QUndoGroup` with the stack of the shown one active.
- A parameter is addressed by its catalogue key (a script parameter, or a field of the texmap of a `tTexture_N` parameter), a material by its node id. A command holds ids and values, never pointers into the objects of a backend.
- The model has no mutators other than the commands.
- Continuous edits (a spinner drag, a slider, the Colour Selector) merge into one command per interaction: commands with the same node and the same non-zero interaction id merge, keeping the first old values and the last new ones, and the merged command disappears when the values are back where they started.
- A preset, a shader type change or a texmap kind change is one command that holds every parameter it sets and never merges.
- The clean state is the stack's clean index. Saving sets it; undoing past a save makes the document dirty again; revert loads the file again and clears the stack.
- Structural commands (a new material, a sub-material inserted, removed or moved, a Standard material converted) keep the objects they remove alive inside the command.
- The sample images and the view see a change through the document's signals: `materialChanged` with the keys that changed and what has to be rebuilt, `structureChanged`, `shapesRebuilt`.

# Project root and path rules

**Project root.** The root is the nearest ancestor of the opened file (or of the start folder, or of `--root`) that contains a `.nel` directory. The graphics folder is `<root>/graphics`. Without a `.nel` the editor says so and offers nothing to browse; it never creates a `.nel`. `--graphics <dir>` names the graphics folder of a layout without `.nel` (a bare graphics checkout, a test tree) and is the only other way to set it.

**Configuration.** `graphics/nel.cfg` is read through `NLPIPELINE::CProjectConfig` for `DatabaseTextureSearchPaths`. `CProjectConfig::init` takes a `.nel` directory into account, and the class gained `getAssetRoot()`, `getProjectRoot()` and `getDatabaseTextureSearchPaths()`; its `release()` removes only the search paths its `init` added instead of wiping the other `CPath` state. The editor reads the configuration once and releases it at once, so nothing of it stays in the process-wide search paths. `RemapExtensions` of the same file is not read.

**Authored path to file.** The rules are `NLPIPELINE::CAssetPaths` (`nel/include/nel/pipeline/asset_paths.h`), in the order they apply:

| Rule | Authored form | Result |
|---|---|---|
| 1 | Any | Cleaned: cut at the first NUL, trailing spaces dropped, `\` made `/`, repeated `/` collapsed (except a leading `//`), `.` components dropped. A `..` component is refused. |
| 2 | A drive letter (any) or a leading `/` followed by `graphics` or `database`: `R:\graphics\stuff\x.tga`, `W:\database\stuff\x.tga` | The rest is relative to the graphics folder. The drive is not looked at: `R:` need not be mapped. |
| 2 | The historical shares `//amiga/3d/database/...` and `//database/...` | The rest is relative to the graphics folder. |
| 2 | A relative path, with or without a leading `graphics` or `database` | Relative to the graphics folder. |
| 2 | A drive path into another folder of the project root (`leveldesign`, `sound`, `code`, `patchman`, `pipeline`, `redist`, `distribution`, `pub`, `build_*`) | Reported as outside the graphics folder; not read. |
| 2 | Any other drive or network path (`E:\Work\x.tga`) | Reported as an unknown prefix; not read. |
| 3 | The components | Matched against the real directory listings: the exact name, else the one entry that differs only in ASCII case; several such entries are an ambiguity error. The result carries the case of the file system. |
| 4 | Textures only | When the file is not there: the same directory and stem with the extensions `png`, `tga`, `dds`, `jpg` in this order; then the bare file name through the texture folders (the `DatabaseTextureSearchPaths`, and for an assimp model the folder of the model first): the exact name first, then the same stem with the extensions. The same name in several folders as files that differ is an ambiguity error; identical copies are not. |

A miss is an error value, not a substitution: the authored string, its normalised form, the rule that failed and a remedy, shown on the slot. A texture that does not resolve gets an empty file name in the preview, so NeL shows its placeholder, and the node carries a problem naming the string.

**File to authored path.** What the Select Texture dialog stores in a slot, for both kinds of document, is `R:\graphics\<relative path>` with backslashes and the case of the file on disk (`CAssetPaths::toAuthoredPath`). NeL data (`CTextureFile`, the built `nel_tex<i>_file` keys of a sidecar) gets the bare file name (`CAssetPaths::bareName`), as the exporters always wrote it.

# Loading

**`.max` files.** `PMAXLOAD::loadMaxFile` reads the scene; `MAXSHAPE::buildSceneShapes` is the per-node flow of the shape exporter extracted into a shared unit, and builds the shapes in memory without writing a file. For each node it returns the shape, the node's world matrix and, for every built material, the scene material object, the sub-material slot and the index of the material in the shape after the exporter's material optimisation. The editor builds with the lightmap shader off, skinned meshes rigid (in the node's local space at the pose they were skinned in, without a skeleton), and with an option to build every geometry node, including the ones the shape process does not export. Water shapes, flares and remanence shapes come from their own builders. Referenced files (XRef sources, interface files) are loaded through the cache of the loading library under the database root, the graphics folder.

The materials of the nodes become material nodes of several kinds. A NeL Material of script version 14 or 15 is read into its parameters and is editable. A Multi/Sub-Object holds its sub-materials as slots in the exporter's order. Anything else is shown read-only with the reason: a NeL Material of an older script version (the exporter builds it as the Standard material it holds), a Standard material (shown as the exporter builds it), a Multi/Sub-Object inside another one, a material the exporter replaces by its default.

**Assimp models.** `mesh_utils` is split into import (the assimp scene stays alive), build (shapes in memory) and export (write); the editor uses the first two. A material is bound **by name**, ASCII case-insensitive, as the shape process's loader binds it, never by position:

| Binding | When | Parameters come from |
|---|---|---|
| script | The sidecar has an entry of that name with a `nel_material_script` object | the object |
| imported | The entry has only the built `nel_*` keys, or the model has a legacy `.nelmeta` file | the built material, as far as it determines the parameters (see [NeL-Specific glTF Extras](./nel_gltf_extras)); the rest has the values of a new material |
| converted | No entry | A new material with the colours, the opacity and the diffuse texture of the model's material; saving adds its entry |

A material without a name, or whose name another material of the model repeats ignoring case, is listed read-only with the reason: the name has to be fixed in the source file. A sidecar with errors opens the model read-only, because the editor does not write over a file it cannot read. A glTF written by the `.max` converter (it has `asset.extras.nel_source`) opens read-only: its materials belong to the `.max` file.

The materials of the built shapes are the ones the parameters build, so that the view shows what the shape process builds from the sidecar once it is saved.

**The probe.** The `.max` library and assimp can stop the process on input they do not expect, and such a file must not take the session down. A file is first loaded by a child process of the editor itself (`nl_material_editor --probe <file>`) that loads and builds it as the backends do, without a window or a 3D driver, prints one `PROBE` line (ok, or failed with the reason) and exits with 0 or 1; a file the libraries stop on ends the child with their exit code. The editor reads the result before it loads the file itself. A failed probe shows the reason in the status area and marks the file in Models. The result is cached by path, size and modification time, together with the settings of the probe and the editor's executable.

# Live preview

A parameter edit builds the material of that node again (`CDocument::buildMaterial`, the exporter's build with the preview's texture names) and gives it to every place that uses it: `CMeshBaseInstance::Materials[index]` of each instance of a shape built from it. Edits that change what the shape itself contains also build those shapes again; that runs from the event loop, or at once on request.

| Edit | What is built again |
|---|---|
| any change of a value of a NeL material | the material |
| the kind of a texmap, a map channel, a crop field, a slot's enable flag or texgen flag, `bColorVertex`, `bAlphaVertex`, `iAlphaVertexChannel`, `bUnlighted`, `iLightMapChannel`, the shader type with its derived flags; `bAlphaBlend` or `bAlphaTest` while `bAlphaVertex` is or was set | the material and the shapes that use it (vertex format, UV routing, crop baked into the UVs, vertex colours) |
| a material that is or was a water material, a rename | the material and its shapes |
| `cDiffuse` or `pOpacity` of a material used by a shape that carries vertex colours (`.max` documents) | the shapes: the mesh build bakes them into the vertex colours |
| a texture matrix track | nothing is built yet; the playback runs the default animations as loaded |

An assimp document is more selective: its mesh build reads no UV routing, crop, vertex colour or water parameter, so its shapes are built again only when `bUnlighted` or the shader type changes.

The water shape of a `.max` node is built from the values stored in the file by the water builder, which does not take the editor's parameters. An edited water material is not previewed, and the node carries a note saying so.

**The viewport.** A plain widget with a native window; the 3D driver binds its own context to it when the widget is first shown. Mouse, wheel and keys come from Qt and go to `NL3D::CNavMouseListener`, with the modifier state Qt reports, because the driver's own event forwarding does not carry modifiers and keys reliably inside Qt. The bindings are the Zone Painter's (see [Zone painter: artist user stories](./zone_painter_ui_stories)): middle drag pans, Ctrl+middle pans faster, Shift+middle pans along one axis, Alt+middle orbits, Ctrl+Alt+middle dollies, the wheel zooms toward the view target, Z frames the model, Shift+Z and Shift+Y step back and forth through the view history. The left and right buttons are never navigation: a left click selects the material under the cursor. The framing radius and the closest approach follow the size of the model instead of the landscape constants of the Zone Painter. Frames are drawn on a timer while the view is shown and its window is not minimised; losing the focus does not slow it. OpenGL is the default driver; OpenGL 3 and Direct3D are selectable (View, Driver) and the choice applies at the next start. The key light follows the camera; its direction and colour, the ambient colour and the background colour are in the View menu.

**Sample slots.** Each material is drawn on a sphere into an offscreen target by the viewport's driver, lazily, off the interaction path, and kept by material and revision. The Materials grid and the Multi/Sub-Object rows use these images.

**Texture sets.** The toolbar selector calls `selectTextureSet` on every instance, which previews multi bitmap textures (the seasons).

# Saving

## Common rules

- Save writes only a dirty document. The size and modification time of the model file and of the sidecar are compared with the values at load. A file that changed on disk is not overwritten: the Material panel shows the bar with Reload and Overwrite, and the window asks once for every unsaved model when it closes (Save All, Discard, Cancel).
- A save writes to a temporary file in the target directory (`<name>.savingN`) and replaces the target with `CFile::replaceFile`. Then it reads the result back and compares it with the document: a mismatch is a failed save, the original stays and the temporary file is removed. Revert loads again from disk and clears the undo stack.
- A save is refused, and its control disabled with the reason as tooltip, for a read-only document and for a backend that cannot write.

## Sidecar (implemented)

For an assimp model the sidecar is `<model file name>.materials.gltf` beside the model (for `tree.obj`: `tree.obj.materials.gltf`). The format is under [Materials sidecar](./nel_gltf_extras). Saving:

- writes one entry for every named material of the model, in the model's order, changed or not; materials without a name or with a repeated name are not written; entries of the file that match no material of the model are kept as they were;
- builds each entry's `nel_*` keys from the parameters with the exporters' bare texture names, and refuses a save that cannot build one (the message names the parameter) or whose colours do not fit eight bits per channel (the sidecar stores `rrggbb`);
- checks what it wrote before it replaces the file: the temporary file is read by the shape process's own loader (`loadMaterialSidecars`), which must build the same material as the editor for every entry, with the same stained glass flag, and by the editor's reader, which must return the same parameters; after the replacement the file on disk is compared with what was written;
- makes no backup copy of the sidecar.

## `.max` files (designed, not implemented yet)

Saving edits the materials inside the scene file, in three stages. A stage that is not implemented is a disabled control with a tooltip, never a silent no-op.

1. **In place.** Every constant parameter of an existing NeL material (the ParamBlock2 values), the placement values of existing texmaps (offset, tiling, angles, wrap, map channel), the names of materials and texmaps, the texture file strings of existing bitmap and multi bitmap texmaps, pointing a slot at a texmap that already exists in the file, and the node flags that the animation export needs. The parameter ids come from the script version of each material (the tables of versions 14 and 15, see [NeL Material Parameters](./nel_material_parameters)); a cross-check against the schema stored in the file's configuration stream is part of the design. The derived flags are written with the shader type. The Standard delegate is kept in step for the values the script mirrors (the colours, the opacity, the first two maps), so that the modelling program shows the same look.
2. **Structural.** A new bitmap texmap in an empty slot, adding, removing and reordering sub-materials, a new NeL material, converting a Standard material. New objects are imported from a template scene shipped with the tool, saved once from the modelling program per supported file version, which holds a default NeL material with a bitmap in slot 1 and a Multi/Sub-Object parent; the class directory and the storage indices are remapped. This needs library prerequisites that do not exist yet: inserting objects into the scene container, fixing up raw storage indices, a class directory keyed by superclass and class, an orphan insert and remove API, and creating objects from a template.
3. **Animation.** Editing the keys of existing linear float controllers on the placement coordinates; then turning a constant into an animated value and back (new controller objects, the stage 2 machinery).

**File versions.** The scene is written in the version it was read; there is no conversion. Saving is enabled for the file versions that the library's write checks cover, `0x200e` and `0x2004`; other versions open read-only with the reason. Files of the newest program versions (`0x2012`) keep their texture paths in an asset stream that the library does not decode: their values can be edited and their texture paths cannot, and the control says why.

**Backup.** The first save of a `.max` file in one run of the editor keeps `<name>.max.bak` when none exists, as the Zone Painter does. Every stream the editor does not touch stays byte-identical, and streams the library does not know are carried over verbatim.

**Write prerequisites in the library** (**designed, not implemented yet**): name and string setters, the bitmap path setter, setting a texture reference, a decode fix for the table parameters, writing keyframer keys, reading the script schema from the configuration stream, a class lookup that does not collide, an assertion on an unknown object index, and a save helper that keeps the original streams, carries the unknown ones and verifies the result.

# Animation timeline

What exists: the model holds the animation of a texmap as five tracks per slot (U and V offset, U and V tiling, W angle); the tracks are read from `.max` files (linear float controllers as editable keys, Bezier and other controllers as read-only information) and from the sidecar; `CDocument::setTrack` is a command; and Play on the toolbar runs the default animations of the model, the texture matrix tracks among them, through NL3D's channel mixer and the animated materials, as the game does.

Designed, not implemented yet: a strip under the viewport with a ruler in frames (4800 ticks per second, 30 frames per second), one row per animated coordinate of the selected material, keys as draggable marks, a value field for the selected key, play, stop and loop, and scrubbing that drives the viewport through the same animated-material path as the game. Key edits are commands. The strip is hidden when the selected material has no animation and animation editing is off. The runtime defects found while reading the code are fixed in NeL as part of this stage: the default tracks of `UScale` and `VScale`, and the `WRot` default that the stream leaves out (see [NeL Material Parameters](./nel_material_parameters)).

# Settings and storage

| What | Where |
|---|---|
| Window geometry, splitter sizes, the last folder per project root, recent roots, the driver, the viewport options, the theme, the Select Texture dialog's size and folder, the open state of the rollouts, highlight selection | `QSettings("Ryzom Core", "nl_material_editor")`; `--settings <ini>` keeps them in an ini file instead, which the tests use |
| Log | `nl_material_editor.log` in the per-user NeL application directory |
| Thumbnails | `cache/thumbnails/` in the per-user NeL application directory: a PNG named by the SHA-1 of the file's path, whose text chunks carry the source's size and modification time, the thumbnail size and the format version; a thumbnail that does not match is made again |
| Probe results | `cache/probe/` in the same directory |

A cache folder that cannot be created or written is an error in the status bar with the path, what failed and the remedy; thumbnails are then made in memory only, and no other location is tried. Nothing is written under the graphics folder except the files the user saves (the sidecar, and for `.max` files, designed, the one-time `.bak`).

Qt 6 is the reference. The code is written to compile with Qt 5.15 as well, C++17 like the other Qt tools, hand-built layouts and no `.ui` files. The style is Fusion with light, dark and system palettes, and the icons are painted from code.

# Tests

| Test program | What it proves |
|---|---|
| `nel_material_test` | The catalogue against the text of `nel_material.ms` and its version 14 backup (every parameter once, with its block, type, declared default and position); the derived flags, the enable rules and every preset against tables; parameters to `CMaterial` against fixtures for each shader; the JSON round trip on random parameter sets, the layout of a new material, missing and unknown keys, malformed values, the reverse mapping from a built material; the glTF material codec. |
| `nel_material_extract_test` | Parameter ids at versions 14 and 15 and the exporter's fallbacks, on the `.max` reader. |
| `nl_material_editor_widgets_test` | The layout engine's metrics against the script's rules, the spinner, the colour maths, the rollouts, the map button, the Colour Selector, the thumbnail cache and the texture browser; on the offscreen Qt platform. |
| `nl_material_editor_doc_test` | Sessions, documents and commands (merging, macros, refusals, the clean state); the `.max` backend on the in-repository sample and on representative files of a graphics checkout (static, Multi/Sub-Object, skinned, multi-LOD, water, waterfall, XRef); the assimp backend (no sidecar, edit and save and load again, unnamed and duplicate names, a sidecar with built keys only, damaged sidecars, files changed on disk, a converter glTF); the sidecar writer; the probe, its cache and a file the libraries stop on; and the undo property: seeded random sequences of edits with merged gestures and undos in between, after which undoing everything gives the loaded model field by field, redoing everything gives the edited one, and a save after undoing everything writes the bytes of a save without edits. The property runs 400 sequences of 40 steps on a test backend and 40 sequences of 30 steps on an assimp model with its sidecar. |
| `nl_material_editor_shell_test` | The window, Browse and Models, the project root rules, the settings, the navigation, the viewport with each driver that the build configures (a window that is never shown), the scene binding, the `--script` mode, and the review pictures of the generated rollouts. |

Tests that need a graphics checkout take its path from `NEL_GRAPHICS_DIR` and report themselves skipped without it. The Qt tests run on the offscreen platform and need the externals on the path.

**Exporter differential** (**designed**; run by hand, outside the repository's test programs). Moving the build of the materials into `nel_material`, and the shape exporter's per-node flow into a shared unit, must leave every exporter output byte-identical. The gate is two builds of `pipeline_max_export_shape` and `pipeline_max_export_gltf`, one from before the change and one after, run over every `.max` file of a graphics checkout: all outputs must be identical. The repository's own corpus gates (`shape_corpus.py`, `gltf_corpus.py` and the others in `pipeline_max_corpus_test`) compare the exporters with reference data and stay in place.

**Integration tests** that need the `.max` writer (edit, save, reopen, export with the shape exporter, compare the material with the document's; a null-edit save is byte-identical) are **designed, not implemented yet**.

# Open points

The defaults below are what the code does today, so that work can proceed.

| # | Point | Default in use |
|---|---|---|
| 1 | The name of the sidecar | `<model file name>.materials.gltf` beside the model |
| 2 | Where the script-level parameters go | In the sidecar under `nel_material_script`, which is the authoring truth; the built `nel_*` keys are derived on save |
| 3 | The form of a texture string written into a `.max` file | `R:\graphics\<relative path>` |
| 4 | The location of the thumbnail cache | The per-user NeL application directory, `cache/thumbnails/` |
| 5 | The Qt version | Qt 6 as the reference, Qt 5.15 kept compiling |
| 6 | The values of a new material | The initial values of the script's controls: ambient 63, diffuse 127, specular 255, glossiness 10 %, opacity 100 % |
| 7 | The script version of a saved material | A file keeps its material's script version; the version 15 parameters are editable only in version 15 materials; a new material is version 15 |
| 8 | The order of a Multi/Sub-Object's slots | The exporter's (slot order), with the stored ids shown |
| 9 | The differences between the script and the editor (the Arg2 controls of NeL Slot 4, the blend factor labels, the Mix preset, per pixel lighting without specular, `bCalcWaterLightmap`, the Not Implemented shader) | As listed on [NeL Material Parameters](./nel_material_parameters) |
| 10 | Structural `.max` edits | They need one template scene per supported file version, saved once from the modelling program, and a check in the modelling program that files with added objects load; neither can be produced without it |
| 11 | The list of model formats | The provisional list above; the editor does not yet take it from the importer |
| 12 | Whether choosing the water shader writes the Unlighted, stained glass, Alpha Test and Force ZWrite parameters, as the script's user interface unchecks those controls | Not established; the editor leaves the parameters alone and disables their controls |

Gaps of the existing exporters, recorded here because they decide what an edit in the editor can reach:

- The headless water builder reads the bump and displace parameters, the height factor and the pool id, and none of the splash, scene environment map, realtime reflection or fresnel parameters (see [NeL Material Parameters](./nel_material_parameters)).
- The mesh build of the headless shape exporter does not apply the placement matrix of a texmap to the UVs; only the texture matrix export (`bExportTextureMatrix`) carries a placement to a shape.
- The headless mesh build does not make the per-pixel-lighting vertex program that the shaders 7 and 8 ask for; it leaves the mesh's vertex program empty.

# See also

- [NeL Material Parameters](./nel_material_parameters), the parameter reference
- [NeL-Specific glTF Extras](./nel_gltf_extras), the `nel_*` keys and the sidecar format
- [The `.max` to glTF converter and the assimp route: plan](./max2gltf_plan), the converter and the assimp route this tool serves
- [The `.max` library: design and coherency contract](./pipeline_max_design), the library and its write rules
- [Zone painter: artist user stories](./zone_painter_ui_stories), the viewport navigation and the save flow this tool follows
- [Legacy patch-edit plugin: rollout inventory and UI spec](./zone_painter_legacy_rollout_spec), the way the Zone Painter reproduces legacy rollouts
- [Creating Water Surfaces](/landscape/water_create)
