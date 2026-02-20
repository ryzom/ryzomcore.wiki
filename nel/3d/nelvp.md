# nelvp Assembly Vertex Program Language

nelvp is a cross-platform assembly language for vertex programs in the NeL 3D engine. The `CVPParser` class parses nelvp source text into an internal representation that drivers translate to hardware-specific formats: ARB\_vertex\_program for OpenGL, vs\_1\_1 for Direct3D, or EXT\_vertex\_shader for legacy ATI hardware. The OpenGL 3.3+ driver does not support nelvp; programs targeting it must provide a native GLSL 330 source instead (see `IProgram::glsl330v`).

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
| 3 | `COL0` | Primary color (0.0--1.0 float; byte colors in the VB are converted by hardware) |
| 4 | `COL1` | Secondary color (0.0--1.0 float; same conversion) |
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

## Instruction Reference: Semantics, Special Cases, and GLSL Porting

This section documents the precise mathematical behavior of each nelvp instruction, its backend mappings, edge-case handling, and equivalent GLSL code for porting.

**Backend mapping key:**
- **ARB** = ARB\_vertex\_program assembly (legacy OpenGL driver)
- **D3D** = vs\_1\_1 assembly (Direct3D driver)
- **EXT** = EXT\_vertex\_shader GL calls (legacy ATI path)

In the GLSL examples below, `src` refers to a `vec4` source value (after swizzle and negation are applied), and `dest` is the `vec4` destination. Write masks are handled separately by only assigning to the masked components.

---

### MOV -- Move

**Semantics:**

```
dest = src
```

**Backends:** ARB `MOV`, D3D `mov`.

**Special cases:** None. Straightforward component-wise copy.

**GLSL:**

```glsl
dest = src;
```

---

### ARL -- Address Register Load

**Semantics:**

```
A0.x = floor(src.s)      // s = the scalar component selected by swizzle
```

**Backends:** ARB `ARL`, D3D `mov` (D3D uses `mov` for address register loads; the driver rewrites `ARL` to `mov`).

**Special cases:** The result is always the floor (round toward negative infinity). The loaded value is used as an integer index for `c[A0.x + offset]` constant access. Reads outside the valid constant range (0--95) return `(0, 0, 0, 0)`.

**GLSL:**

```glsl
int A0x = int(floor(src.x));   // assuming .x swizzle
// Then use A0x as: c[A0x + offset]
```

---

### ADD -- Add

**Semantics:**

```
dest.c = src1.c + src2.c      // for each component c in {x, y, z, w}
```

**Backends:** ARB `ADD`, D3D `add`.

**Special cases:** Standard IEEE-754 float addition. `(+Inf) + (-Inf) = NaN`.

**GLSL:**

```glsl
dest = src1 + src2;
```

---

### MUL -- Multiply

**Semantics:**

```
dest.c = src1.c * src2.c      // for each component c
```

**Backends:** ARB `MUL`, D3D `mul`.

**Special cases:** Standard IEEE-754 float multiplication. `0.0 * Inf = NaN` (not guaranteed to be 0).

**GLSL:**

```glsl
dest = src1 * src2;
```

---

### MAD -- Multiply-Add

**Semantics:**

```
dest.c = src1.c * src2.c + src3.c    // for each component c
```

**Backends:** ARB `MAD`, D3D `mad`.

**Special cases:** Same as MUL followed by ADD. No fused multiply-add guarantee (intermediate rounding may occur).

**GLSL:**

```glsl
dest = src1 * src2 + src3;
// or: dest = fma(src1, src2, src3);  // if fused precision is desired
```

---

### DP3 -- 3-Component Dot Product

**Semantics:**

```
float t = src1.x * src2.x + src1.y * src2.y + src1.z * src2.z;
dest.x = dest.y = dest.z = dest.w = t;    // replicated to all components
```

**Backends:** ARB `DP3`, D3D `dp3`.

**Special cases:** The w components of the sources are ignored. The scalar result is replicated to all four destination components (write mask selects which are actually written).

**GLSL:**

```glsl
dest = vec4(dot(src1.xyz, src2.xyz));
```

---

### DP4 -- 4-Component Dot Product

**Semantics:**

```
float t = src1.x * src2.x + src1.y * src2.y + src1.z * src2.z + src1.w * src2.w;
dest.x = dest.y = dest.z = dest.w = t;    // replicated
```

**Backends:** ARB `DP4`, D3D `dp4`.

**Special cases:** Scalar result replicated to all four components.

