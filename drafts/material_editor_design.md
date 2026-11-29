---
title: "NeL Material Editor: Design"
description: Design and state of the NeL Material Editor, a Qt tool that edits the NeL materials of the models in a project's graphics folder, in the .max files themselves, in the NeL sidecar beside any other model file, or in the extras of a glTF model
published: true
date: 2026-11-29T00:00:00.000Z
tags: 
editor: markdown
dateCreated: 2026-11-29T00:00:00.000Z
---

The NeL Material Editor (`nl_material_editor`, `nel/tools/3d/material_editor`) is a standalone Qt application. An artist browses the graphics folder of a project, selects a model file, sees it in a NeL viewport, edits its NeL materials in panels laid out like the rollouts of the NeL Material script, and saves. It replaces the editing of materials in the modelling program's material editor, and it is the authoring tool for the materials of the NeL sidecar of a model and of the NeL data a glTF model carries in itself ([NeL-Specific glTF Extras](./nel_gltf_extras)).

This page records the design and says, for each part, whether it exists. **Implemented** means the code is there (the test programs are listed under Tests); **designed, not implemented yet** means the design is settled and the code is not. Where the design leaves a decision to the maintainer, the point is listed under Open points with the default the code uses.

The parameters the editor edits, their defaults, ranges and effect at export are on [NeL Material Parameters](./nel_material_parameters). How an artist uses the editor is on [NeL Material Editor](/graphics/material_editor), the user guide. How a tool on the same machine drives the editor (`--ctrl-listen`, `nel_mcp`) is on [Material Editor Control Endpoint](/development/material_editor_control).

# Purpose and place in the pipeline

| Source file in the graphics folder | What the editor writes | Read by |
|---|---|---|
| `model.max` | The same file, edited in place (implemented for the values of existing materials) | The `.max` exporters |
| `tree.obj`, or any other file assimp reads | `tree.obj.nel.gltf` beside it, the NeL sidecar of the model; the model file is not changed (implemented) | `mesh_export`, which reads the sidecar of a model by itself |
| `tree.gltf`, `tree.glb` | The extras of the file's own materials, or the sidecar `tree.nel.gltf` (`tree.glb.nel.gltf`), as the model's "NeL data" selector says (implemented) | `mesh_export` |

- The input is source files of the project's graphics folder: `.max` files and the model files that assimp reads. The editor reads nothing else: no pipeline export directory and no build output. Models are evaluated and built for NeL in memory when they are opened.
- A `.max` file is edited in place: the materials inside the scene file change (**implemented** for the values of existing materials; structural edits are **designed, not implemented yet**; see Saving).
- A model file of another format is not changed: its NeL data is saved in its NeL sidecar, `<model file name>.nel.gltf` beside it (**implemented**). A glTF model (`.gltf`, `.glb`) can hold the same data in the extras of its own materials, and the editor saves it there or in the sidecar (**implemented**); a glTF written by the `.max` converter keeps it in the file.
- It is not a plugin of Ryzom Core Studio and shares nothing with it.
- Out of scope: node properties (the `nodes` of the same sidecar and the extras of the nodes of a glTF model, for a separate tool; the editor keeps them as they are when it saves, see [NeL-Specific glTF Extras](./nel_gltf_extras)), landscape, particle systems, lightmap calculation, editing geometry or UVs.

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
| NeL viewport, navigation, picking, highlight, texture set selector, playback of default animations | Implemented |
| Lighting of the view: three sets of lights, each light switched on its own, presets, the lights of the open model, the Lighting panel | Implemented |
| Materials grid with sample slots, Multi/Sub-Object panel, Material panel with all rollouts, Select Texture and Colour Selector dialogs | Implemented |
| `nel_material` library: parameter catalogue, logic, build, JSON codec; the shape exporter builds its materials with it | Implemented |
| Loading `.max` files and assimp models in memory, with the probe in a child process | Implemented |
| Document model, undo and redo | Implemented |
| Reading and writing the NeL sidecar; reading and writing the NeL data in a glTF model file (`.gltf`, `.glb`) | Implemented |
| Saving `.max` files: the values of existing materials, and the keys of existing linear placement tracks | Implemented |
| Saving `.max` files: structural edits, values made animated or constant | Designed, not implemented yet. The controls are disabled with the reason. |
| Adding, removing and reordering sub-materials, new materials, converting a Standard material | The commands and the panel actions exist and are tested on a test backend; neither file backend enables them yet (the tooltips say so). |
| Animation timeline | Designed, not implemented yet. Play already runs the default animations of the model. |
| Shape process: `*.nel.gltf` files are not models; `mesh_export` reads the sidecar of a model by itself; a model whose sidecar is newer than its tag is exported again | Implemented |
| Control endpoint for a tool on the same machine (`--ctrl-listen`, `nel_mcp`) | Implemented, see [Material Editor Control Endpoint](/development/material_editor_control) |

# Window layout

One main window with three columns and no file dialog in the normal flow. The proportions of the maintainer's sketch are the default (the left column a quarter of the width, the right column 30 percent); the splitters are resizable and their sizes are remembered.

![material_editor_sketch.png](/drafts/material_editor_sketch.png)

