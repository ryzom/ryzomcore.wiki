---
title: NeL SVN Revision Logs
description: 
published: true
date: 2023-03-16T23:00:45.437Z
tags: 
editor: markdown
dateCreated: 2022-03-10T02:20:59.524Z
---

# From FishEye archive

https://web.archive.org/web/20091031012312/http://www.opennel.org:80/fisheye/changelog/NeL

1682 by kervala on 31 July 2009, 06:52:33 -0500 (2 months 30 days ago) Fixed: #641 Assert when a vertex is not found in CShadowPolyReceiver::_VertexMap
trunk/nel/src/3d/shadow_poly_receiver.cpp 1682 history download (+4 -2) diffs
1681 by kervala on 31 July 2009, 06:41:57 -0500 (2 months 30 days ago) Fixed: #482 Some shape rotations are bad with NL_NO_ASM
trunk/nel/include/nel/misc/fast_floor.h 1681 history download (+2 -38) diffs
trunk/nel/src/3d/landscape_collision_grid.cpp 1681 history download (+5 -56) diffs
1679 by kervala on 28 July 2009, 07:55:27 -0500 (3 months 2 days ago) Changed: #482 Some shape rotations are bad with NL_NO_ASM
trunk/nel/include/nel/misc/fast_floor.h 1679 history download (+109 -13) diffs
trunk/nel/src/misc/fast_floor.cpp 1679 history download (+4 -3) diffs
1676 by kervala on 27 July 2009, 08:59:15 -0500 (3 months 3 days ago) Changed: #29 use of %p to display pointers instead of %x
trunk/nel/src/3d/debug_vb.cpp 1676 history download (+1 -1) diffs
1651 by sfb on 21 June 2009, 14:15:46 -0500 (4 months 9 days ago) Fixed: CEGUI renderer exports symbols now, oops!
trunk/nel/src/cegui/CMakeLists.txt 1651 history download (+1 -1) diffs
trunk/nel/src/cegui/nelceguirenderer.def 1651 history download (+1) new
1650 by sfb on 19 June 2009, 11:37:39 -0500 (4 months 11 days ago) Fixed: 3DSMAX ligoscape plugin works again, fixed the class name for NeL Patch Convert.
trunk/nel/tools/3d/ligo/plugin_max/scripts/nel_ligoscape.ms 1650 history download (+1 -1) diffs
1647 by sfb on 17 June 2009, 05:46:25 -0500 (4 months 13 days ago) Added: MAX Plugin for painting tree vertices which is needed for wind-tree to function.
trunk/nel/tools/3d/plugin_max/CMakeLists.txt 1647 history download (+1 -0) diffs
trunk/nel/tools/3d/plugin_max/nel_vertex_tree_paint 1647 history download (+0) new
trunk/nel/tools/3d/plugin_max/nel_vertex_tree_paint/Buttons.bmp 1647 history download (+0) new
trunk/nel/tools/3d/plugin_max/nel_vertex_tree_paint/CMakeLists.txt 1647 history download (+42) new
trunk/nel/tools/3d/plugin_max/nel_vertex_tree_paint/Paint.cpp 1647 history download (+446) new… 11 more files in changeset.
1645 by sfb on 16 June 2009, 09:48:12 -0500 (4 months 14 days ago) Fixed: Qt launcher build fails on Windows due to missing header.
trunk/nelns/login_system/nel_launcher_qt/nel_launcher_dlg.cpp 1645 history download (+2 -0) diffs
1644 by sfb on 16 June 2009, 07:03:45 -0500 (4 months 14 days ago) Changed: Fixed some cross-platform issues with the georges2csv tool and added it to the CMake build.
trunk/nel/tools/CMakeLists.txt 1644 history download (+4 -0) diffs
trunk/nel/tools/georges/CMakeLists.txt 1644 history download (+1) new
trunk/nel/tools/georges/georges2csv/CMakeLists.txt 1644 history download (+17) new
trunk/nel/tools/georges/georges2csv/georges2csv.cpp 1644 history download (+12 -12) diffs
1643 by vl on 15 June 2009, 10:37:07 -0500 (4 months 15 days ago) Changed: move the tool in nel
trunk/nel/tools/georges/georges2csv 1643 history download (+0) new
trunk/nel/tools/georges/georges2csv/georges2csv.cpp 1643 history download (+1303) new
trunk/nel/tools/georges/georges2csv/georges2csv.vcproj 1643 history download (+186) new
trunk/nel/tools/georges/georges2csv/test.script 1643 history download (+39) new
trunk/tool/george2csv 1643 history deleted… 3 more files in changeset.
1642 by vl on 15 June 2009, 10:33:05 -0500 (4 months 15 days ago) no_comment
trunk/nel/tools/georges 1642 history download (+0) new
1621 by sfb on 04 June 2009, 10:14:22 -0500 (4 months 26 days ago) Changed: #602 Eliminated the INeLRenderer interface and enforce use of CEGUI::Renderer and added some missing 0.6.2 methods.
trunk/nel/include/nel/cegui/inellibrary.h 1621 history download (+3 -2) diffs
trunk/nel/include/nel/cegui/inelrenderer.h 1621 history deleted
trunk/nel/include/nel/cegui/nelrenderer.h 1621 history download (+44 -8) diffs
trunk/nel/samples/3d/cegui/main.cpp 1621 history download (+5 -4) diffs
trunk/nel/src/cegui/nelrenderer.cpp 1621 history download (+70 -6) diffs
1563 by sfb on 28 May 2009, 07:35:37 -0500 (5 months 2 days ago) Fixed: #538 Fixing native EOL type for source/text files.
trunk/nel/CMakeLists.txt 1563 history download (+240 -240) diffs
trunk/nel/CMakePackaging.txt 1563 history download (+95 -95) diffs
trunk/nel/doc/html/index.html 1563 history download (+39 -39) diffs
trunk/nel/src/CMakeLists.txt 1563 history download (+33 -33) diffs
1562 by sfb on 28 May 2009, 07:23:08 -0500 (5 months 2 days ago) Changed: #538 Fixing native EOL type for source/text files.
trunk/nel/include/CMakeLists.txt 1562 history download (+0 -0) diffs
trunk/nel/include/nel/3d/CMakeLists.txt 1562 history download (+0 -0) diffs
trunk/nel/include/nel/3d/anim_ctrl.h 1562 history download (+78 -78) diffs
trunk/nel/include/nel/3d/anim_detail_trav.h 1562 history download (+109 -109) diffs
trunk/nel/include/nel/3d/animatable.h 1562 history download (+249 -249) diffs… 549 more files in changeset.
1561 by sfb on 28 May 2009, 07:18:13 -0500 (5 months 2 days ago) Changed: #538 Fixing native EOL type for source/text files.
trunk/nel/src/3d/CMakeLists.txt 1561 history download (+698 -698) diffs
trunk/nel/src/3d/anim_ctrl.cpp 1561 history download (+34 -34) diffs
trunk/nel/src/3d/anim_detail_trav.cpp 1561 history download (+122 -122) diffs
trunk/nel/src/3d/animatable.cpp 1561 history download (+43 -43) diffs
trunk/nel/src/3d/animated_lightmap.cpp 1561 history download (+160 -160) diffs… 337 more files in changeset.
1560 by sfb on 28 May 2009, 07:15:16 -0500 (5 months 2 days ago) Changed: #538 Fixing native EOL type for source/text files.
trunk/nel/src/misc/CMakeLists.txt 1560 history download (+0 -0) diffs
trunk/nel/src/misc/aabbox.cpp 1560 history download (+351 -351) diffs
trunk/nel/src/misc/algo.cpp 1560 history download (+315 -315) diffs
trunk/nel/src/misc/app_context.cpp 1560 history download (+452 -452) diffs
trunk/nel/src/misc/async_file_manager.cpp 1560 history download (+317 -317) diffs… 118 more files in changeset.
1559 by sfb on 28 May 2009, 07:14:04 -0500 (5 months 2 days ago) Changed: #538 Fixing native EOL type for source/text files.
trunk/nel/src/sound/CMakeLists.txt 1559 history download (+31 -31) diffs
trunk/nel/src/sound/async_file_manager_sound.cpp 1559 history download (+217 -217) diffs
trunk/nel/src/sound/async_file_manager_sound.h 1559 history download (+83 -83) diffs
trunk/nel/src/sound/background_sound.cpp 1559 history download (+173 -173) diffs
trunk/nel/src/sound/background_sound.h 1559 history download (+111 -111) diffs… 71 more files in changeset.
1558 by sfb on 28 May 2009, 07:13:08 -0500 (5 months 2 days ago) Changed: #538 Fixing native EOL type for source/text files.
trunk/nel/src/logic/CMakeLists.txt 1558 history download (+25 -25) diffs
trunk/nel/src/logic/logic_condition.cpp 1558 history download (+635 -635) diffs
trunk/nel/src/logic/logic_event.cpp 1558 history download (+258 -258) diffs
trunk/nel/src/logic/logic_state.cpp 1558 history download (+438 -438) diffs
trunk/nel/src/logic/logic_state_machine.cpp 1558 history download (+646 -646) diffs
trunk/nel/src/logic/logic_variable.cpp 1558 history download (+402 -402) diffs
1557 by sfb on 28 May 2009, 07:12:57 -0500 (5 months 2 days ago) Changed: #538 Fixing native EOL type for source/text files.
trunk/nel/src/ligo/CMakeLists.txt 1557 history download (+0 -0) diffs
trunk/nel/src/ligo/ligo_config.cpp 1557 history download (+827 -827) diffs
trunk/nel/src/ligo/ligo_error.cpp 1557 history download (+123 -123) diffs
trunk/nel/src/ligo/ligo_error.h 1557 history download (+161 -161) diffs
trunk/nel/src/ligo/ligo_material.cpp 1557 history download (+103 -103) diffs… 15 more files in changeset.
1556 by sfb on 28 May 2009, 07:12:41 -0500 (5 months 2 days ago) Changed: #538 Fixing native EOL type for source/text files.
trunk/nel/src/georges/CMakeLists.txt 1556 history download (+0 -0) diffs
trunk/nel/src/georges/form.cpp 1556 history download (+409 -409) diffs
trunk/nel/src/georges/form.h 1556 history download (+135 -135) diffs
trunk/nel/src/georges/form_dfn.cpp 1556 history download (+888 -888) diffs
trunk/nel/src/georges/form_dfn.h 1556 history download (+258 -258) diffs… 12 more files in changeset.
1555 by sfb on 28 May 2009, 07:12:16 -0500 (5 months 2 days ago) Changed: #538 Fixing native EOL type for source/text files.
trunk/nel/src/net/CMakeLists.txt 1555 history download (+0 -0) diffs
trunk/nel/src/net/admin.cpp 1555 history download (+919 -919) diffs
trunk/nel/src/net/buf_client.cpp 1555 history download (+478 -478) diffs
trunk/nel/src/net/buf_net_base.cpp 1555 history download (+162 -162) diffs
trunk/nel/src/net/buf_server.cpp 1555 history download (+1211 -1211) diffs… 36 more files in changeset.
1554 by sfb on 28 May 2009, 07:11:42 -0500 (5 months 2 days ago) Changed: #538 Fixing native EOL type for source/text files.
trunk/nel/src/pacs/CMakeLists.txt 1554 history download (+19 -19) diffs
trunk/nel/src/pacs/build_indoor.cpp 1554 history download (+712 -712) diffs
trunk/nel/src/pacs/build_indoor.h 1554 history download (+51 -51) diffs
trunk/nel/src/pacs/chain.cpp 1554 history download (+355 -355) diffs
trunk/nel/src/pacs/chain.h 1554 history download (+347 -347) diffs… 49 more files in changeset.
1553 by sfb on 28 May 2009, 07:11:00 -0500 (5 months 2 days ago) Changed: #538 Fixing native EOL type for source/text files.
trunk/nel/src/cegui/CMakeLists.txt 1553 history download (+0 -0) diffs
trunk/nel/src/cegui/nelrenderer.cpp 1553 history download (+291 -291) diffs
trunk/nel/src/cegui/nelresourceprovider.cpp 1553 history download (+94 -94) diffs
trunk/nel/src/cegui/neltexture.cpp 1553 history download (+216 -216) diffs
1552 by sfb on 28 May 2009, 07:10:21 -0500 (5 months 2 days ago) Changed: #538 Fixing native EOL type for source/text files.
trunk/nel/tools/CMakeLists.txt 1552 history download (+18 -18) diffs
trunk/nel/tools/memory/memlog/StdAfx.cpp 1552 history download (+8 -8) diffs
trunk/nel/tools/memory/memlog/StdAfx.h 1552 history download (+19 -19) diffs
trunk/nel/tools/memory/memlog/memlog.cpp 1552 history download (+92 -92) diffs
trunk/nel/tools/misc/CMakeLists.txt 1552 history download (+0 -0) diffs… 73 more files in changeset.
1551 by sfb on 28 May 2009, 07:09:22 -0500 (5 months 2 days ago) Changed: #538 Fixing native EOL type for source/text files.
trunk/nel/tools/pacs/CMakeLists.txt 1551 history download (+0 -0) diffs
trunk/nel/tools/pacs/build_ig_boxes/CMakeLists.txt 1551 history download (+0 -0) diffs
trunk/nel/tools/pacs/build_ig_boxes/build_ig_boxes.cfg 1551 history download (+6 -6) diffs
trunk/nel/tools/pacs/build_ig_boxes/main.cpp 1551 history download (+245 -245) diffs
trunk/nel/tools/pacs/build_indoor_rbank/CMakeLists.txt 1551 history download (+0 -0) diffs… 17 more files in changeset.
1550 by sfb on 28 May 2009, 07:08:46 -0500 (5 months 2 days ago) Changed: #538 Fixing native EOL type for source/text files.
trunk/nel/tools/sound/source_sounds_builder/SoundPage.cpp 1550 history download (+911 -911) diffs
trunk/nel/tools/sound/source_sounds_builder/SoundPage.h 1550 history download (+111 -111) diffs
trunk/nel/tools/sound/source_sounds_builder/StdAfx.cpp 1550 history download (+8 -8) diffs
trunk/nel/tools/sound/source_sounds_builder/StdAfx.h 1550 history download (+30 -30) diffs
trunk/nel/tools/sound/source_sounds_builder/file_dialog.cpp 1550 history download (+15 -15) diffs… 6 more files in changeset.
1549 by sfb on 28 May 2009, 07:06:57 -0500 (5 months 2 days ago) Changed: #538 Fixing native EOL type for source/text files.
trunk/nel/tools/nel_unit_test/CMakeLists.txt 1549 history download (+0 -0) diffs
trunk/nel/tools/nel_unit_test/nel_unit_test.cpp 1549 history download (+131 -131) diffs
trunk/nel/tools/nel_unit_test/ut_ligo.h 1549 history download (+20 -20) diffs
trunk/nel/tools/nel_unit_test/ut_ligo_primitive.h 1549 history download (+155 -155) diffs
trunk/nel/tools/nel_unit_test/ut_misc.h 1549 history download (+42 -42) diffs… 26 more files in changeset.
1548 by sfb on 28 May 2009, 07:01:33 -0500 (5 months 2 days ago) Changed: #538 Fixing native EOL type for source/text files.
trunk/nel/tools/logic/CMakeLists.txt 1548 history download (+4 -4) diffs
trunk/nel/tools/logic/logic_editor_dll/CMakeLists.txt 1548 history download (+31 -31) diffs
trunk/nel/tools/logic/logic_editor_dll/ChildFrm.cpp 1548 history download (+82 -82) diffs
trunk/nel/tools/logic/logic_editor_dll/ChildFrm.h 1548 history download (+57 -57) diffs
trunk/nel/tools/logic/logic_editor_dll/Condition.cpp 1548 history download (+413 -413) diffs… 47 more files in changeset.
1547 by sfb on 28 May 2009, 07:00:40 -0500 (5 months 2 days ago) Changed: #538 Fixing native EOL type for source/text files.
trunk/nel/tools/3d/CMakeLists.txt 1547 history download (+49 -49) diffs
trunk/nel/tools/3d/cluster_viewer/CMakeLists.txt 1547 history download (+0 -0) diffs
trunk/nel/tools/3d/cluster_viewer/view_cs.cpp 1547 history download (+431 -431) diffs
trunk/nel/tools/3d/cluster_viewer/view_cs.txt 1547 history download (+23 -23) diffs
trunk/nel/tools/3d/crash_log_analyser/main.cpp 1547 history download (+545 -545) diffs… 41 more files in changeset.
1546 by sfb on 28 May 2009, 06:59:43 -0500 (5 months 2 days ago) Changed: #538 Changed EOL style to native for source/text files.
trunk/nel/tools/3d/tile_edit_qt/CMakeLists.txt 1546 history download (+0 -0) diffs
trunk/nel/tools/3d/tile_edit_qt/browser_model.cpp 1546 history download (+716 -716) diffs
trunk/nel/tools/3d/tile_edit_qt/browser_model.h 1546 history download (+99 -99) diffs
trunk/nel/tools/3d/tile_edit_qt/items_edit_dlg.cpp 1546 history download (+62 -62) diffs
trunk/nel/tools/3d/tile_edit_qt/items_edit_dlg.h 1546 history download (+28 -28) diffs… 79 more files in changeset.

