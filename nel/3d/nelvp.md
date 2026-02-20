# nelvp Assembly Vertex Program Language

nelvp is a cross-platform assembly language for vertex programs in the NeL 3D engine. The `CVPParser` class parses nelvp source text into an internal representation that drivers translate to hardware-specific formats: ARB\_vertex\_program for OpenGL, vs\_1\_1 for Direct3D, or GLSL 330 for OpenGL 3.3+.

nelvp is based on the ARB\_vertex\_program / NV\_vertex\_program instruction set.

**Source files:**
- `nel/include/nel/3d/vertex_program_parse.h` - Parser and instruction structures
- `nel/src/3d/vertex_program_parse.cpp` - Parser implementation

## Program Structure

```
!!VP1.0
# Instructions go here
END
```

- Must begin with `!!VP1.0` (or `!!VP1.1`; both are accepted, no behavioral difference).
- Must end with `END`.
- Comments start with `#` and run to the end of the line.
- Each instruction is terminated with a semicolon `;`.
- Whitespace (spaces, tabs, newlines) is flexible between tokens.

## Instructions

All instructions operate on 4-component (xyzw) vectors unless noted as scalar.

### 1-Source Instructions

| Opcode | Syntax | Description |
|--------|--------|-------------|
| `MOV` | `MOV dest, src;` | Copy source to destination. |
| `ARL` | `ARL A0.x, src;` | Address register load. Source must be scalar. |
| `LIT` | `LIT dest, src;` | Lighting computation. |
| `RCP` | `RCP dest, src;` | Reciprocal (1/src). Source must be scalar; result is broadcast to all masked components. |
| `RSQ` | `RSQ dest, src;` | Reciprocal square root (1/sqrt(\|src\|)). Source must be scalar. |
| `EXP` | `EXP dest, src;` | Base-2 exponential (partial precision). Source must be scalar. |
| `EXPP` | `EXPP dest, src;` | Same as `EXP`; both spellings are accepted. |
| `LOG` | `LOG dest, src;` | Base-2 logarithm. Source must be scalar. |

### 2-Source Instructions

| Opcode | Syntax | Description |
|--------|--------|-------------|
| `ADD` | `ADD dest, src1, src2;` | Component-wise addition. |
| `MUL` | `MUL dest, src1, src2;` | Component-wise multiplication. |
| `DP3` | `DP3 dest, src1, src2;` | 3-component dot product (xyz). Result is written to all masked components. |
| `DP4` | `DP4 dest, src1, src2;` | 4-component dot product (xyzw). Result is written to all masked components. |
| `DST` | `DST dest, src1, src2;` | Distance vector: dest = (1, src1.y\*src2.y, src1.z, src2.w). |
| `MIN` | `MIN dest, src1, src2;` | Component-wise minimum. |
| `MAX` | `MAX dest, src1, src2;` | Component-wise maximum. |
| `SLT` | `SLT dest, src1, src2;` | Set on less-than: dest = (src1 < src2) ? 1.0 : 0.0 per component. |
| `SGE` | `SGE dest, src1, src2;` | Set on greater-or-equal: dest = (src1 >= src2) ? 1.0 : 0.0 per component. |

### 3-Source Instructions

| Opcode | Syntax | Description |
|--------|--------|-------------|
| `MAD` | `MAD dest, src1, src2, src3;` | Multiply-add: dest = src1 \* src2 + src3. |

## Registers

### Temporary Registers (R0 -- R11)

12 read/write registers for intermediate calculations. A temporary register must be written before it can be read; the parser tracks which components have been written per register and will reject a program that reads an uninitialized component.

```
R0  R1  R2  R3  R4  R5  R6  R7  R8  R9  R10  R11
```

### Input Registers (v[...])

16 read-only registers carrying vertex attributes. Can be addressed by index or by name.

| Index | Name | Attribute |
|-------|------|-----------|
| 0 | `OPOS` | Object-space position |
| 1 | `WGHT` | Blend weight |
| 2 | `NRML` | Normal |
| 3 | `COL0` | Primary color |
| 4 | `COL1` | Secondary color |
| 5 | `FOGC` | Fog coordinate |
| 6 | -- | Palette skin (no named alias; use `v[6]`) |
| 7 | -- | Reserved/empty (no named alias; use `v[7]`) |
| 8 | `TEX0` | Texture coordinate 0 |
| 9 | `TEX1` | Texture coordinate 1 |
| 10 | `TEX2` | Texture coordinate 2 |
| 11 | `TEX3` | Texture coordinate 3 |
| 12 | `TEX4` | Texture coordinate 4 |
| 13 | `TEX5` | Texture coordinate 5 |
| 14 | `TEX6` | Texture coordinate 6 |
| 15 | `TEX7` | Texture coordinate 7 |

