---
title: Visual C++ 2008 build environment on Linux using Wine
description: Running the VS2008 x86 command-line toolchain (cl/link) in a 32-bit Wine prefix — for plugin_max builds and pipeline_max reference-arithmetic probes
published: true
date: 2026-07-07T00:00:00.000Z
tags:
editor: markdown
dateCreated: 2026-07-07T00:00:00.000Z
---

> Companion page to [3ds Max 9 on Linux using Wine](/graphics/max9_linux_wine), which covers the usual prefix conventions. This page covers the **command-line toolchain only** (`cl.exe`, `link.exe`, `lib.exe`, `nmake.exe`) — not the Visual Studio IDE, which is not worth fighting under Wine.
{.is-info}

> **Why this exists:** the `~/pipeline_export` reference outputs were produced by 3ds Max 2010, a VS2008 x86 build (see the provenance note in the pipeline_max design document, §10i). Reproducing the reference exporter's float arithmetic bit-for-bit therefore means VS2008 x86 codegen. This environment is for building small **kernel probe harnesses** (decompose/normal/vertex-path kernels compiled with the same compiler, run under Wine, outputs compared against the headless x64 exporters) and, if ever needed, the `plugin_max` binaries themselves.
{.is-info}

### Install Wine itself

Ubuntu's own repos are enough — no WineHQ PPA required. `wine` pulls in both `wine64` and `wine32:i386` (i.e. 32-bit support) automatically:

```sh
sudo dpkg --add-architecture i386   # skip if `dpkg --print-foreign-architectures` already lists i386
sudo apt update
sudo apt install -y wine winetricks xvfb
```

`xvfb` is needed on any box with no `$DISPLAY` (plain ssh, CI, tty-only session) — some Wine/winetricks component installers try to open a window even when silenced, and hang without a virtual display to open it on.

> **The default `~/.wine` prefix defaults to 64-bit on a 64-bit host**, and there is no in-place conversion afterward (only delete-and-redo). If `~/.wine` doesn't exist yet, make sure the *first* `wine`/`wineboot` invocation ever run on the box sets `WINEARCH=win32` explicitly, even if you only ever intend to use the dedicated `vs2008` prefix below — e.g.:
> ```sh
> WINEARCH=win32 WINEDLLOVERRIDES="mscoree,mshtml=" xvfb-run -a wineboot -i
> ```
> Verify with `grep '#arch' ~/.wine/system.reg` — should read `#arch=win32`.
{.is-warning}

### Create the Wine prefix

Same conventions as the [Max 9 page](/graphics/max9_linux_wine): a dedicated **32-bit** prefix under `~/.local/share/wineprefixes/`. Unlike `~/.wine`, Wine will not create missing parent directories for a custom `WINEPREFIX` — create the directory yourself first, or the first command below fails with `chdir to ... No such file or directory`.

**Headless / scripted setup** — winetricks' unattended mode makes the whole prefix reproducible from a script. Every command sets its own env vars inline (`VAR=val command`) rather than `export`, so nothing persists to the shell — repeat the `WINEARCH`/`WINEPREFIX` pair on every command that touches this prefix:

```sh
mkdir -p ~/.local/share/wineprefixes/vs2008/
WINEARCH=win32 WINEPREFIX=~/.local/share/wineprefixes/vs2008/ WINEDLLOVERRIDES="mscoree,mshtml=" xvfb-run -a wineboot -i
WINEARCH=win32 WINEPREFIX=~/.local/share/wineprefixes/vs2008/ xvfb-run -a winetricks -q vcrun2008 msxml6
```

Verify with `grep '#arch' ~/.local/share/wineprefixes/vs2008/system.reg` (expect `#arch=win32`), and confirm `vcrun2008`/`msxml6` landed: `ls ~/.local/share/wineprefixes/vs2008/drive_c/windows/system32/{msvcr90,msxml6}.dll`.

A wall of `err:ole:StdMarshalImpl_MarshalInterface`/`err:mscoree:LoadLibraryShim ... registry key for installroot` noise during `wineboot -i` and the `vcrun2008` install is expected and harmless — RPC/OLE services and .NET detection aren't available in a minimal headless prefix, and neither is needed here.

