//*=============================================================================
//! Test main file
//*=============================================================================

const wyvern = @import("wyvern.zig");
const win = wyvern.win;
const gfx = wyvern.gfx;
const inp = wyvern.inp;

const std = @import("std");

const fps = 60;
const screen_width = 640;
const screen_height = 480;

fn update(window: win.Window, input: inp.Input) void {
    const surface = try window.getSurface();
    try surface.fillRect(null, surface.mapRgb(128, 30, 255));
    try window.updateSurface();
}

fn init();

fn quit();

pub fn main() !void {
    // lets write this the way it *should* work and make that happen

    const window: win.Window = try win.init();
    defer win.quit();

    try gfx.init(window);
    defer gfx.quit();

    var input = try inp.init(window);
    defer inp.quit();

    // clean up everything initialized
    defer quit();
    init();

    // delta time ?

    while (!input.should_quit) {
        // gather input
        input = inp.gather();

        // user implements update function
        update(input);

        // render
        gfx.render();
    }
    // done, defer(s) handle cleanup

    // NOTE
    // A potential future multithreaded approach might look a very different.
    // There would need to be synchronization between the graphics/world update
    // threads
}

// OLD CODE

// defer sdl3.shutdown();
//
// // Initialize SDL with subsystems you need here.
// const init_flags = sdl3.InitFlags{ .video = true };
// try sdl3.init(init_flags);
// defer sdl3.quit(init_flags);
//
// // Initial window setup.
// const window = try sdl3.video.Window.init("Hello SDL3", screen_width, screen_height, .{});
// defer window.deinit();
//
// // Useful for limiting the FPS and getting the delta time.
// var fps_capper = sdl3.extras.FramerateCapper(f32){ .mode = .{ .limited = fps } };
//
// var quit = false;
// while (!quit) {
//
//     // Delay to limit the FPS, returned delta time not needed.
//     const dt = fps_capper.delay();
//     _ = dt;
//
//     // Update logic.
//     const surface = try window.getSurface();
//     try surface.fillRect(null, surface.mapRgb(128, 30, 255));
//     try window.updateSurface();
//
//     // Event logic.
//     while (sdl3.events.poll()) |event|
//         switch (event) {
//             .quit => quit = true,
//             .terminating => quit = true,
//             else => {},
//         };
// }