Syntax: `v[0]`, `v[15]`, `v[OPOS]`, `v[TEX0]`, etc.

### Output Registers (o[...])

Write-only registers for vertex program results. Must be addressed by name only.

| Name | Output |
|------|--------|
| `HPOS` | Clip-space (homogeneous) position |
| `COL0` | Primary color |
| `COL1` | Secondary color |
| `BFC0` | Back-face primary color (not supported on all implementations) |
| `BFC1` | Back-face secondary color (not supported on all implementations) |
| `FOGC` | Fog coordinate |
| `PSIZ` | Point size |
| `TEX0` -- `TEX7` | Texture coordinates 0--7 |

Syntax: `o[HPOS]`, `o[COL0]`, `o[TEX3]`, etc.

### Constant Registers (c[...])

96 constant registers (indices 0--95) set by the application before the program runs.

Direct access: `c[0]`, `c[42]`, `c[95]`.

Indexed access via the address register: `c[A0.x]`, `c[A0.x + 16]`, `c[A0.x - 8]`. The offset must be in the range -64 to +63.

### Address Register (A0.x)

A single scalar register used for dynamic indexing into the constant register file. It can only be loaded with the `ARL` instruction and can only be read as part of a constant register index expression (`c[A0.x + offset]`).

## Operand Syntax

The general form of an operand:

```
[-] register [.swizzle_or_mask]
```

### Negation

Source operands may be prefixed with `-` to negate the value. Negation is not allowed on destination operands.

```
ADD R2, -R0, R1;    # valid: R2 = -R0 + R1
```

### Swizzle (Source Operands)

A swizzle reorders or replicates components of a source operand. Append `.` followed by **exactly 1 or exactly 4** component letters (`x`, `y`, `z`, `w`). Two or three letters are not accepted.

- **1 letter** -- scalar broadcast: `.x` means `.xxxx`, `.w` means `.wwww`, etc.
- **4 letters** -- arbitrary reorder: `.yzxw`, `.xxzz`, etc.
- **No suffix** -- identity swizzle (`.xyzw`).

Instructions that require a scalar source (`ARL`, `RCP`, `RSQ`, `EXP`/`EXPP`, `LOG`) enforce that the swizzle is scalar (all four components the same).

```
R0.x        # broadcast x to all 4 components
R0.yzxw     # reorder: y->x, z->y, x->z, w->w
c[4].w      # broadcast w
```

### Write Mask (Destination Operands)

A write mask selects which components of the destination are updated. Append `.` followed by **1 to 4** component letters (`x`, `y`, `z`, `w`), in order, with no duplicates.

- **No suffix** -- writes all four components (`.xyzw`).

```
o[HPOS].x       # write x only
R1.xy            # write x and y
o[TEX0].xyz      # write x, y, and z
R0.xyzw          # write all (same as no suffix)
```

## Constraints

### Register Access in a Single Instruction

A single instruction may **not** read from two different constant registers, and may **not** read from two different input registers. Reading the *same* constant or input register in multiple source operands is fine.

```
# OK: same constant register in both sources
MUL R0, c[4], c[4];

# OK: same input register with different swizzles
MUL R0, v[0].x, v[0].y;

# ERROR: two different constants
ADD R0, c[0], c[1];

# ERROR: two different input registers
ADD R0, v[0], v[2];
```

Workaround: use a temporary register to hold the value of one operand.

```
MOV R0, c[1];
ADD R1, c[0], R0;
```

### Destination Register Types

- `MOV`, `MUL`, `ADD`, `MAD`, `DP3`, `DP4`, `DST`, `LIT`, `MIN`, `MAX`, `SLT`, `SGE`, `RSQ`, `EXP`/`EXPP`, `LOG`, `RCP` -- destination must be a temporary register (`R0`--`R11`) or an output register (`o[...]`).
- `ARL` -- destination must be `A0.x`.

Writing to constant registers (`c[...]`) or input registers (`v[...]`) is never allowed.

### Source Register Types

Source operands can be: temporary registers, constant registers, or input registers. Output registers and the address register (except as part of `c[A0.x + offset]`) cannot be used as sources.

## Implementation-Dependent Behavior

- **LOG**: Only `dest.z = log2(abs(src.w))` is guaranteed across all implementations. Other components are implementation-dependent.
- **LIT**: May or may not clamp the specular exponent to [-128, 128], depending on the driver and hardware path.
- **EXP/EXPP**: Partial precision; suitable for animation LUTs but not high-precision work.
- **BFC0/BFC1**: Back-face color outputs are not supported on all hardware.