| Place | Panel | Content |
|---|---|---|
| left, top | Browse | The directory tree of `<root>/graphics`, folders only. |
| left, middle | Models | The model files of the selected folder: `.max` and the formats assimp reads. A star marks a model with unsaved edits; a model that did not open carries the reason as its tooltip. Files named `*.nel.gltf` (any case) are sidecars, not models. |
| left, bottom | Materials | A grid of sample slots, a sphere with the name under it, one per material of the open model. A Multi/Sub-Object is one slot with a mark in a corner; a material that cannot be edited has a mark in another corner. |
| centre | Viewport | The model rendered by NeL. |
| centre, bottom | Multi/Sub-Object | "Number of Materials" and one row per slot, in the exporter's order: a small sample, the stored id, a button with the name and type of the sub-material, and the on/off switch where the slot has one. Shown for a selected Multi/Sub-Object. |
| right | Material | The rollouts of the NeL Material script for the selected material or sub-material, in a scroll area, each collapsible and remembered. At the top, for a glTF model, the selector "NeL data: in file / sidecar" with a note when a save will move the data or when the sidecar overrides data in the file (see Saving). Above the rollouts the reason why the material cannot be edited and what is wrong with it; a bar when the file changed on disk (Reload, Overwrite); "Convert to NeL Material" for a Standard material. Revert and Save at the bottom. |
| under the viewport | Timeline | The strip of the animation timeline. **Designed, not implemented yet**; the window has the place for it. |

The toolbar carries undo, redo, save, save all, revert, frame, background colour, the Lighting button (it drops the Lighting panel down, see Lighting of the view), play, and the texture set selector (sets 0 to 7). The menus add the recent project roots, the view history, highlight selection, the lighting (View > Lighting: the switches of every light, the presets, Reset Lighting and the Lighting panel), the choice of the 3D driver and of the theme (light, dark, system), and a reset of the layout. The status bar shows hints and the last error, which stays until it is dismissed and is also written to the log.

The formats Models lists are the extensions `max`, `3ds`, `ase`, `blend`, `dae`, `fbx`, `glb`, `gltf`, `lwo`, `obj`, `ply`, `stl` and `x`. The list is provisional (see Open points).

## Dialogs and why they are dialogs

The task-oriented layout avoids pop-ups for common tasks. Two tasks stay dialogs by the maintainer's decision: choosing a texture is not an always-on task, and this is not a painting application, so choosing a colour does not need a docked panel either. Both follow the behaviour of the old tooling.

- **Select Texture** is modelled on the texture browser of the earlier material editor. On the left a list of texture folders: the `DatabaseTextureSearchPaths` of `graphics/nel.cfg`, the folder of the current model, and a last entry that opens a folder tree to pick any folder of the graphics folder. On the right the thumbnails of the selected folder with a filter field. Select, Enter or a double click takes the texture; Cancel leaves. The size of the dialog and the folder shown last are remembered. The thumbnails are made on worker threads and kept in a cache (see Settings and storage).
- **Colour Selector** is modelled on the colour selector of the modelling program in its older versions: a hue-by-blackness field with a whiteness strip, Red, Green, Blue, Hue, Sat and Value sliders with spinners, a swatch of the new and the original colour, Reset and Close. It is modeless and there is one of them: clicking another swatch moves it. The material and the viewport follow the colour while the dialog is open, and the whole session until it is closed or moved is one undo step. The Lighting panel picks the colours of the lights with the same dialog.

The controls of the Material panel are the legacy ones: the spinner (an edit field with arrows, vertical drag, right click to the minimum, Ctrl for fine and Alt for finer steps), the colour swatch (a click opens the Colour Selector, a drag copies or swaps a colour), the map button (shows the texmap and its file; a click opens Select Texture; a dropped file is taken), check boxes, drop-down lists, radio buttons and group boxes.

# Architecture

| Library | Role |
|---|---|
| `nel_material` (static, NeL and `nel_gltf`, no Qt) | `material_params`: every parameter of the script as typed data, per material. `material_catalogue`: the one table that describes each parameter (name, block, type, default, range, label, rollout, items, script version, export fallback). `material_logic`: the derived flags, the enable rules, the presets. `material_build`: parameters to `NL3D::CMaterial` and the mesh-side information. `material_script_json`: parameters to and from the sidecar's JSON object. |
| `nl_material_editor_widgets` (Qt) | The rollout layout engine, the spinner, swatch, map button, group box, the Colour Selector, the Select Texture dialog, the thumbnail cache and provider. |
| `nl_material_editor_doc` (Qt Core and Gui, no widgets) | Sessions and documents, the material node tree, the undo commands, the two backends, the sidecar reader and writer, the NeL data of a glTF model file, the `.max` writer (`max_writer.*`), the water preview (`water_preview.*`), the probe. |
| `nl_material_editor_lib` (Qt Widgets) | The window and its panels, the viewport (`CViewportCore` without Qt, the widget, the navigation input, the sample renderer, the scene binding, the lighting in `viewport/lighting.*` and the lights of a model in `viewport/file_lights*`), the Lighting panel, the bindings of the panels to documents. `nl_material_editor` is its `main.cpp`. |
| `nl_material_editor_ctrl` (Qt) | The control endpoint (`ctrl/`): `CEditorCtrl`, the method groups, the input for the widgets. The program links it. |
| existing libraries | `pipeline_max` and `pipeline_max_export_common` read the `.max` files, and `pipeline_max` writes them (`CMaxDocument`); `pipeline_max_export_shape` extracts materials and builds shapes (`MAXSHAPE::buildSceneShapes`); `mesh_utils` imports and builds the assimp models and reads the NeL data of a model (`nel_sidecar.*`, `model_extras.*`); `nel_gltf` holds the glTF codec, the name rule of the sidecar (`nel_sidecar_name.*`) and the in-place edit of the extras of a glTF file (`gltf_json_patch.*`); `nelpipeline` holds `CProjectConfig` and `CAssetPaths`. |

