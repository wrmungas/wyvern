//*=============================================================================
//! Wyvern Graphics Module
//*=============================================================================

const sdl3 = @import("sdl3");
const win = @import("win.zig");

var window: win.Window = undefined;

pub const Err = error{};

pub fn init(w: win.Window) Err!void {
    window = w;

    // acquire OpenGL context
}

pub fn quit() void {}