**Interactive alternative** (needs a display): drop the `xvfb-run -a`/`-q`/`WINEDLLOVERRIDES` and run `winecfg`/`winetricks` directly; in Winetricks, *Install a Windows DLL or component* → check `vcrun2008` (the CRT the produced binaries and the toolchain itself expect) and `msxml6` (some SDK tools want it; harmless to have). The .NET components are only needed if you attempt the full installer (below) — the toolchain itself does not use .NET.

`vcrun2008`/`msxml6` are reliable unattended either way; the `dotnet35` verb (Route B only) is slow and flaky under `-q`, one more reason to prefer Route A.

### Getting the toolchain into the prefix

**Route A — copy an existing install (recommended, and the route this page assumes).** The compiler does not need registry state; a working install tree is enough. From the existing local VS2008 install, copy into the prefix's `drive_c`:

- `Program Files/Microsoft Visual Studio 9.0/VC/` — `bin/`, `include/`, `lib/` (x86 only; `bin/amd64` etc. are irrelevant here)
- `Program Files/Microsoft Visual Studio 9.0/Common7/IDE/` — `cl.exe` loads `mspdb80.dll` (and friends `msobj80.dll`, `mspdbcore.dll`) from here; either keep the directory and add it to `PATH`, or copy those DLLs next to `cl.exe`
- `Program Files/Microsoft SDKs/Windows/v6.0A/` — `Include/` and `Lib/` (the Windows SDK headers/libs VS2008 shipped with)

If the local install already lives in a Wine prefix (e.g. it was used to build `plugin_max`), point the environment below at that prefix instead — nothing more to do.

**Route B — run the installer under Wine.** Known-troublesome: the VS2008 setup chain wants Windows Installer sequencing and .NET 3.5 (`winetricks dotnet35` in a win32 prefix, slow and fragile), and partial-failure states are common. If the installer must be used, deselect everything except *Visual C++* and expect to iterate. Route A is strictly less pain when any Windows machine or existing install is available.

### Environment wrapper

Wine maps the Unix environment into the Windows process environment, so `vcvars32.bat` is unnecessary — export the three variables from the shell. Keep a wrapper script, e.g. `~/bin/winecl`:

```sh
#!/bin/sh
export WINEPREFIX=~/.local/share/wineprefixes/vs2008/
VS='C:\Program Files\Microsoft Visual Studio 9.0'
SDK='C:\Program Files\Microsoft SDKs\Windows\v6.0A'
export INCLUDE="$VS\\VC\\include;$SDK\\Include"
export LIB="$VS\\VC\\lib;$SDK\\Lib"
export WINEPATH="$VS\\VC\\bin;$VS\\Common7\\IDE"
export WINEDEBUG=-all
exec wine "$VS\\VC\\bin\\cl.exe" "$@"
```

(`WINEPATH` appends to the Windows `PATH`; it is how `cl.exe` finds `mspdb80.dll` in `Common7/IDE` without copying DLLs around.)

Smoke test:

```sh
printf '#include <stdio.h>\nint main(){printf("%%a\\n", 1.0f/3.0f);return 0;}\n' > /tmp/t.c
winecl /nologo /O2 /Z7 /Fet.exe t.c /link /DEBUG:NONE /INCREMENTAL:NO   # run from the source directory
wine t.exe
```

Expect `0x1.555556p-2` (the hex bit pattern of `1.0f/3.0f`).

### Traps