## One implementation of "script parameters to material"

The build of a NeL material from its script parameters exists once, in `nel_material/material_build.cpp`. The shape exporter reads the scene objects into a `NLMTL::CMaterialParams` (extraction, `pipeline_max_export_shape/material_build.cpp`) and calls the same build; the editor's preview and the sidecar writer call it too. The split was made so that every exporter output stays byte-identical to what it was before: the exporters pass the option `CheckValues = false`, so their materials reach NL3D as they always did, its asserts included, while the editor refuses values NL3D would stop on and says which and how to correct them.

## The document model

Undo is not tied to widgets. Every change is a command on a document, and widgets only display the model and send edit requests.

- A document is one open model file. It holds a tree of material nodes with stable ids that are never reused within the document, the shapes built in memory, and a `QUndoStack`. The session holds one document per open model; the window holds a `QUndoGroup` with their stacks, the stack of the shown model active, so that Edit > Undo and Redo, the toolbar and the shortcuts act on the shown model, and the models opened before keep their stacks.
- A parameter is addressed by its catalogue key (a script parameter, or a field of the texmap of a `tTexture_N` parameter), a material by its node id. A command holds ids and values, never pointers into the objects of a backend.
- The model has no mutators other than the commands.
- Continuous edits (a spinner drag, a slider, the Colour Selector) merge into one command per interaction: commands with the same node and the same non-zero interaction id merge, keeping the first old values and the last new ones, and the merged command disappears when the values are back where they started.
- A preset, a shader type change or a texmap kind change is one command that holds every parameter it sets and never merges. Switching where a glTF model keeps its NeL data is one command too.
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

**Assimp models.** `mesh_utils` is split into import (the assimp scene stays alive), build (shapes in memory) and export (write); the editor uses the first two. The NeL data of a material is in one of two places, each bound by its own rule:

- the entry of the sidecar, bound **by name**, ASCII case-insensitive, as the shape process's loader binds it, never by position;
- for a glTF model (`.gltf`, `.glb`), the extras of the material in the file itself, bound **by its place in the file**: the import pairs the nodes of the assimp scene with the nodes of the file along the tree, and each scene material with the material of the file through the primitives of the paired nodes, because assimp makes a scene material only of a material that a primitive uses (a scene material index is not a file material index). The pairing checks the names and the counts. When the scene does not pair with a file that holds NeL data, the shape process stops and the editor opens the model without that data, read-only; without NeL data the model opens, and the editor cannot write into the file and says why.

Where a material has data in both places, the sidecar entry wins, as in the shape process (`meshUtilsMaterialSource`, see [NeL-Specific glTF Extras](./nel_gltf_extras)):

| Binding | When | Parameters come from |
|---|---|---|
| script | The NeL data of the material has a `nel_material_script` object | the object |
| imported | The NeL data has only the built `nel_*` keys (a file of the `.max` converter, or another tool) | the built material, as far as it determines the parameters (see [NeL-Specific glTF Extras](./nel_gltf_extras)); the rest has the values of a new material |
| converted | No NeL data | A new material with the colours, the opacity, the two-sided flag and the diffuse texture of the model's material; saving an edit adds its NeL data |

A material without a name, or whose name another material of the model repeats ignoring case, is listed read-only with the reason: the editor binds a material to its NeL data by its name so that the data can move between the file and the sidecar, and the name has to be fixed in the source file. A sidecar with errors opens the model read-only, because the editor does not write over a file it cannot read; so does NeL data in the model file with errors. A sidecar whose `nodes` the shape process cannot use is reported, and the view shows the model without the properties of its nodes.

A glTF written by the `.max` converter (it has `asset.extras.nel_source`) keeps its NeL data in the file: the shape process builds it through its exact route, which reads the file's own data and no sidecar, so the editor edits its materials in the file, and warns about a sidecar beside it, which nothing reads. The materials of its lightmapped nodes (`nel_lightmap`) are read-only: the lightmapper builds those shapes from the lightmap scene stored in the file (`asset.extras.nel_lmscene`), which an edit would not reach; they are edited in the `.max` file and converted again.

The materials of the built shapes are the ones the parameters build, so that the view shows what the shape process builds from the NeL data once it is saved.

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

The shape process builds the water shape of a `.max` node from the material object in the scene (its parameters by their stored ids), not from the parameters the editor holds. The editor keeps that build as the document's shape and derives the shape the view shows from it (`doc/water_preview.*`): the outline, the placement and the distance stay as built, and everything the material gives is set again from the current parameters by the rules of the water build, so edits of a water material show in the view. With the unedited parameters the derived shape is the built one byte for byte.

