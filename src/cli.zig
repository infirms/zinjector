const std = @import("std");
const inject = @import("inject.zig");

pub const Arguments = struct {
    dll_path: [:0]const u8,
    target: inject.Target,
};

const RawCommand = union(enum) {
    help,
    inject: struct {
        dll_argument: [:0]const u8,
        target: inject.Target,
    },
};

const ParseError = error{
    OutOfMemory,
    MissingTarget,
    MissingPid,
    TooManyArguments,
    EmptyDllPath,
    EmptyProcessName,
    InvalidPid,
};

const ResolveError = error{
    OutOfMemory,
    DllNotFound,
    DllAccessDenied,
    DllPathTooLong,
    DllNotAFile,
    DllWrongExtension,
    DllResolveFailed,
};

const help_text =
    \\zinjector - Windows DLL injector
    \\
    \\Usage:
    \\  zinjector <dllname> <process_name>
    \\  zinjector <dllname> -pid <pid>
    \\  zinjector -help
    \\
    \\Arguments:
    \\  <dllname>                        DLL file name or path (.dll is appended if omitted)
    \\  <process_name>                   Target process name (.exe is appended if omitted)
    \\
    \\Options:
    \\  -pid <pid>                       Target process ID (replaces process_name)
    \\  -help, --help, -h                Show this help
    \\
    \\Examples:
    \\  zinjector dllname process_name
    \\  zinjector dllname -pid 1337
    \\  zinjector C:/path/dllname.dll notepad.exe
    \\
;

pub fn run(init: std.process.Init) u8 {
    const command = parse(init) catch |err| {
        reportParseError(init, err);
        return 1;
    };

    switch (command) {
        .help => {
            writeStdout(init, help_text) catch return 1;
            return 0;
        },
        .inject => |raw| {
            const allocator = init.arena.allocator();
            const dll_path = resolveDllPath(init.io, allocator, raw.dll_argument) catch |err| {
                reportResolveError(init, raw.dll_argument, err);
                return 1;
            };
            switch (inject.injectDll(allocator, dll_path, raw.target)) {
                .SUCCESS => {},
                else => |status| {
                    reportInjectionError(init, status);
                    return 1;
                },
            }
            reportInjected(init, .{
                .dll_path = dll_path,
                .target = raw.target,
            }) catch return 1;
            return 0;
        },
    }
}

fn parse(init: std.process.Init) ParseError!RawCommand {
    var args = try init.minimal.args.iterateAllocator(init.gpa);
    defer args.deinit();

    _ = args.next();

    const dll_arg = args.next() orelse return .help;
    if (isHelpFlag(dll_arg)) return .help;

    const target_arg = args.next() orelse return error.MissingTarget;
    if (dll_arg.len == 0) return error.EmptyDllPath;

    const allocator = init.arena.allocator();
    const target: inject.Target = if (std.mem.eql(u8, target_arg, "-pid")) blk: {
        const pid_arg = args.next() orelse return error.MissingPid;
        if (args.next() != null) return error.TooManyArguments;
        const pid = std.fmt.parseInt(std.os.windows.DWORD, pid_arg, 10) catch return error.InvalidPid;
        if (pid == 0) return error.InvalidPid;
        break :blk .{ .pid = pid };
    } else blk: {
        if (args.next() != null) return error.TooManyArguments;
        if (target_arg.len == 0) return error.EmptyProcessName;
        break :blk .{ .process_name = try normalizeProcessName(allocator, target_arg) };
    };

    return .{ .inject = .{
        .dll_argument = try allocator.dupeSentinel(u8, dll_arg, 0),
        .target = target,
    } };
}

fn normalizeProcessName(allocator: std.mem.Allocator, raw_name: []const u8) error{OutOfMemory}![]const u8 {
    if (std.ascii.endsWithIgnoreCase(raw_name, ".exe")) {
        return allocator.dupe(u8, raw_name);
    }
    return allocator.print("{s}.exe", .{raw_name});
}

fn isHelpFlag(arg: []const u8) bool {
    return std.mem.eql(u8, arg, "-help") or
        std.mem.eql(u8, arg, "--help") or
        std.mem.eql(u8, arg, "-h");
}