**GLSL:**

```glsl
dest = vec4(dot(src1, src2));
```

---

### DST -- Distance Vector

**Semantics:**

```
dest.x = 1.0;
dest.y = src1.y * src2.y;
dest.z = src1.z;
dest.w = src2.w;
```

**Backends:** ARB `DST`, D3D `dst`.

**Special cases:** None beyond normal float arithmetic. The instruction is designed to be used with `src1 = (_, d*d, d*d, _)` and `src2 = (_, 1/d, _, 1/d)`, producing `(1, d, d*d, 1/d)` for distance attenuation polynomial evaluation via a subsequent `DP4` against attenuation coefficients.

**GLSL:**

```glsl
dest = vec4(1.0, src1.y * src2.y, src1.z, src2.w);
```

---

### MIN -- Minimum

**Semantics:**

```
dest.c = min(src1.c, src2.c)      // for each component c
```

**Backends:** ARB `MIN`, D3D `min`.

**Special cases:** NaN behavior is implementation-dependent; GLSL `min` may propagate or suppress NaN depending on the GPU.

**GLSL:**

```glsl
dest = min(src1, src2);
```

---

### MAX -- Maximum

**Semantics:**

```
dest.c = max(src1.c, src2.c)      // for each component c
```

**Backends:** ARB `MAX`, D3D `max`.

**Special cases:** Same NaN caveat as MIN.

**GLSL:**

```glsl
dest = max(src1, src2);
```

---

### SLT -- Set on Less Than

**Semantics:**

```
dest.c = (src1.c < src2.c) ? 1.0 : 0.0    // for each component c
```

**Backends:** ARB `SLT`, D3D `slt`.

**Special cases:** If either operand is NaN, the comparison returns false (0.0) on D3D. ARB behavior with NaN is undefined.

**GLSL:**

```glsl
dest = vec4(lessThan(src1, src2));
// or component-wise:
dest.x = (src1.x < src2.x) ? 1.0 : 0.0;
dest.y = (src1.y < src2.y) ? 1.0 : 0.0;
dest.z = (src1.z < src2.z) ? 1.0 : 0.0;
dest.w = (src1.w < src2.w) ? 1.0 : 0.0;
// or using step (note reversed argument order):
dest = vec4(1.0) - step(src2, src1);
```

---

### SGE -- Set on Greater or Equal

**Semantics:**

```
dest.c = (src1.c >= src2.c) ? 1.0 : 0.0    // for each component c
```

**Backends:** ARB `SGE`, D3D `sge`.

**Special cases:** Same NaN caveat as SLT.

**GLSL:**

```glsl
dest = vec4(greaterThanEqual(src1, src2));
// or component-wise:
dest.x = (src1.x >= src2.x) ? 1.0 : 0.0;
// ...
// or using step:
dest = step(src2, src1);
```

---

### RCP -- Reciprocal

**Semantics:**

```
float s = src.s;     // scalar component selected by swizzle
float t;
if (s == 1.0)  t = 1.0;        // exactly 1.0, no rounding error
else if (s == 0.0)  t = +Inf;   // positive infinity
else  t = 1.0 / s;
dest.x = dest.y = dest.z = dest.w = t;    // replicated
```

**Backends:** ARB `RCP`, D3D `rcp`.

**Special cases:**
- **Input 0.0** produces **+Infinity** (not NaN, not an error).
- **Input 1.0** produces **exactly 1.0** (guaranteed, no rounding).
- **Input +Infinity** produces **0.0**.
- Precision: at least 1.0/2^22 absolute error over the range (1.0, 2.0).

**GLSL:**

```glsl
// Direct translation (GLSL division handles 0→Inf on most GPUs):
dest = vec4(1.0 / src.x);

// Note: GLSL does not guarantee 1.0/1.0 == exactly 1.0 the way
// ARB_vertex_program does, but in practice modern GPUs honor this.
```

---

### RSQ -- Reciprocal Square Root

**Semantics:**

```
float s = abs(src.s);    // absolute value of scalar component
float t;
if (s == 1.0)  t = 1.0;         // exactly 1.0
else if (s == 0.0)  t = +Inf;    // positive infinity
else  t = 1.0 / sqrt(s);
dest.x = dest.y = dest.z = dest.w = t;    // replicated
```

**Backends:** ARB `RSQ`, D3D `rsq`.