**The viewport.** A plain widget with a native window; the 3D driver binds its own context to it when the widget is first shown. Mouse, wheel and keys come from Qt and go to `NL3D::CNavMouseListener`, with the modifier state Qt reports, because the driver's own event forwarding does not carry modifiers and keys reliably inside Qt. The bindings are the Zone Painter's (see [Zone painter: artist user stories](./zone_painter_ui_stories)): middle drag pans, Ctrl+middle pans faster, Shift+middle pans along one axis, Alt+middle orbits, Ctrl+Alt+middle dollies, the wheel zooms toward the view target, Z frames the model, Shift+Z and Shift+Y step back and forth through the view history. The left and right buttons are never navigation: a left click selects the material under the cursor. The framing radius and the closest approach follow the size of the model instead of the landscape constants of the Zone Painter. Frames are drawn on a timer while the view is shown and its window is not minimised; losing the focus does not slow it. OpenGL is the default driver; OpenGL 3 and Direct3D are selectable (View, Driver) and the choice applies at the next start. Models are drawn at their finest level of detail, and multi-LOD shapes in both passes whatever their opacity flags say. The background colour is in View > Background Colour; the lights are under Lighting of the view below.

**Sample slots.** Each material is drawn on a sphere into an offscreen target by the viewport's driver, lazily, off the interaction path, and kept by material and revision. The Materials grid and the Multi/Sub-Object rows use these images.

**Texture sets.** The toolbar selector calls `selectTextureSet` on every instance, which previews multi bitmap textures (the seasons).

## Lighting of the view

The view is lit as a NeL scene lights models in the game (`viewport/lighting.*`). `CViewportCore` sets the lighting into the scene before every frame, and a change of a light builds nothing again. The lights come in three sets, and every light is switched on its own:

| Set | Lights | Where they are |
|---|---|---|
| View | Key (directional), Fill (point) | Attached to the camera: the azimuth from behind the camera toward its left, the elevation above the view direction; the fill at a distance in scene radii from the target the camera orbits. |
| Scene | Sun (directional), Fill and Back (point) | Static in the world around the bounding box of the model: the azimuth from +X toward +Y, the elevation above the horizontal plane, the distance in scene radii from the centre of the box. |
| File | The lights stored in the open model | Where the file places them. They are all on when a model opens; a light switched off stays off while the editor runs. |

The lights of a model come from its document (`IFileLights`, `viewport/file_lights*`): those of a `.max` scene through the lightmap light decode of the shape exporter, with the realtime rules of the game applied; those of another model as assimp reads them from the file (the punctual lights of a glTF and the lights of the other formats), their falloff turned into the two attenuation radii of NeL.

What each light becomes in the scene, as the Lighting panel reports it:

| Report | What it means |
|---|---|
| sun | A NeL scene has one directional light, light 0 of every model. The sun is the first directional light switched on: of the Scene set first, then of the File set, then of the View set. Its ambient is the global ambient plus the ambient of every light without attenuation; the ambient of the driver stays black, as in the game. |
| far point | Another directional light switched on: a point light without attenuation, 20 scene radii away along its direction (its rays differ by at most 3 degrees across the model). It counts against the limit per model like any point light. |
| point, spot | A point light model. The lighting manager gives each model at most *lights per model* of them (the light contribution limit of the scene: 3 in the game, 6 at most), those of the highest influence at the pivot of the model, and merges the light of the others into the ambient of the model. A light reaches a model only when its attenuation end holds the pivot of the model. |
| ambient | A light of ambient only: with attenuation radii an ambient point light model, without them a colour added to the ambient of the sun. |
| merged | A point light model that reached models in the last frame but lit none of them: more lights reach those models than they take. |
| out of reach | A point light model whose reach held the pivot of no model drawn in the last frame. |
| lightmap only | A light of a `.max` file that is not exported as a realtime light, or a directional one not marked as the sun: it lights nothing dynamically in the game, and nothing here. |
| not decoded | A light of the file whose parameters could not be read; its row says why. |

LightMap materials are shown with their stand-in Normal material and lit as above. The material samples keep their own light.

**The Lighting panel** drops down from the Lighting button of the toolbar. It holds the preset (Neutral Studio, the key and fill lights of the View set with a neutral ambient; Day, Dusk and Night, the sun of the Scene set with the balance of the continents of the game; Flat, no light and a white ambient, for unlit and self-illuminated materials), Reset, the global Ambient, the lights per model, and for each set a check box (all, none or some on) with one row per light: its switch, its colour (the Colour Selector; the menu of the row has the ambient and the specular colours), its report from the last frame and, for the built-in lights, the azimuth and the elevation. The line at the bottom names the sun and counts the models whose lights were merged. A preset sets the switches and the colours of the built-in lights and the global ambient; the places of the lights and the lights of the file stay as they are. Reset gives the built-in lights their places with Neutral Studio and switches the lights of the file on. View > Lighting has the same switches, the presets, Reset Lighting and the panel. The settings keep the built-in lights, the global ambient and the lights per model, never the lights of a file.

# Saving

## Common rules

