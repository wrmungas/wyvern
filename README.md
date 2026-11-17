# Wyvern - A 3d Application Framework in Zig

Wyvern is a project to reimplement much of my `wrm-utils` C code in Zig. This
will hopefully be a fun learning process as well as an opportunity to iterate on
that project and make something more complete and useful.

### Features

Wyvern intends to provide the following features:

| Status | Module | Description |
| --- | --- | --- |
| x | `log` | Logging to various channels |
| x | `gfx` | 3d rendering primitives and OpenGL/Vulkan renderer |
| x | `gui` | 2d menuing primitives | 
| x | `sfx` | Loading/playing sound files |
| x | `img` | Loading `.png` image files to arrays of bytes |
| x | `ttf` | Loading `.ttf` fonts and baking greyscale/SDF bitmap atlases |

What you do with them is up to you!

### Usage

Wyvern is intended to be compiled as a library and linked into by your code,
which can use the provided primitives to implement whatever - be it a game, a
simple GUI app (esp. one that has need of custom 3d rendering, like a simple
CAD application or OBJ editor), a simulation, etc.

Wyvern depends on SDL3, FreeType, and LibVulkan
