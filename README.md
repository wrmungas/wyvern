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

See the [Documentation](doc/overview.md) for further information as a user of
the library.

See the [Dev Guide](doc/dev.md) for further information about how the library
works internally.

### Usage

Wyvern is intended to be compiled as a library and linked into by your code,
which can use the provided primitives to implement whatever - be it a game, a
simple GUI app (esp. one that has need of custom 3d rendering, like a simple
CAD application or OBJ editor), a simulation, etc.

### Dependencies

Besides Zig dependencies that are automatically pulled as source code by the
Zig build system, Wyvern currently only depends on SDL3.

In the future it is planned to also require Vulkan and FreeType.

Please install these dependencies in one form or another before
building/linking your project. You can consult their respective websites and/or
documentation to install from source or as a precompiled binary, or install
using your choice of package manager.

See the [Build Guide](./doc/build.md) for futher information.

### TODO
- create docs:
  - general documentation `doc/overview.md`
  - dev guide `doc/dev.md`
  - build guide `doc/build.md`
- work on openGL integration and replicate wrm-utils 3d functionality
