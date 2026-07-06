---
title: Trivia — The Karavan Ship Is a Biped
description: The ship_tank_karavan vehicle is rigged on a full Character Studio biped; its hover-wobble is literally a walk cycle, and its hover height comes from the biped balance solver
published: true
date: 2026-07-06T00:00:00.000Z
tags:
editor: markdown
dateCreated: 2026-07-06T00:00:00.000Z
---

![ship_tank_karavan_wobble.png](/drafts/ship_tank_karavan_wobble.png)

The karavan tank ship (`ship_tank_karavan`, in `stuff/caravan/agents/actors/ship/`) has no vehicle rig, no path controller, no procedural hover setup. It is rigged on a full **Character Studio biped** — open the .max and there is a regular little biped standing inside the hull, with the ship's boxes skinned onto its bones and the "head" section riding `Bip01 Head`.

Why would anyone do that? Because it is a genuinely clever hack:

- **The wobble is a walk cycle.** The ship's characteristic tilt-and-bob while moving is literally the biped walking. The animators keyed ship motion the exact same way they keyed every character in the game — same tools, same exporter path (`ship_tank_karavan_marche.anim`, `_course.anim`, `_demitour_*` and so on are ordinary biped animations), and the runtime treats the ship as just another skeletal character.
- **The hover height is the balance solver.** Even better: on some of the ship animations (e.g. `ship_tank_karavan_mort_idle`) the biped's **vertical channel has no keys at all**. Character Studio then computes the COM height itself through its balance/dynamics solve — the ship's resting hover height on those animations is not stored anywhere in the file; it is an output of the biped runtime, computed at export time. (Discovered the hard way while validating the headless `.max → .anim` exporter: the reference exporter's COM height for that file appears nowhere in the source data — see [Pipeline Max Design](/drafts/pipeline_max_design) §10d.)

The render above is the WebGL build (emscripten, GLES3 driver) playing the walk cycle through the **headless pipeline's own exports** — the `.skel` from `pipeline_max_export_skel` and the `.anim` from `pipeline_max_export_anim`, no 3ds Max involved: the biped keytracks are decoded straight out of the `.max` scene storage and oversampled exactly like the original exporter did.

So if the karavan ship's flight has always felt slightly... organic, that is because it is. It walks.