- Save writes only a dirty document. The document compares the size and the modification time of every file it read (the model file, the sidecar) with the values at load or at its last save, and the backends compare the bytes as well, when the save starts and again just before they replace a file. A file that changed on disk is not overwritten: the Material panel shows the bar with Reload and Overwrite, and the window asks once for every unsaved model when it closes (Save All, Discard, Cancel).
- A save writes to a temporary file in the target directory and reads it back before it replaces the target in one step (`CFile::replaceFile`); then it compares the file in place with what was written. A mismatch is a failed save: the original stays, or is put back, and the temporary file is removed. Revert loads again from disk and clears the undo stack.
- A save is refused, and its control disabled with the reason as tooltip, for a read-only document and for a backend that cannot write. A read-only file is never replaced: a read-only `.max` file opens read-only, and a save into a read-only sidecar or glTF file is refused with the reason.

## NeL sidecar and glTF model files (implemented)

The NeL sidecar of a model is `<model file name>.nel.gltf` beside it: `tree.obj.nel.gltf` for `tree.obj`, `tree.glb.nel.gltf` for `tree.glb`; a model whose name ends in `.gltf` drops that extension first, `tree.nel.gltf` for `tree.gltf` (`NLGLTF::nelSidecarPathOf` in `nel_gltf/nel_sidecar_name.*`; the shape process has a copy of the rule). A file whose name ends in `.nel.gltf` is never a model. The format is under [The NeL sidecar of a model](./nel_gltf_extras).

**Where a model keeps its NeL data.** A glTF model saves its data where it is: in the extras of its own materials, in the sidecar, or, when both hold data, in the sidecar, which overrides the file (a note in the Material panel says so). A glTF that holds no NeL data yet saves where the last choice was, the sidecar by default (the setting `models/nelDataInFile`). The selector "NeL data: in file / sidecar" in the header of the Material panel switches it: the switch is one undo step, and the next save writes the data to the new place and takes it out of the old one (a sidecar left with nothing but an empty shell is removed, one with other content keeps it). A model of another format keeps its data in the sidecar, and so does a glTF the editor cannot write into: the selector is disabled with the reason. A glTF of the `.max` converter keeps its data in the file.

**What a save writes.** A load and a save never change the meaning of a material that nobody edited:

- an edited material is written with its `nel_material_script` object and with built `nel_*` keys made again from it, with the exporters' bare texture names; in the sidecar, so is an entry that has a `nel_material_script` object already; a colour that does not fit eight bits per channel refuses the save (the NeL data stores `rrggbb`);
- any other material that nobody edited keeps its NeL data as it was: an entry with built keys only (imported) is written back as it was, and the data of a material in the glTF file stays byte for byte unless it moves to the sidecar;
- a converted material that nobody edited gets no NeL data, so that the shape process converts it as before;
- materials without a name or with a repeated name are not written;
- a material whose parameters do not build is not written: its NeL data stays as it was, and the save says so;
- the entries of a sidecar that match no material of the model are kept as they were, and so is everything of the file the editor does not own: the other top-level members (the `nodes` with the properties of the nodes, the members of other tools), the other members of `asset` (its `extras` among them), and in each entry the members and the `extras` keys of other tools.

**Into the sidecar.** The temporary file is read by the shape process's own loader (`loadMaterialSidecars`), which must build the same material as the editor for every written entry, with the same stained glass flag, and the same material as before for every entry written back as it was; and by the editor's reader, which must return the same parameters. The sidecar must not have changed on disk while it was being saved. After the replacement the file on disk is compared with what was written, and on a mismatch the file from before is put back. No backup copy of the sidecar is made.

**Into the glTF file.** The data is written into the bytes of the file as it was loaded, never into another program's version of it. Only the `extras` of the written materials change (`NLGLTF::CGltfExtrasPatch`, `nel_gltf/gltf_json_patch.*`): their `nel_*` keys are replaced by the new ones, which come after the other keys, and those stay byte for byte; a material without `extras` gets one. Every other byte stays, the standard members of the materials (their PBR view) and the buffers included, and what is inserted follows the layout of the text (indentation, line ends, separators). A `.glb` gets its JSON chunk written again, padded with spaces to a multiple of four bytes, with the chunk length and the total length fixed; the binary chunk and every chunk after it are copied as they were. A file that starts with a UTF-8 byte order mark is refused, as the glTF importer of the shape process does not read one. The written bytes are read back by the editor and by the shape process's reader of the NeL data of a model; every material that was not written, every other member of the file and the binary chunk of a `.glb` must be as before. When the save moves data between the file and the sidecar, the model file is replaced first and then the sidecar; a step that fails puts back what the steps before it changed. For a file of the `.max` converter the built keys keep the LightMap shader, as the build of its exact route does.

## `.max` files (implemented for the values of existing materials)

Saving edits the materials inside the scene file, in three stages. A stage that is not implemented is a disabled control with a tooltip, never a silent no-op. What a save can write is known before the edit, per material and per parameter: the document takes no edit that a save would refuse, and the control says why.

