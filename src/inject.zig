const std = @import("std");
const nt = @import("nt.zig");

const windows = std.os.windows;
const NTSTATUS = windows.NTSTATUS;

pub const Target = union(enum) {
    process_name: []const u8,
    pid: windows.DWORD,
};

const PROCESS_ACCESS: windows.ACCESS_MASK = .{
    .SPECIFIC = .{ .PROCESS = .{
        .CREATE_THREAD = true,
        .VM_OPERATION = true,
        .VM_WRITE = true,
        .QUERY_INFORMATION = true,
        .QUERY_LIMITED_INFORMATION = true,
    } },
};

const SECTION_ACCESS: windows.ACCESS_MASK = .{
    .SPECIFIC = .{ .SECTION = .{
        .MAP_READ = true,
        .MAP_WRITE = true,
    } },
};

const INITIAL_PROCESS_BUFFER_SIZE: usize = 256 * 1024;
const RTL_DISPATCH_APC_ORDINAL: windows.USHORT = 8;
const LOAD_LIBRARY_W_HASH: u32 = std.hash.Fnv1a_32.hash("LoadLibraryW");

pub fn injectDll(
    allocator: std.mem.Allocator,
    dll_path: []const u8,
    target: Target,
) NTSTATUS {
    var pid: windows.DWORD = undefined;
    switch (resolveProcessId(allocator, target, &pid)) {
        .SUCCESS => {},
        else => |status| return status,
    }

    var process_handle: windows.HANDLE = undefined;
    var client_id = windows.CLIENT_ID{
        .UniqueProcess = @ptrFromInt(pid),
        .UniqueThread = null,
    };
    const object_attributes: windows.OBJECT.ATTRIBUTES = .{
        .ObjectName = null,
        .Attributes = .{ .CASE_INSENSITIVE = false },
    };
    switch (nt.NtOpenProcess(&process_handle, PROCESS_ACCESS, &object_attributes, &client_id)) {
        .SUCCESS => {},
        else => |status| return status,
    }
    defer switch (windows.ntdll.NtClose(process_handle)) {
        .SUCCESS => {},
        else => {},
    };

    var wow64_peb: windows.ULONG_PTR = 0;
    switch (windows.ntdll.NtQueryInformationProcess(
        process_handle,
        .Wow64Information,
        @ptrCast(&wow64_peb),
        @sizeOf(windows.ULONG_PTR),
        null,
    )) {
        .SUCCESS => {},
        else => |status| return status,
    }
    const is_wow64 = wow64_peb != 0;
    const known_dlls: nt.KnownDlls = if (is_wow64) .wow64 else .native;

    var kernel32_base: ?*const nt._IMAGE_DOS_HEADER = null;
    switch (nt.GetKnownDll(
        std.unicode.utf8ToUtf16LeStringLiteral("kernel32.dll"),
        known_dlls,
        &kernel32_base,
    )) {
        .SUCCESS => {},
        else => |status| return status,
    }
    const kernel32 = kernel32_base orelse return .DLL_NOT_FOUND;

    var load_library_w: ?windows.PVOID = null;
    switch (nt.GetExport(kernel32, LOAD_LIBRARY_W_HASH, &load_library_w, null)) {
        .SUCCESS => {},
        else => |status| return status,
    }
    const load_library = load_library_w orelse return .PROCEDURE_NOT_FOUND;

    var ntdll_base: ?*const nt._IMAGE_DOS_HEADER = null;
    switch (nt.GetKnownDll(
        std.unicode.utf8ToUtf16LeStringLiteral("ntdll.dll"),
        known_dlls,
        &ntdll_base,
    )) {
        .SUCCESS => {},
        else => |status| return status,
    }
    const ntdll = ntdll_base orelse return .DLL_NOT_FOUND;

    var rtl_dispatch_apc: ?windows.PVOID = null;
    switch (nt.GetExportOrdinal(ntdll, RTL_DISPATCH_APC_ORDINAL, &rtl_dispatch_apc)) {
        .SUCCESS => {},
        else => |status| return status,
    }
    const apc_routine = rtl_dispatch_apc orelse return .PROCEDURE_NOT_FOUND;

    const wide_path = std.unicode.utf8ToUtf16LeAllocZ(allocator, dll_path) catch |err| return switch (err) {
        error.OutOfMemory => .INSUFFICIENT_RESOURCES,
        error.InvalidUtf8 => .INVALID_PARAMETER,
    };
    defer allocator.free(wide_path);

    const path_bytes = std.mem.sliceAsBytes(wide_path);
    const string_size = path_bytes.len + @sizeOf(windows.WCHAR);
    var section_size: windows.LARGE_INTEGER = @intCast(string_size);

    var section_handle: windows.HANDLE = undefined;
    switch (windows.ntdll.NtCreateSection(
        &section_handle,
        SECTION_ACCESS,
        null,
        &section_size,
        .{ .READWRITE = true },
        .{ .COMMIT = true },
        null,
    )) {
        .SUCCESS => {},
        else => |status| return status,
    }
    defer switch (windows.ntdll.NtClose(section_handle)) {
        .SUCCESS => {},
        else => {},
    };

    var local_base: ?windows.PVOID = null;
    var local_view_size: windows.SIZE_T = 0;
    switch (windows.ntdll.NtMapViewOfSection(
        section_handle,
        windows.current_process,
        @ptrCast(&local_base),
        null,
        0,
        null,
        &local_view_size,
        .Unmap,
        .{},
        .{ .READWRITE = true },
    )) {
        .SUCCESS => {},
        else => |status| return status,
    }
    const local_view = local_base orelse return .NO_MEMORY;
    defer switch (windows.ntdll.NtUnmapViewOfSection(windows.current_process, local_view)) {
        .SUCCESS => {},
        else => {},
    };
    if (local_view_size < string_size) return .BUFFER_TOO_SMALL;

    const local_bytes: [*]u8 = @ptrCast(local_view);
    @memset(local_bytes[0..string_size], 0);
    @memcpy(local_bytes[0..path_bytes.len], path_bytes);

    var remote_base: ?windows.PVOID = null;
    var remote_view_size: windows.SIZE_T = 0;
    switch (windows.ntdll.NtMapViewOfSection(
        section_handle,
        process_handle,
        @ptrCast(&remote_base),
        null,
        0,
        null,
        &remote_view_size,
        .Unmap,
        .{},
        .{ .READWRITE = true },
    )) {
        .SUCCESS => {},
        else => |status| return status,
    }
    const remote_view = remote_base orelse return .NO_MEMORY;
    defer switch (windows.ntdll.NtUnmapViewOfSection(process_handle, remote_view)) {
        .SUCCESS => {},
        else => {},
    };
    if (remote_view_size < string_size) return .BUFFER_TOO_SMALL;
    if (is_wow64 and @intFromPtr(remote_view) > std.math.maxInt(u32)) return .INVALID_ADDRESS;

    var spawn_status: NTSTATUS = .SUCCESS;
    const status = nt.CreateApcThread(
        process_handle,
        is_wow64,
        @ptrCast(@alignCast(apc_routine)),
        load_library,
        remote_view,
        @ptrFromInt(std.math.maxInt(usize)),
        &spawn_status,
    );
    switch (status) {
        .SUCCESS => return spawn_status,
        else => |s| return s,
    }
}

