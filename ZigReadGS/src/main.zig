const std = @import("std");
const win = std.os.windows;

const native_arch = @import("builtin").cpu.arch;

fn GetCurrentPeb() *win.PEB {
    switch (native_arch) {
        .x86_64 => {
            return asm (
                \\ movq %%gs:0x60, %[ptr]
                : [ptr] "=r" (-> *win.PEB),
            );
        },
        .x86 => {
            return asm (
                \\ movl %%fs:0x30, %[ptr]
                : [ptr] "=r" (-> *win.PEB),
            );
        },
        else => @panic("CurrentPeb: not supported arch"),
    }
}

pub fn main(init: std.process.Init) !void {
    _ = init;

    const pPeb = GetCurrentPeb();
    const beingDebugged = pPeb.*.BeingDebugged;

    std.debug.print("Being debugged: {b}", .{beingDebugged});
}
