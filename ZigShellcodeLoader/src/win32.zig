// Here I collect windows API signatures
const win = @import("std").os.windows;

pub extern "user32" fn MessageBoxA(?win.HWND, [*:0]const u8, [*:0]const u8, u32) callconv(.winapi) i32;

pub const PAGE_EXECUTE = 0x10;
pub const PAGE_EXECUTE_READ = 0x20;
pub const PAGE_EXECUTE_READWRITE = 0x40;
// VirtualProtect
pub extern "kernel32" fn VirtualProtect(address: win.LPVOID, size: usize, newProtect: win.DWORD, oldProtect: *win.DWORD) callconv(.winapi) bool;

pub const MEM_COMMIT = 0x00001000;
pub const MEM_RESERVE = 0x00002000;
// VirtualAlloc
pub extern "kernel32" fn VirtualAlloc(lpAddr: ?win.LPVOID, size: usize, allocationType: win.DWORD, protections: win.DWORD) callconv(.winapi) ?win.LPVOID;

pub const MEM_RELEASE = 0x00008000;
pub extern "kernel32" fn VirtualFree(addr: win.LPCVOID, size: usize, freeType: win.DWORD) callconv(.winapi) bool;

// CreateThread
pub extern "kernel32" fn CreateThread(lpThreadAttributes: ?*win.SECURITY_ATTRIBUTES, dwStackSize: usize, lpStartAddress: *const fn (win.LPVOID) callconv(.winapi) win.DWORD, lpParameter: ?win.LPVOID, dwCreationFlags: win.DWORD, lpThreadId: ?*win.DWORD) callconv(.winapi) ?win.HANDLE;
pub extern "kernel32" fn WaitForSingleObject(hHandle: win.HANDLE, milliseconds: win.DWORD) callconv(.winapi) win.DWORD;

// GetLastError
pub extern "kernel32" fn GetLastError() callconv(.winapi) win.DWORD;