**Special cases:**
- **The absolute value is taken first** -- negative inputs do not produce NaN.
- **Input 0.0** produces **+Infinity**.
- **Input 1.0** produces **exactly 1.0**.
- **Input +Infinity** produces **0.0**.
- Precision: at least 1.0/2^22 absolute error over (1.0, 4.0).

**GLSL:**

```glsl
dest = vec4(inversesqrt(abs(src.x)));

// Caution: GLSL inversesqrt(0.0) is undefined behavior per the spec,
// though most GPUs return +Inf.  GLSL inversesqrt does NOT take
// the absolute value automatically -- you must use abs() explicitly
// to match the nelvp/ARB behavior with negative inputs.
```

---

### EXP / EXPP -- Exponential Base 2 (Partial Precision)

**Semantics (vs\_1\_1 / ARB\_vertex\_program):**

```
float s = src.s;           // scalar component
dest.x = pow(2.0, floor(s));    // 2 raised to the integer part
dest.y = s - floor(s);          // fractional part (== fract(s))
dest.z = pow(2.0, s);           // 2^s, approximate (~10-bit precision)
dest.w = 1.0;
```

**Backends:** ARB `EXP`, D3D `expp`.

**Special cases:**
- **Multi-component output**: each component has a different meaning. This is a key porting concern -- it is NOT a simple `exp2()`.
- The `.z` component is the actual exponential but only at partial precision (~10 bits, i.e. 2^-11 maximum relative error).
- The `.x` and `.y` components together reconstruct the value: `dest.x * exp2(dest.y) ≈ exp2(s)`.

**Cross-platform divergence:** In D3D vs\_2\_0+, `expp` changes behavior and replicates `2^s` to all four components. The multi-component behavior only applies to vs\_1\_1.

**Typical usage in nelvp:** The fractional part (`.y`) is commonly used for LUT indexing -- `EXP R0.y, R0.x;` extracts `fract(R0.x)` into `R0.y` (as seen in the vegetation wind animation example).

**GLSL (full multi-component equivalent):**

```glsl
float s = src.x;   // scalar swizzle
dest.x = exp2(floor(s));
dest.y = fract(s);            // == s - floor(s)
dest.z = exp2(s);             // full precision in GLSL
dest.w = 1.0;
```

**GLSL (if only using `.y` for fract, as is common):**

```glsl
dest.y = fract(src.x);
```

**GLSL (if only using `.z` for exp2):**

```glsl
dest.z = exp2(src.x);
```

---

### LOG -- Logarithm Base 2 (Partial Precision)

**Semantics (ARB\_vertex\_program):**

```
float s = abs(src.s);       // absolute value of scalar component
if (s != 0.0) {
    float e = floor(log2(s));
    dest.x = e;                        // exponent (integer part of log2)
    dest.y = s / exp2(e);              // mantissa, in range [1.0, 2.0)
    dest.z = log2(s);                  // approximate log2 (~10-bit precision)
    dest.w = 1.0;
} else {
    dest.x = -Inf;
    dest.y = 1.0;                      // implementation-dependent
    dest.z = -Inf;
    dest.w = 1.0;
}
```

**Backends:** ARB `LOG`, D3D `log`.

**Special cases:**
- **Absolute value is taken first** -- negative inputs do not produce NaN.
- **Input 0.0** produces **-Infinity** in dest.x and dest.z.
- Multi-component output, like EXP.

**Cross-platform divergence:** The D3D `log` instruction (full precision, 10 instruction slots) replicates `log2(abs(src))` to **all four** components -- it does NOT produce the multi-component (exponent, mantissa, log2, 1.0) split. The nelvp header warns: *"You can only expect to have `dest.z = log2(abs(src.w))`"* across all backends.

**GLSL (full multi-component equivalent, matching ARB):**

```glsl
float s = abs(src.x);       // scalar swizzle, absolute value
if (s != 0.0) {
    float e = floor(log2(s));
    dest.x = e;
    dest.y = s / exp2(e);   // == s * exp2(-e)
    dest.z = log2(s);
    dest.w = 1.0;
} else {
    dest = vec4(-1.0 / 0.0, 1.0, -1.0 / 0.0, 1.0);  // -Inf
}
```

**GLSL (portable -- only dest.z is reliable across backends):**

```glsl
dest.z = log2(abs(src.x));
```

---

### LIT -- Lighting Coefficients

**Semantics:**