1. **In place** (implemented; `doc/max_writer.*`, `CMaxMaterialWriter`, the inverse of the exporter's extraction `MATBUILD::extractNelMaterial`):
   - The parameters of an existing NeL material, as stored: script versions 14 and 15 (see [NeL Material Parameters](./nel_material_parameters)). Each parameter is located by its name through the definition of the NeL Material script that the file stores in its configuration stream (`CNelMaterial::findParam`), and a material whose stored definition does not give the blocks and ids the exporter reads for its script version is not edited.
   - A parameter stored as a constant is written in place. A parameter behind a controller that the extraction evaluates at tick 0 (an On/Off controller on a boolean, a Linear or Bezier Float controller on a number) is written as its value at tick 0: an On/Off controller changes its state at tick 0 and keeps its toggle times, so the states after them invert; a float controller changes the key that gives the value at tick 0 (tick 0 on a key or outside the keys; between two keys the value is refused), and one without keys takes the value. When that changes the animation at other times, the save says so in a note. A controller that another parameter or object also uses is not written.
   - The shader type, written together with the derived flags it sets, constants or On/Off controllers alike.
   - The names of NeL materials, Multi/Sub-Objects and texmaps.
   - Per texture slot: the enable and texgen flags, and clearing the slot. A texmap is edited in place only when no other slot, material or modifier uses it (the maps of the material's own Standard delegate aside, which show the same material): its name, the bitmap file as chosen (`R:\graphics\...`; the older 8-bit file name of the bitmap follows it when it held the same path, and then only takes ASCII), the eight files of a NeL Multi Bitmap (ASCII only), the placement values, the tiling flags, the map channel, the crop and its Apply flag, and the keys of Linear Float controllers on the offset, tiling and W angle. Otherwise the slot is pointed at a texmap that the file already holds with exactly the new values, and the edit is refused when there is none.
   - The Standard delegate inside each NeL material, which the modelling program displays, is kept in step for the values the script mirrors into it: two-sided, opacity, ambient, diffuse, specular, specular level, glossiness, the self-illumination colour, its amount and "use colour", and the diffuse map, which follows texture slot 1. A delegate value that is animated or shared is not written; the save lists it as a note, and the exporter reads the NeL blocks.
   - Refused, with the reason: a texmap in an empty slot or of another kind, cube maps, a value made animated or constant, keys added to a controller without keys, Bezier keys, a texmap that something else uses (unless the file holds one with the new values), materials of other script versions or whose stored definition does not match, a bitmap path stored as an asset reference, non-ASCII names of a Multi Bitmap. The node flags that the animation export needs are not written.
2. **Structural** (designed, not implemented yet). A new bitmap texmap in an empty slot, adding, removing and reordering sub-materials, a new NeL material, converting a Standard material. New objects are imported from a template scene shipped with the tool, saved once from the modelling program per supported file version, which holds a default NeL material with a bitmap in slot 1 and a Multi/Sub-Object parent; the class directory and the storage indices are remapped. This needs library prerequisites that do not exist yet: inserting objects into the scene container, fixing up raw storage indices, a class directory keyed by superclass and class, an orphan insert and remove API, and creating objects from a template.
3. **Animation.** Editing the keys of existing linear float controllers on the placement coordinates is implemented (stage 1). Turning a constant into an animated value and back (new controller objects, the stage 2 machinery) is designed, not implemented yet.

**Which files can be saved.** A file is writable when the `.max` library, rebuilding its scene from the parsed objects without a change, gets the stored Scene stream back byte for byte (`CMaxDocument::isWritable`); a file that does not rebuild exactly opens read-only, and the reason names the first byte that differs. The materials are edited in files of the Scene versions `0x200e` and `0x2012`; a file of another version opens with its materials read-only. In files of the `0x2012` format a bitmap may store its path as an asset reference, whose asset stream the library does not decode: such a path is neither read nor written, and the control says why. A read-only file opens read-only. The scene is written in the version it was read; there is no conversion.

**How a save runs** (`doc/backend_max.*` over `CMaxDocument` of the `.max` library):

- The save starts from a fresh parse of the image of the file as it was loaded, not from the objects the view uses, writes every change of the document into it, and checks first that every change can be written: it writes all of them or nothing.
- The library writes every stream it does not touch as it was loaded and the Scene rebuilt, to a temporary file in the folder of the target, flushed to the disk, reads it back and requires every stream to be what was written and the written Scene, parsed again, to rebuild to its own bytes; then it replaces the target in one step and compares the file in place with what was verified.
- Before it replaces the file, `<name>.max.bak` gets a copy of the file being replaced, unless a `.bak` exists already that is a complete file whose streams read: that one is kept. One backup is kept, and it is not overwritten while it is complete.
- The saved file is read again by the exporter's extraction, and every material is compared with the document. A difference fails the save, and the file is put back as it was, when the file on disk is still the one this save wrote.
- The file on disk must hold the bytes that the document loaded or last wrote, when the save starts and again just before the replace. Otherwise the save is refused, and Overwrite on the bar of the Material panel applies the edits to the file as it was loaded and writes that over the other program's version.

# Animation timeline

What exists: the model holds the animation of a texmap as five tracks per slot (U and V offset, U and V tiling, W angle); the tracks are read from `.max` files (linear float controllers as editable keys, Bezier and other controllers as read-only information) and from the sidecar; `CDocument::setTrack` is a command (the control endpoint reaches it with `material.tracks` and `material.set_track`), and a save writes the keys of linear tracks into a `.max` file and into the NeL data of other models; and Play on the toolbar runs the default animations of the model, the texture matrix tracks among them, through NL3D's channel mixer and the animated materials, as the game does.

Designed, not implemented yet: a strip under the viewport with a ruler in frames (4800 ticks per second, 30 frames per second), one row per animated coordinate of the selected material, keys as draggable marks, a value field for the selected key, play, stop and loop, and scrubbing that drives the viewport through the same animated-material path as the game. Key edits are commands. The strip is hidden when the selected material has no animation and animation editing is off. The runtime defects found while reading the code are fixed in NeL as part of this stage: the default tracks of `UScale` and `VScale`, and the `WRot` default that the stream leaves out (see [NeL Material Parameters](./nel_material_parameters)).

# Settings and storage

| What | Where |
|---|---|
| Window geometry, splitter sizes, the last folder per project root, recent roots, the driver, the viewport options, the theme, the Select Texture dialog's size and folder, the open state of the rollouts, highlight selection, the built-in lights with the global ambient and the lights per model (`lighting/...`), where a glTF without NeL data saves it (`models/nelDataInFile`) | `QSettings("Ryzom Core", "nl_material_editor")`; `--settings <ini>` keeps them in an ini file instead, which the tests use |
| Log | `nl_material_editor.log` in the per-user NeL application directory |
| Thumbnails | `cache/thumbnails/` in the per-user NeL application directory: a PNG named by the SHA-1 of the file's path, whose text chunks carry the source's size and modification time, the thumbnail size and the format version; a thumbnail that does not match is made again |
| Probe results | `cache/probe/` in the same directory |
| The record of the control endpoint, with `--ctrl-listen` only | The per-user registry of NeL control endpoints, as for the client (see [Material Editor Control Endpoint](/development/material_editor_control)) |

A cache folder that cannot be created or written is an error in the status bar with the path, what failed and the remedy; thumbnails are then made in memory only, and no other location is tried. Nothing is written under the graphics folder except the files the user saves (the sidecar, a glTF model file, a `.max` file and its `.bak`) and the temporary files of a save, which a save removes.

The editor needs no file beside its executable: the icons, the fonts and the placeholder textures are compiled in or come from the system, the settings are per user, the log and the caches are in the per-user NeL folders, and the texture folders come from `graphics/nel.cfg`.

Qt 6 is the reference. The code is written to compile with Qt 5.15 as well, which the quick start builds it with (the tools of the quick start use one Qt, see [Quick Start for Windows](/development/quickstart_windows)), C++17 like the other Qt tools, hand-built layouts and no `.ui` files. The style is Fusion with light, dark and system palettes, and the icons are painted from code.

# Tests

| Test program | What it proves |
|---|---|
| `nel_material_test` | The catalogue against the text of `nel_material.ms` and its version 14 backup (every parameter once, with its block, type, declared default and position); the derived flags, the enable rules and every preset against tables; parameters to `CMaterial` against fixtures for each shader; the JSON round trip on random parameter sets, the layout of a new material, missing and unknown keys, malformed values, the reverse mapping from a built material; the glTF material codec. |
| `nel_material_extract_test` | Parameter ids at versions 14 and 15 and the exporter's fallbacks, on the `.max` reader. |
| `nl_material_editor_widgets_test` | The layout engine's metrics against the script's rules, the spinner, the colour maths, the rollouts, the map button, the Colour Selector, the thumbnail cache and the texture browser; on the offscreen Qt platform. |
| `nl_material_editor_doc_test` | Sessions, documents and commands (merging, macros, refusals, the clean state); the `.max` backend on the in-repository sample and on representative files of a graphics checkout (static, Multi/Sub-Object, skinned, multi-LOD, water, waterfall, XRef); the assimp backend (no sidecar, edit and save and load again, unnamed and duplicate names, a sidecar with built keys only, damaged sidecars, files changed on disk, a converter glTF); the sidecar writer; the NeL data kept in a glTF model file (open, edit, save into the file and open again, `.gltf` and `.glb`, every byte outside the written extras kept, `mesh_export` on the saved file, moving the data between the file and the sidecar both ways, both places present, null saves, damaged data, the files of the `.max` converter from `NEL_GLTF_SAMPLE_DIR`); saving `.max` files (below); the probe, its cache and a file the libraries stop on; and the undo property: seeded random sequences of edits with merged gestures and undos in between, after which undoing everything gives the loaded model field by field, redoing everything gives the edited one, and a save after undoing everything writes the bytes of a save without edits. The property runs 400 sequences of 40 steps on a test backend and 40 sequences of 30 steps on an assimp model with its sidecar. |
| `nl_material_editor_shell_test` | The window, Browse and Models, the project root rules, the settings, the navigation, the viewport with each driver that the build configures (a window that is never shown), the scene binding, opening every kind of model, editing every kind of control, undo, saving, the animation, water, the Multi/Sub-Object panel, robustness, the lighting (the model and its presets, each light on the test sphere with the three drivers, the limits of the engine, the lights of a file, the panel, the menu and the settings), the `--script` mode, and the review pictures of the generated rollouts. |
| `nl_material_editor_ctrl_test` | The control endpoint: every method group against the editor in the test process, reached through the pipe only, on generated models, the repository's `street.max` and files of a graphics checkout; the trust gate, the lease, the argument checks, a call during a load; and the editor as a program driven through `nel_mcp` (launch, calls, pictures, save, quit), two editors at once, a caller that goes away during a call, malformed and oversized requests, and what the command line refuses. Its endpoints are recorded in a registry folder of the test's build tree, never in the user's. |

Tests that need a graphics checkout take its path from `NEL_GRAPHICS_DIR` and report themselves skipped without it. The Qt tests run on the offscreen platform and need the externals on the path. `ctest -R nl_material_editor` runs the four `nl_material_editor_*` programs.

**Saving `.max` files** (`doc/tests/ut_mtled_doc_max_save.test.cpp`, in `nl_material_editor_doc_test`): null saves are byte-identical; an edit of every parameter of the catalogue, shader types and presets, texture paths, the names of a NeL Multi Bitmap and the ASCII rule, renames and the names of the animation tracks, keys of animated placements, derived flags and the texture matrix export flag driven by On/Off controllers, water parameters, two saves in one session, a file changed on disk, a file written by another program during the save, a read-only file, a save that waits for a load in another thread, and the capability queries against what a save does. Every save is on a copy in a scratch folder. After a save the test loads the file again in a session of its own and compares the document with the edited one, runs the shape exporter on the saved file and compares its materials with those the document builds, compares every stream but Scene byte for byte and the Scene object by object (only objects reachable from the edited materials may change), then undoes everything and saves again to get the original bytes back. Two tests over a sample of the files of a graphics checkout are disabled by default: a property test of random edits and saves (it runs for an hour), and a table of what the writer can write there, per parameter, with the reasons where it cannot.

**Exporter differential** (**designed**; run by hand, outside the repository's test programs). Moving the build of the materials into `nel_material`, and the shape exporter's per-node flow into a shared unit, must leave every exporter output byte-identical. The gate is two builds of `pipeline_max_export_shape` and `pipeline_max_export_gltf`, one from before the change and one after, run over every `.max` file of a graphics checkout: all outputs must be identical. The repository's own corpus gates (`shape_corpus.py`, `gltf_corpus.py` and the others in `pipeline_max_corpus_test`) compare the exporters with reference data and stay in place.

# Open points

The defaults below are what the code does today, so that work can proceed.

| # | Point | Default in use |
|---|---|---|
| 1 | Where the script-level parameters go | In the NeL data of the material (its sidecar entry, or its own extras in a glTF model) under `nel_material_script`, which is the authoring truth; the built `nel_*` keys are derived on save |
| 2 | The form of a texture string written into a `.max` file | `R:\graphics\<relative path>` |
| 3 | The location of the thumbnail cache | The per-user NeL application directory, `cache/thumbnails/` |
| 4 | The Qt version | Qt 6 as the reference, Qt 5.15 kept compiling |
| 5 | The values of a new material | The initial values of the script's controls: ambient 63, diffuse 127, specular 255, glossiness 10 %, opacity 100 % |
| 6 | The script version of a saved material | A file keeps its material's script version; the version 15 parameters are editable only in version 15 materials; a new material is version 15 |
| 7 | The order of a Multi/Sub-Object's slots | The exporter's (slot order), with the stored ids shown |
| 8 | The differences between the script and the editor (the Arg2 controls of NeL Slot 4, the blend factor labels, the Mix preset, per pixel lighting without specular, `bCalcWaterLightmap`, the Not Implemented shader) | As listed on [NeL Material Parameters](./nel_material_parameters) |
| 9 | Structural `.max` edits | They need one template scene per supported file version, saved once from the modelling program, and a check in the modelling program that files with added objects load; neither can be produced without it |
| 10 | The list of model formats | The provisional list above; the editor does not yet take it from the importer. The shape process exports `.blend`, `.obj`, `.dae`, `.gltf` and `.glb` through `mesh_export` |
| 11 | Whether choosing the water shader writes the Unlighted, stained glass, Alpha Test and Force ZWrite parameters, as the script's user interface unchecks those controls | Not established; the editor leaves the parameters alone and disables their controls |

Gaps of the existing exporters, recorded here because they decide what an edit in the editor can reach:

- The headless water builder reads the bump and displace parameters, the height factor and the pool id, and none of the splash, scene environment map, realtime reflection or fresnel parameters (see [NeL Material Parameters](./nel_material_parameters)).
- The mesh build of the headless shape exporter does not apply the placement matrix of a texmap to the UVs; only the texture matrix export (`bExportTextureMatrix`) carries a placement to a shape.
- The headless mesh build does not make the per-pixel-lighting vertex program that the shaders 7 and 8 ask for; it leaves the mesh's vertex program empty.

# See also

- [NeL Material Editor](/graphics/material_editor), the artists' user guide
- [NeL Material Parameters](./nel_material_parameters), the parameter reference
- [NeL-Specific glTF Extras](./nel_gltf_extras), the `nel_*` keys, the NeL sidecar of a model and the NeL data in a glTF model
- [Material Editor Control Endpoint](/development/material_editor_control), driving the editor from `nel_mcp` or a test
- [The `.max` to glTF converter and the assimp route: plan](./max2gltf_plan), the converter and the assimp route this tool serves
- [The `.max` library: design and coherency contract](./pipeline_max_design), the library and its write rules
- [Zone painter: artist user stories](./zone_painter_ui_stories), the viewport navigation and the save flow this tool follows
- [Legacy patch-edit plugin: rollout inventory and UI spec](./zone_painter_legacy_rollout_spec), the way the Zone Painter reproduces legacy rollouts
- [Creating Water Surfaces](/landscape/water_create)