## Cross-Platform Compatibility Guidelines

To write nelvp programs that work on both the OpenGL and Direct3D drivers:

1. Use indexed syntax for input registers: `v[0]`, not `v0`.
2. Use indexed syntax for constants: `c[0]`, not `c0`.
3. Use named syntax for output registers: `o[HPOS]`, not `oPos`.
4. Use uppercase for temporary registers: `R0`, not `r0`.
5. Terminate every instruction with `;`.
6. Use `ARL` (not `MOV`) to load the address register.
7. Do not use `NOP` or macros.

The Direct3D driver automatically rewrites the syntax at load time (e.g. `v[0]` -> `v0`, `ARL` -> `MOV`).

## Examples

### Simple Position Transform with Texture Offsets

From `bloom_effect.cpp`. Transforms position to clip space, sets a constant color, and computes four offset texture coordinates for a blur pass.

```
!!VP1.0
MOV o[COL0].x, c[8].x;
MOV o[COL0].y, c[8].y;
MOV o[COL0].z, c[8].z;
MOV o[COL0].w, c[8].w;
MOV o[HPOS].x, v[OPOS].x;
MOV o[HPOS].y, v[OPOS].y;
MOV o[HPOS].z, v[OPOS].z;
MOV o[HPOS].w, c[9].w;
ADD o[TEX0], v[TEX0], c[10];
ADD o[TEX1], v[TEX0], c[11];
ADD o[TEX2], v[TEX0], c[12];
ADD o[TEX3], v[TEX0], c[13];
END
```

### Per-Pixel Lighting (Tangent Space)

From `meshvp_per_pixel_light.cpp`. Computes the bitangent from the normal and tangent, transforms the light direction into tangent space for per-pixel normal mapping.

```
!!VP1.0
# Compute bitangent: B = N x T
MOV R6, v[2];
MUL R1, R6.yzxw, v[9].zxyw;
MAD R1, v[9].yzxw, -R6.zxyw, R1;

# Compute and normalize light direction L
ADD R2, c[4], -v[0];           # L = LightPos - VertexPos
DP3 R3, R2, R2;
RSQ R3, R3.x;
MUL R2, R3, R2;

# Transform L into tangent space [T B N]
DP3 o[TEX0].x, v[9], R2;      # L dot T
DP3 o[TEX0].y, R1, R2;        # L dot B
DP3 o[TEX0].z, R6, R2;        # L dot N
END
```

### Vegetation Wind Animation with LUT

From `vegetable_manager.cpp`. Uses `EXP` for fractional extraction and `ARL` for look-up table indexing to animate vegetation.

```
!!VP1.0
# Compute animation time: time * frequency + phase
MAD R0.x, c[17].x, v[9].z, v[9].y;

# Use EXP to get fractional part, scale to [0, 64[
EXP R0.y, R0.x;
MUL R0, R0.y, c[23].xyyy;

# Index into the 64-entry LUT
ARL A0.x, R0.x;
EXP R0.y, R0.x;                          # fractional interpolation factor

# Lookup and lerp from LUT
MAD R0.xy, R0.y, c[A0.x+32].zwww, c[A0.x+32].xyww;

# Apply wind bend with vertex bend factor (stored in v[0].w)
MAD R5, R0, v[0].w, v[0].xyzw;

# Renormalize and scale to original length (stored in v[9].x)
DP3 R0.x, R5, R5;
RSQ R0.x, R0.x;
MUL R0.x, R0.x, v[9].x;
MAD R5, R0.xxxw, R5, v[10];

# Transform to clip space (c[0]--c[3] = ModelViewProjection)
DP4 o[HPOS].x, c[0], R5;
DP4 o[HPOS].y, c[1], R5;
DP4 o[HPOS].z, c[2], R5;
DP4 o[HPOS].w, c[3], R5;
END
```

## C++ API

Programs are typically embedded as C++ string literals and compiled at runtime:

```cpp
#include "nel/3d/vertex_program_parse.h"
#include "nel/3d/vertex_program.h"

const char *src = "!!VP1.0\n DP4 o[HPOS].x, c[0], v[0]; ...\n END";

// Create a vertex program object (parses internally on driver activation)
CVertexProgram *vp = new CVertexProgram(src);
driver->activeVertexProgram(vp);

// Or parse manually for inspection:
CVPParser parser;
CVPParser::TProgram program;
std::string error;
if (!parser.parse(src, program, error))
    nlwarning("VP parse error: %s", error.c_str());

// Dump back to text
std::string text;
CVPParser::dump(program, text);

// Check if a specific input attribute is used
bool usesNormal = CVPParser::isInputUsed(program, CVPOperand::INormal);
```