```
// Input: src.x = N·L (diffuse dot product)
//        src.y = N·H (specular dot product)
//        src.z = (ignored)
//        src.w = specular exponent

dest.x = 1.0;                    // ambient term
dest.w = 1.0;                    // constant

float power = clamp(src.w, -128.0 + epsilon, 128.0 - epsilon);

if (src.x > 0.0) {
    dest.y = src.x;              // diffuse term
    if (src.y > 0.0)
        dest.z = pow(src.y, power);    // specular term
    else
        dest.z = 0.0;
} else {
    dest.y = 0.0;
    dest.z = 0.0;
}
```

**Backends:** ARB `LIT`, D3D `lit`.

**Special cases:**
- **Exponent clamping:** D3D clamps to [-127.9961, +127.9961] (8.8 fixed-point range). ARB clamps to approximately [-128, +128]. EXT\_vertex\_shader may not clamp at all.
- **Diffuse gate:** The specular term (`dest.z`) is forced to 0.0 whenever `src.x <= 0.0`, regardless of `src.y`. This models the physical constraint that a surface facing away from the light has no specular highlight.
- **Specular dot clamped:** `src.y` is effectively `max(src.y, 0.0)` before the `pow()`.
- **dest.z with pow(0, 0):** When both `src.y` and `power` are 0, the result is implementation-dependent (could be 1.0 per IEEE `pow` or 0.0 per clamping).
- **Precision:** The specular `pow()` is allowed to be computed as `exp2(power * log2(src.y))`, introducing reduced precision (roughly one bit of error per 8-bit color channel -- i.e. the result may be off by ~1/256 in the 0.0--1.0 range).

**GLSL:**

```glsl
float NdotL = src.x;
float NdotH = src.y;
float power = clamp(src.w, -128.0, 128.0);

dest.x = 1.0;
dest.y = max(NdotL, 0.0);
dest.z = (NdotL > 0.0) ? pow(max(NdotH, 0.0), power) : 0.0;
dest.w = 1.0;
```

---

### Output Register Special Cases

| Output | HW slot | Notes |
|--------|---------|-------|
| `o[HPOS]` | 0 | Must be written by every program. Undergoes perspective division and viewport transform after the vertex program. |
| `o[COL0]`, `o[COL1]` | 1, 2 | Float values, unclamped inside the VP. The rasterizer clamps to [0, 1] after interpolation, before the fragment stage. Write 0.0--1.0, not 0--255. |
| `o[BFC0]`, `o[BFC1]` | 3, 4 | Not supported on all hardware. Used for two-sided lighting. |
| `o[FOGC]` | 5 | Only the x component is used. D3D driver strips write masks on this register. |
| `o[PSIZ]` | 6 | Only the x component is used. |
| *(reserved)* | 7 | Not exposed in nelvp/ARB/D3D. The GL3 driver uses this slot for `tangent`. |
| `o[TEX0]`--`o[TEX7]` | 8--15 | General-purpose vec4 outputs. In nelvp programs, often used to carry tangent-space vectors, lookup coordinates, or other per-vertex data to the fragment stage. |

---

## Backend Translation Summary

| nelvp | ARB assembly | D3D vs\_1\_1 | Operands | Scalar input | Replicated output |
|-------|-------------|-------------|----------|--------------|-------------------|
| `MOV` | `MOV` | `mov` | 1 | no | no |
| `ARL` | `ARL` | `mov` | 1 | yes | -- (writes A0.x) |
| `ADD` | `ADD` | `add` | 2 | no | no |
| `MUL` | `MUL` | `mul` | 2 | no | no |
| `MAD` | `MAD` | `mad` | 3 | no | no |
| `DP3` | `DP3` | `dp3` | 2 | no | yes |
| `DP4` | `DP4` | `dp4` | 2 | no | yes |
| `DST` | `DST` | `dst` | 2 | no | no (per-component) |
| `MIN` | `MIN` | `min` | 2 | no | no |
| `MAX` | `MAX` | `max` | 2 | no | no |
| `SLT` | `SLT` | `slt` | 2 | no | no |
| `SGE` | `SGE` | `sge` | 2 | no | no |
| `RCP` | `RCP` | `rcp` | 1 | yes | yes |
| `RSQ` | `RSQ` | `rsq` | 1 | yes | yes |
| `EXP`/`EXPP` | `EXP` | `expp` | 1 | yes | no (4 different outputs) |
| `LOG` | `LOG` | `log` | 1 | yes | *divergent* (see above) |
| `LIT` | `LIT` | `lit` | 1 | no | no (4 different outputs) |

---

## Implementation-Dependent Behavior