# From Ryzom archive

https://web.archive.org/web/20080922201323/http://dev.ryzom.com:80/repositories/revisions/nel

|#|||Date|Author|Comment|
|--- |--- |--- |--- |--- |--- |
|335|||09/22/2008 08:24 PM|kervala|Fixed: #124 bytesToHumanReadable returns "1234(null)"|
|334|||09/22/2008 07:39 PM|vl|Added: new unit test project|
|333|||09/22/2008 03:13 PM|Spex|Fixed: a couple more compiler warnings (e.g. missing newline at end of file)|
|332|||09/22/2008 01:27 PM|ulukyn|Fixed: #106 added .fx into cpp file with change of setFX in driver_direct3d_shader.cpp<br>Removed: all .fx files, resource.h, direct3d.rc and references in driver_direct3d.vcproj|
|331|||09/21/2008 12:22 AM|kervala|Changed: #29 Carriage return|
|330|||09/21/2008 12:21 AM|kervala|Changed: #118 changed return type for fromString|
|318|||09/19/2008 02:33 AM|kaetemi|Changed: #13: Cleaned up some stuff.|
|317|||09/19/2008 01:52 AM|kaetemi|Changed: #13: Implemented new effect interface in XAudio2 driver.|
|316|||09/18/2008 11:40 PM|kaetemi|Changed: #13: Implementing new effect interface in XAudio2 driver.|
|312|||09/18/2008 09:55 PM|kervala|Changed: #29 TInstanceCounterData constructor takes a const char* instead of a char* (GCC warning)|
|311|||09/18/2008 04:56 PM|kaetemi|Changed: #101: Some more stuff for the EFX reverb.|
|309|||09/18/2008 10:21 AM|vl|Added: -fno-strict-aliasing to avoid strange problem when compiling with optimization|
|303|||09/17/2008 01:07 PM|kervala|Fixed: #110 Non-Filled PolygonModes fix with bloom activated|
|302|||09/16/2008 09:21 PM|kaetemi|Added: #101: Conversions for EFX Reverb parameters.|
|301|||09/16/2008 04:04 PM|kaetemi|Changed: #101: Some more stuff for the EFX reverb effect.|
|300|||09/16/2008 10:36 AM|kervala|Changed: Debug configuration uses inline by default<br>Added: external dependencies in AdditionalDependencies when needed|
|298|||09/16/2008 03:42 AM|kaetemi|Added: #101: Some more stuff for the EFX environment reverb stuff.|
|297|||09/16/2008 02:34 AM|kaetemi|Added: #101: Some functions for the reverb effect stuff.|
|296|||09/16/2008 01:41 AM|kaetemi|Added: #101: Some new sound driver interfaces for attaching effects (reverb, etc) to specific sound sources only.|
|295|||09/15/2008 08:25 PM|kervala|Changed: same settings for all Snowballs projects|
|294|||09/15/2008 08:22 PM|kervala|Added: FSHost to Snowballs config files|
|293|||09/15/2008 08:20 PM|kervala|Removed: obsolete projects and solutions for Snowballs servers|
|292|||09/15/2008 07:25 PM|kervala|Fixed: Compilation when SBCLIENT_USE_LOG was undefined|
|291|||09/15/2008 07:22 PM|kervala|Added: #107 Bloom effect for Snowballs|
|290|||09/15/2008 06:50 PM|kaetemi|Changed: #101: Moved stuff related to OpenAL extensions into a seperate file, and cleaned up some more stuff.|