fn resolveDllPath(
    io: std.Io,
    allocator: std.mem.Allocator,
    raw_path: [:0]const u8,
) ResolveError![:0]const u8 {
    const dll_path: [:0]const u8 = blk: {
        const extension = std.fs.path.extension(raw_path);
        if (extension.len == 0) {
            break :blk try allocator.printSentinel("{s}.dll", .{raw_path}, 0);
        }
        if (!std.ascii.eqlIgnoreCase(extension, ".dll")) return error.DllWrongExtension;
        break :blk raw_path;
    };

    const cwd = std.Io.Dir.cwd();
    const resolved = cwd.realPathFileAlloc(io, dll_path, allocator) catch |err| switch (err) {
        error.FileNotFound, error.NotDir, error.NetworkNotFound => return error.DllNotFound,
        error.AccessDenied, error.PermissionDenied => return error.DllAccessDenied,
        error.NameTooLong => return error.DllPathTooLong,
        error.OutOfMemory => return error.OutOfMemory,
        else => return error.DllResolveFailed,
    };

    const stat = cwd.statFile(io, resolved, .{}) catch |err| switch (err) {
        error.FileNotFound, error.NotDir, error.NetworkNotFound => return error.DllNotFound,
        error.AccessDenied, error.PermissionDenied => return error.DllAccessDenied,
        else => return error.DllResolveFailed,
    };
    if (stat.kind != .file) return error.DllNotAFile;

    return resolved;
}

fn reportParseError(init: std.process.Init, err: ParseError) void {
    const reason = switch (err) {
        error.MissingTarget => "missing process_name or -pid",
        error.MissingPid => "missing PID after -pid",
        error.InvalidPid => "PID must be a positive 32-bit number",
        error.TooManyArguments => "too many arguments",
        error.EmptyDllPath => "DLL path is empty",
        error.EmptyProcessName => "process_name is empty",
        error.OutOfMemory => "out of memory",
    };
    reportUsage(init, "error: {s}\n", .{reason});
}

fn reportResolveError(init: std.process.Init, raw_path: []const u8, err: ResolveError) void {
    const reason = switch (err) {
        error.DllNotFound => "file not found",
        error.DllAccessDenied => "access denied",
        error.DllPathTooLong => "path is too long",
        error.DllNotAFile => "not a regular file",
        error.DllWrongExtension => "expected a .dll file",
        error.DllResolveFailed => "failed to resolve path",
        error.OutOfMemory => "out of memory",
    };
    reportUsage(init, "error: invalid DLL '{s}': {s}\n", .{ raw_path, reason });
}

fn reportInjectionError(init: std.process.Init, status: std.os.windows.NTSTATUS) void {
    const reason = switch (status) {
        .NOT_FOUND => "process not found",
        .ACCESS_DENIED => "access denied (try running as administrator)",
        else => null,
    };
    if (reason) |text| {
        reportError(init, "error: injection failed: {s}\n", .{text});
        return;
    }
    const status_name = std.enums.tagName(std.os.windows.NTSTATUS, status) orelse "UNKNOWN";
    reportError(init, "error: injection failed: {s} (0x{x})\n", .{ status_name, @backingInt(status) });
}

fn reportUsage(init: std.process.Init, comptime fmt: []const u8, args: anytype) void {
    reportError(init, fmt, args);
    writeStderr(init, "Run 'zinjector -help' for usage.\n") catch {};
}

fn reportError(init: std.process.Init, comptime fmt: []const u8, args: anytype) void {
    const message = init.arena.allocator().print(fmt, args) catch return;
    writeStderr(init, message) catch {};
}

fn reportInjected(init: std.process.Init, arguments: Arguments) !void {
    const allocator = init.arena.allocator();
    const message = switch (arguments.target) {
        .process_name => |name| try allocator.print(
            "DLL: {s}\nProcess: {s}\nInjected.\n",
            .{ arguments.dll_path, name },
        ),
        .pid => |pid| try allocator.print(
            "DLL: {s}\nPID: {d}\nInjected.\n",
            .{ arguments.dll_path, pid },
        ),
    };
    try writeStdout(init, message);
}

fn writeStdout(init: std.process.Init, bytes: []const u8) !void {
    return std.Io.File.stdout().writeStreamingAll(init.io, bytes);
}

fn writeStderr(init: std.process.Init, bytes: []const u8) !void {
    return std.Io.File.stderr().writeStreamingAll(init.io, bytes);
}