- **LOG**: Only `dest.z = log2(abs(src))` is guaranteed across all implementations. The ARB backend produces multi-component output (exponent, mantissa, log2, 1.0); the D3D backend replicates log2 to all four components.
- **EXP/EXPP**: Multi-component output (integer power, fract, exp2, 1.0) in ARB and D3D vs\_1\_1. D3D vs\_2\_0+ replicates exp2 to all components instead.
- **LIT**: Specular exponent clamping range varies: D3D clamps to ~[-128, +128], ARB similarly, EXT\_vertex\_shader may not clamp. Precision of the specular pow() is reduced (~8-bit color accuracy).
- **RCP/RSQ**: Input of 0.0 produces +Infinity (not NaN). Input of 1.0 produces exactly 1.0. RSQ takes absolute value of input, so negative values are valid.
- **BFC0/BFC1**: Back-face color outputs are not supported on all hardware.

## Interoperability with GL3 Builtin/Mega VP (GLSL 330)

The OpenGL 3.3+ driver does not support nelvp assembly. It uses generated GLSL vertex programs instead (the "builtin VP" or "mega VP"). When porting a nelvp program to GLSL 330 for the GL3 driver, the register mappings are mostly -- but not entirely -- aligned. This section documents the correspondences and the differences.

### Input Attributes

The GL3 driver assigns GLSL `layout(location = N)` based on the `TAttribOffset` enum (defined in `driver_opengl3_program.h`). The nelvp input register indices match these locations exactly, with one exception at index 7:

| nelvp | Index | GL3 TAttribOffset | GLSL name | Notes |
|-------|-------|-------------------|-----------|-------|
| `v[OPOS]` | 0 | Position | `vposition` | Match |
| `v[WGHT]` | 1 | Weight | `vweight` | Match |
| `v[NRML]` | 2 | Normal | `vnormal` | Match |
| `v[COL0]` | 3 | PrimaryColor | `vprimaryColor` | Match (0.0--1.0 float) |
| `v[COL1]` | 4 | SecondaryColor | `vsecondaryColor` | Match |
| `v[FOGC]` | 5 | Fog | `vfog` | Match |
| `v[6]` | 6 | PaletteSkin | `vpaletteSkin` | Match |
| `v[7]` | 7 | **Tangent** | `vtangent` | **Differs**: nelvp has `IEmpty` (reserved), GL3 uses this for tangent |
| `v[TEX0]`--`v[TEX7]` | 8--15 | TexCoord0--7 | `vtexCoord0`--`vtexCoord7` | Match |

When writing a GLSL 330 replacement for a nelvp program, declare inputs as:

```glsl
layout(location = 0) in vec4 vposition;   // v[0] / v[OPOS]
layout(location = 2) in vec4 vnormal;     // v[2] / v[NRML]
layout(location = 8) in vec4 vtexCoord0;  // v[8] / v[TEX0]
// etc. -- location = nelvp index
```

### Output Varyings

The output register mapping is where the two systems diverge most. The GL3 builtin VP does not output simple per-register varyings like nelvp. Instead, it computes lighting in the VP and passes the results as semantic varyings. The pixel program expects specific names at specific locations.

| nelvp output | GL3 varying | Location | Relationship |
|--------------|-------------|----------|--------------|
| `o[HPOS]` | `gl_Position` | (built-in) | Direct equivalent. |
| `o[COL0]` | `diffuseColor` | 3 | The builtin VP computes `diffuseColor` from lighting + material. A user VP replacing the builtin must output `diffuseColor` at location 3 for the builtin PP to consume it. |
| `o[COL1]` | `specularColor` | 4 | Specular is computed in the VP and added post-texture in the PP. Output at location 4. |
| -- | `vertexColor` | 1 | **No nelvp equivalent.** The mega VP passes the raw vertex primary color via this varying for per-pixel lighting modulation. Only present when `fogOrPpl` is active. |
| -- | `ecPos` | 0 | **No nelvp equivalent.** Eye/world-space position, used by the PP for fog, per-pixel lighting, and clip planes. Only present when `fogOrPpl` is active. |
| `o[FOGC]` | (computed in PP) | -- | The GL3 PP computes fog from `ecPos`, not from a dedicated fog varying. There is no direct `o[FOGC]` equivalent; instead, output `ecPos` and let the PP handle fog. |
| `o[PSIZ]` | `gl_PointSize` | (built-in) | Direct equivalent. |
| `o[TEX0]`--`o[TEX7]` | `texCoord0`--`texCoord7` | 8--15 | **Direct match.** Locations 8--15 correspond to both nelvp `o[TEX0]`--`o[TEX7]` and GL3 `texCoord0`--`texCoord7`. |
| `o[BFC0]`, `o[BFC1]` | -- | -- | No GL3 equivalent. Back-face colors are not supported in the GL3 driver. |