fn resolveProcessId(
    allocator: std.mem.Allocator,
    target: Target,
    out_pid: *windows.DWORD,
) NTSTATUS {
    switch (target) {
        .pid => |pid| {
            if (pid == 0) return .INVALID_PARAMETER;
            out_pid.* = pid;
            return .SUCCESS;
        },
        .process_name => |name| {
            const wide_name = std.unicode.utf8ToUtf16LeAlloc(allocator, name) catch |err| return switch (err) {
                error.OutOfMemory => .INSUFFICIENT_RESOURCES,
                error.InvalidUtf8 => .INVALID_PARAMETER,
            };
            defer allocator.free(wide_name);
            return findProcessByName(allocator, wide_name, out_pid);
        },
    }
}

fn findProcessByName(
    allocator: std.mem.Allocator,
    target_name: []const u16,
    out_pid: *windows.DWORD,
) NTSTATUS {
    var buffer_size: usize = INITIAL_PROCESS_BUFFER_SIZE;
    while (true) {
        const buffer = allocator.alignedAlloc(
            u8,
            std.mem.Alignment.of(nt.SYSTEM_PROCESS_INFORMATION),
            buffer_size,
        ) catch return .INSUFFICIENT_RESOURCES;
        defer allocator.free(buffer);

        const information_length = std.math.cast(windows.ULONG, buffer.len) orelse return .BUFFER_TOO_SMALL;
        var return_length: windows.ULONG = 0;
        switch (windows.ntdll.NtQuerySystemInformation(
            .Process,
            @ptrCast(buffer.ptr),
            information_length,
            &return_length,
        )) {
            .SUCCESS => {},
            .INFO_LENGTH_MISMATCH => {
                buffer_size = @max(@as(usize, return_length), buffer_size * 2);
                continue;
            },
            else => |status| return status,
        }

        var offset: usize = 0;
        while (offset + @offsetOf(nt.SYSTEM_PROCESS_INFORMATION, "Threads") <= buffer.len) {
            const info: *const nt.SYSTEM_PROCESS_INFORMATION = @ptrCast(@alignCast(buffer.ptr + offset));
            if (!info.ImageName.isEmpty() and windows.eqlIgnoreCaseWtf16(info.ImageName.slice(), target_name)) {
                const pid_value = @intFromPtr(info.UniqueProcessId);
                if (pid_value != 0) {
                    out_pid.* = @truncate(pid_value);
                    return .SUCCESS;
                }
            }
            if (info.NextEntryOffset == 0) break;
            const next_offset: usize = info.NextEntryOffset;
            if (next_offset > buffer.len - offset) break;
            offset += next_offset;
        }
        return .NOT_FOUND;
    }
}