- **`/Z7`, never `/Zi`.** `/Zi` spawns `mspdbsrv.exe` (the PDB server process), which is unreliable under Wine and hangs builds. `/Z7` embeds the debug info in the object files and never starts it. For probe harnesses just omit debug info entirely.
- **`LINK : fatal error LNK1101: incorrect MSPDB80.DLL version`.** Not actually a DLL version mismatch (verified: `cl.exe /c` alone always succeeds; the DLLs can be internally consistent and still hit this) — it's `link.exe`'s use of `mspdb80.dll` for its own PDB-based incremental-link/debug bookkeeping breaking under Wine. Triggered by `/DEBUG` on the link line, which `/Z7` (or `/Zi`) adds implicitly even though `/Z7` needs no separate `.pdb`. Fix: pass `/link /DEBUG:NONE /INCREMENTAL:NO` — `/INCREMENTAL:NO` alone is not sufficient, `/DEBUG:NONE` is the switch that actually matters. Confirmed harmless to the object code: the resulting `.exe` still runs and produces correct output, `/Z7`'s debug info stays embedded in the `.obj` regardless of what the linker does with `/DEBUG`.
- **`/Fe:name.exe` (colon-attached output name) silently miscompiles the filename** — under this Wine setup it writes to a file literally named `:name.exe` (leading colon), not `name.exe`. Use the older no-colon form `/Fename.exe` instead; only the output-filename switch is affected.
- **Case sensitivity.** Windows-authored sources `#include <WinDef.h>` with arbitrary casing; the SDK tree copied onto a case-sensitive filesystem will miss them. Keeping the trees inside the prefix's `drive_c` and letting Wine do the path lookup handles most of it; stubborn cases want `ciopfs`/`casefold` or a lowercase-normalized copy of the include dirs.
- **Response files and long command lines** work fine (`cl @args.rsp`); prefer them over heroic shell quoting of `\`-ridden paths.
- **Parallelism**: `cl /MP` works, but each `cl` is a Wine process — for the small probe harnesses this page targets, plain serial compiles are simpler and fast enough.

### Flags for reference-arithmetic probes

To match the Max 2010-era plugin codegen, compile probes the way the plugin was built:

- `/O2 /fp:precise` (VS2008 defaults for release; **no** `/arch:SSE*` — the x87 blended default is the point of the exercise)
- The CRT initializes the x87 control word to 53-bit precision (`_PC_53`); a probe that wants Max-identical behavior should leave it alone (do **not** call `_controlfp`), since the reference ran with the CRT default.
- Link `/SUBSYSTEM:CONSOLE`; dump results as text (hex float bits, `printf("%08x")` on the bit pattern) so outputs diff cleanly against the Linux x64 exporters' dumps.

### Using Max 2010 SDK code in probes

`decomp_affine` and the other `decomp.h`/`geom` utilities are **exports of Max's own `geom.dll`** (import library `geom.lib` in the Max 2010 SDK) — they are Autodesk-compiled code, not headers, which is exactly why no recompilation on the Linux side can reproduce their bits. A probe exe that links `geom.lib` and sits next to Max 2010's `geom.dll` (plus its direct dependencies; check with `winedump -j import geom.dll`) runs the *actual* reference decompose. That is the scoped experiment for the DefaultRotQuat/Scale byte-identity question (design doc §10i). Deeper Max internals (`Mesh::buildRenderNormals` in `mesh.dll`) pull progressively more of the Max runtime as dependencies — feasibility drops fast; the angle-weighted replication in `pipeline_max_export_shape` plus its 1e-4 verdict tier is the accepted answer there.

### Troubleshooting

#### cl.exe exits immediately with no output

`mspdb80.dll` not found — verify `WINEPATH` includes `Common7\IDE`, or copy `mspdb80.dll`, `mspdbcore.dll`, `msobj80.dll` next to `cl.exe`.

#### C1902: Program database manager mismatch

Mixed `mspdb*` DLL versions between `VC/bin` and `Common7/IDE` (e.g. trees copied from different service-pack levels). Copy both directories from the *same* install.

#### LNK1104: cannot open file 'kernel32.lib'

`LIB` doesn't reach the Windows SDK `Lib` directory — the VC `lib` directory alone only has the CRT.

### See also

* [Pipeline Max — Design and Coherency Contract](/drafts/pipeline_max_design), §10i for the provenance note this environment exists to address
* [NeL 3ds Max Plugins](./plugin_max_compatibility) — compatibility table showing which Visual C++ version each plugin build targets
* [3ds Max 9 on Linux using Wine](/graphics/max9_linux_wine) — the companion page for the Max 9 trial install and general Wine prefix conventions