### Varying Location Reuse Scheme

The GL3 driver has only 16 varying locations (0--15, the GL 3.3 minimum). It reuses slots that are never occupied by VB-passthrough varyings for computed varyings:

| Location | VB varying (if present) | Reused as |
|----------|------------------------|-----------|
| 0 | *(Position -- never output)* | `ecPos` (eye/world-space position) |
| 1 | *(Weight -- never output)* | `vertexColor` (raw vertex color for PPL) |
| 2 | `normal` | `normal` (world-space, same slot) |
| 3 | *(PrimaryColor -- always skipped)* | `diffuseColor` (lit diffuse result) |
| 4 | *(SecondaryColor -- always skipped)* | `specularColor` (lit specular result) |
| 5 | `fog` | `fog` (passthrough if present) |
| 6 | `paletteSkin` | `paletteSkin` (passthrough if present) |
| 7 | `tangent` | `tangent` (world-space tangent) |
| 8--15 | `texCoord0`--`texCoord7` | `texCoord0`--`texCoord7` |

The nelvp/ARB/D3D model exposes only 15 named output registers, but the underlying hardware likely has 16 output slots matching the 16 input slots. Slot 7 is reserved on both sides: the input side has `IEmpty` at `v[7]`, and the output side simply has no named register between `o[PSIZ]` (slot 6) and `o[TEX0]` (slot 8). The nelvp output enum numbers them 0--14 sequentially, hiding the gap. The GL3 driver fills slot 7 with `tangent` on both input and output.

Of the 15 named outputs, two (`o[HPOS]` and `o[PSIZ]`) become GLSL built-ins (`gl_Position`, `gl_PointSize`) rather than interpolated varyings, leaving 13 actual varyings (11 without back-face colors). The GL3 driver's 16 varying locations use the two remaining "extra" slots (0 and 1) for `ecPos` and `vertexColor`.

A GLSL 330 user VP that needs to work with the builtin pixel program should output at minimum:

```glsl
#version 330
#extension GL_ARB_separate_shader_objects : enable

out gl_PerVertex { vec4 gl_Position; };

// Required for builtin PP:
layout(location = 3) smooth out vec4 diffuseColor;    // replaces o[COL0]
layout(location = 4) smooth out vec4 specularColor;   // replaces o[COL1]

// If fogOrPpl variant:
layout(location = 0) smooth out vec4 ecPos;           // no nelvp equivalent
layout(location = 1) smooth out vec4 vertexColor;     // no nelvp equivalent

// Texture coordinates (same locations as nelvp):
layout(location = 8) smooth out vec4 texCoord0;       // == o[TEX0]
```

### Key Differences Summary

1. **Hardware slot 7**: Reserved on both input and output. The input side exposes it as `v[7]` / `IEmpty` (readable but unused); the output side simply has no named register at that slot -- the nelvp output enum numbers outputs 0--14 sequentially, hiding the gap between `o[PSIZ]` (hw slot 6) and `o[TEX0]` (hw slot 8). The GL3 driver fills slot 7 with `tangent` on both sides. In the nelvp/ARB/D3D model, tangent data was packed into texture coordinate registers instead.

2. **Color outputs are computed, not passed through**: The builtin VP computes lighting and outputs `diffuseColor`/`specularColor`. A nelvp program that simply passes `v[COL0]` to `o[COL0]` becomes a GLSL program that assigns `vprimaryColor` to `diffuseColor`. But if the builtin PP expects lit colors (which it does by default), a passthrough VP must still set `diffuseColor` correctly.

3. **Fog is implicit in GL3**: The nelvp model has an explicit `o[FOGC]` output. The GL3 model computes fog in the pixel program from `ecPos`. A GLSL replacement must output `ecPos` instead of `o[FOGC]`.

4. **`vertexColor` has no nelvp equivalent**: This varying carries the raw (unlit) vertex primary color for per-pixel lighting modulation. nelvp programs don't need this because the legacy drivers handle PPL differently.

5. **Texture coordinate locations match exactly**: `o[TEX0]`--`o[TEX7]` at locations 8--15 are the same in both systems. This is the easiest part of porting.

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
