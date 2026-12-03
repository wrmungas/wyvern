//*=============================================================================
//! Wyvern Window Module
//*=============================================================================

const sdl = @import("sdl3");
const sdl_win = sdl.video.Window;

var handle: sdl_win = undefined;
const sdl_flags = sdl.InitFlags{ .video = true };

// window creation arguments
pub const Args = struct {
    width: usize,
    height: usize,
    flags: sdl_win.Flags,
};

pub const Window = struct {
    handle: sdl_win,
    args: Args, // store args we were created with
};

// window creation errors
pub const Err = error{
    SDL_Init_Fail,
    SDL_Window_Fail,
};

pub fn init(args: Args) Err!Window {
    sdl.init(sdl_flags) catch return Err.SDL_Init_Fail;
    errdefer sdl.quit(sdl_flags); // in case window creation fails

    handle = sdl_win.init("Test", args.width, args.height, args.flags) catch return Err.SDL_Window_Fail;

    return .{
        handle,
        args,
    };
}

pub fn quit(window: Window) void {
    window.handle.deinit();
    sdl.quit(sdl_flags);
}
