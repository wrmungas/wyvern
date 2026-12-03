//*=============================================================================
//! Wyvern Input Module
//*=============================================================================

const sdl = @import("sdl3");
const win = @import("win.zig");

// TODO individual structs for these
// keyboard, mouse, controller

pub const Input = struct {
    should_quit: bool,
};

var input: Input = .{false};

// input related errors
pub const Err = error{};

// maybe unnecessary? no - detect controllers...
pub fn init() Err!Input {
    return input;
}

/// Process user input using SDL Events
/// Defers handling events to submodules Keyboard, Mouse, and Controller
/// Various window shutdown events are captured to the returned Input struct
/// directly
pub fn process() Input {
    while (sdl.events.poll()) |event| {
        switch (event) {
            .quit => input.should_quit = true,
            .terminating => input.should_quit = true,
            // TODO handle other events, e.g. Keyboard and Mouse input
            else => {},
        }
    }

    return input;
}

pub fn quit() void {}
