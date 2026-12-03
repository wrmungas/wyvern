const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    // main executable
    const exe = b.addExecutable(.{
        .name = "main",
        .root_module = b.createModule(.{
            .root_source_file = b.path("./src/main.zig"),
            .target = target,
            .optimize = optimize,
        }),
    });

    // import SDL
    const sdl3 = b.dependency("sdl3", .{
        .target = target,
        .optimize = optimize,
    });

    // import OpenGL
    const zopengl = b.dependency("zopengl", .{});

    // import Vulkan ?
    // const vk = b.dependency(
    //     "vulkan",
    //     .{ .registry = b.dependency("vullkan_headers", .{}).path("inc/vk.xml") },
    // );
    // const vk_mod = vk.module("vulkan-zig");

    // add imports
    const root_mod = exe.root_module;
    root_mod.addImport("sdl3", sdl3.module("sdl3"));
    root_mod.addImport("zopengl", zopengl.module("root"));
    // root_mod.addImport("vulkan", vk_mod);

    // link and install
    root_mod.link_libc = true;
    // root_mod.linkSystemLibrary("vulkan", .{});

    b.installArtifact(exe);
}
