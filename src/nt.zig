const std = @import("std");
const win = std.os.windows;

pub const _IMAGE_DOS_HEADER = extern struct {
    e_magic: win.USHORT,
    e_cblp: win.USHORT,
    e_cp: win.USHORT,
    e_crlc: win.USHORT,
    e_cparhdr: win.USHORT,
    e_minalloc: win.USHORT,
    e_maxalloc: win.USHORT,
    e_ss: win.USHORT,
    e_sp: win.USHORT,
    e_csum: win.USHORT,
    e_ip: win.USHORT,
    e_cs: win.USHORT,
    e_lfarlc: win.USHORT,
    e_ovno: win.USHORT,
    e_res: [4]win.USHORT,
    e_oemid: win.USHORT,
    e_oeminfo: win.USHORT,
    e_res2: [10]win.USHORT,
    e_lfanew: win.LONG,
};

pub const _IMAGE_DATA_DIRECTORY = extern struct {
    VirtualAddress: win.ULONG,
    Size: win.ULONG,
};

pub const _IMAGE_EXPORT_DIRECTORY = extern struct {
    Characteristics: win.ULONG,
    TimeDateStamp: win.ULONG,
    MajorVersion: win.USHORT,
    MinorVersion: win.USHORT,
    Name: win.ULONG,
    Base: win.ULONG,
    NumberOfFunctions: win.ULONG,
    NumberOfNames: win.ULONG,
    AddressOfFunctions: win.ULONG,
    AddressOfNames: win.ULONG,
    AddressOfNameOrdinals: win.ULONG,
};

pub const _IMAGE_FILE_HEADER = extern struct {
    Machine: win.USHORT,
    NumberOfSections: win.USHORT,
    TimeDateStamp: win.ULONG,
    PointerToSymbolTable: win.ULONG,
    NumberOfSymbols: win.ULONG,
    SizeOfOptionalHeader: win.USHORT,
    Characteristics: win.USHORT,
};

pub const _IMAGE_OPTIONAL_HEADER = extern struct {
    Magic: win.USHORT,
    MajorLinkerVersion: win.UCHAR,
    MinorLinkerVersion: win.UCHAR,
    SizeOfCode: win.ULONG,
    SizeOfInitializedData: win.ULONG,
    SizeOfUninitializedData: win.ULONG,
    AddressOfEntryPoint: win.ULONG,
    BaseOfCode: win.ULONG,
    BaseOfData: win.ULONG,
    ImageBase: win.ULONG,
    SectionAlignment: win.ULONG,
    FileAlignment: win.ULONG,
    MajorOperatingSystemVersion: win.USHORT,
    MinorOperatingSystemVersion: win.USHORT,
    MajorImageVersion: win.USHORT,
    MinorImageVersion: win.USHORT,
    MajorSubsystemVersion: win.USHORT,
    MinorSubsystemVersion: win.USHORT,
    Win32VersionValue: win.ULONG,
    SizeOfImage: win.ULONG,
    SizeOfHeaders: win.ULONG,
    CheckSum: win.ULONG,
    Subsystem: win.USHORT,
    DllCharacteristics: win.USHORT,
    SizeOfStackReserve: win.ULONG,
    SizeOfStackCommit: win.ULONG,
    SizeOfHeapReserve: win.ULONG,
    SizeOfHeapCommit: win.ULONG,
    LoaderFlags: win.ULONG,
    NumberOfRvaAndSizes: win.ULONG,
    DataDirectory: [16]_IMAGE_DATA_DIRECTORY,
};

pub const _IMAGE_OPTIONAL_HEADER64 = extern struct {
    Magic: win.USHORT,
    MajorLinkerVersion: win.UCHAR,
    MinorLinkerVersion: win.UCHAR,
    SizeOfCode: win.ULONG,
    SizeOfInitializedData: win.ULONG,
    SizeOfUninitializedData: win.ULONG,
    AddressOfEntryPoint: win.ULONG,
    BaseOfCode: win.ULONG,
    ImageBase: win.ULONGLONG,
    SectionAlignment: win.ULONG,
    FileAlignment: win.ULONG,
    MajorOperatingSystemVersion: win.USHORT,
    MinorOperatingSystemVersion: win.USHORT,
    MajorImageVersion: win.USHORT,
    MinorImageVersion: win.USHORT,
    MajorSubsystemVersion: win.USHORT,
    MinorSubsystemVersion: win.USHORT,
    Win32VersionValue: win.ULONG,
    SizeOfImage: win.ULONG,
    SizeOfHeaders: win.ULONG,
    CheckSum: win.ULONG,
    Subsystem: win.USHORT,
    DllCharacteristics: win.USHORT,
    SizeOfStackReserve: win.ULONGLONG,
    SizeOfStackCommit: win.ULONGLONG,
    SizeOfHeapReserve: win.ULONGLONG,
    SizeOfHeapCommit: win.ULONGLONG,
    LoaderFlags: win.ULONG,
    NumberOfRvaAndSizes: win.ULONG,
    DataDirectory: [16]_IMAGE_DATA_DIRECTORY,
};

pub const _IMAGE_NT_HEADERS64 = extern struct {
    Signature: win.ULONG,
    FileHeader: _IMAGE_FILE_HEADER,
    OptionalHeader: _IMAGE_OPTIONAL_HEADER64,
};

pub const _IMAGE_NT_HEADERS = extern struct {
    Signature: win.ULONG,
    FileHeader: _IMAGE_FILE_HEADER,
    OptionalHeader: _IMAGE_OPTIONAL_HEADER,
};

pub const SECTION_IMAGE_INFORMATION = extern struct {
    TransferAddress: ?win.PVOID,
    ZeroBits: win.ULONG,
    MaximumStackSize: win.SIZE_T,
    CommittedStackSize: win.SIZE_T,
    SubSystemType: win.ULONG,
    SubSystemMinorVersion: win.USHORT,
    SubSystemMajorVersion: win.USHORT,
    MajorOperatingSystemVersion: win.USHORT,
    MinorOperatingSystemVersion: win.USHORT,
    ImageCharacteristics: win.USHORT,
    DllCharacteristics: win.USHORT,
    Machine: win.USHORT,
    ImageContainsCode: win.BOOLEAN,
    ImageFlags: packed struct(u8) {
        ComPlusNativeReady: bool = false,
        ComPlusILOnly: bool = false,
        ImageDynamicallyRelocated: bool = false,
        ImageMappedFlat: bool = false,
        BaseBelow4gb: bool = false,
        ComPlusPrefer32bit: bool = false,
        Reserved: u2 = 0,
    },
    LoaderFlags: win.ULONG,
    ImageFileSize: win.ULONG,
    CheckSum: win.ULONG,
};

pub const SECTION_INFORMATION_CLASS = enum(c_int) {
    BasicInformation,
    ImageInformation,
    RelocationInformation,
    OriginalBaseInformation,
    InternalImageInformation,
    _,
};

pub const KnownDlls = enum {
    /// `\KnownDlls`
    native,
    /// `\KnownDlls32`
    wow64,
};

pub const KTHREAD_STATE = enum(c_int) {
    Initialized,
    Ready,
    Running,
    Standby,
    Terminated,
    Waiting,
    Transition,
    DeferredReady,
    GateWaitObsolete,
    WaitingForProcessInSwap,
    MaximumThreadState,
    _,
};

pub const KWAIT_REASON = enum(c_int) {
    Executive,
    FreePage,
    PageIn,
    PoolAllocation,
    DelayExecution,
    Suspended,
    UserRequest,
    WrExecutive,
    WrFreePage,
    WrPageIn,
    WrPoolAllocation,
    WrDelayExecution,
    WrSuspended,
    WrUserRequest,
    WrEventPair,
    WrQueue,
    WrLpcReceive,
    WrLpcReply,
    WrVirtualMemory,
    WrPageOut,
    WrRendezvous,
    WrKeyedEvent,
    WrTerminated,
    WrProcessInSwap,
    WrCpuRateControl,
    WrCalloutStack,
    WrKernel,
    WrResource,
    WrPushLock,
    WrMutex,
    WrQuantumEnd,
    WrDispatchInt,
    WrPreempted,
    WrYieldExecution,
    WrFastMutex,
    WrGuardedMutex,
    WrRundown,
    WrAlertByThreadId,
    WrDeferredPreempt,
    WrPhysicalFault,
    WrIoRing,
    WrMdlCache,
    WrRcu,
    MaximumWaitReason,
    _,
};

pub const SYSTEM_THREAD_INFORMATION = extern struct {
    KernelTime: win.LARGE_INTEGER,
    UserTime: win.LARGE_INTEGER,
    CreateTime: win.LARGE_INTEGER,
    WaitTime: win.ULONG,
    StartAddress: win.PVOID,
    ClientId: win.CLIENT_ID,
    Priority: win.KPRIORITY,
    BasePriority: win.KPRIORITY,
    ContextSwitches: win.ULONG,
    ThreadState: KTHREAD_STATE,
    WaitReason: KWAIT_REASON,
};

pub const SYSTEM_PROCESS_INFORMATION = extern struct {
    NextEntryOffset: win.ULONG,
    NumberOfThreads: win.ULONG,
    WorkingSetPrivateSize: win.ULONGLONG,
    HardFaultCount: win.ULONG,
    NumberOfThreadsHighWatermark: win.ULONG,
    CycleTime: win.ULONGLONG,
    CreateTime: win.LARGE_INTEGER,
    UserTime: win.LARGE_INTEGER,
    KernelTime: win.LARGE_INTEGER,
    ImageName: win.UNICODE_STRING,
    BasePriority: win.KPRIORITY,
    UniqueProcessId: win.HANDLE,
    InheritedFromUniqueProcessId: win.HANDLE,
    HandleCount: win.ULONG,
    SessionId: win.ULONG,
    UniqueProcessKey: win.ULONG_PTR,
    PeakVirtualSize: win.SIZE_T,
    VirtualSize: win.SIZE_T,
    PageFaultCount: win.ULONG,
    PeakWorkingSetSize: win.SIZE_T,
    WorkingSetSize: win.SIZE_T,
    QuotaPeakPagedPoolUsage: win.SIZE_T,
    QuotaPagedPoolUsage: win.SIZE_T,
    QuotaPeakNonPagedPoolUsage: win.SIZE_T,
    QuotaNonPagedPoolUsage: win.SIZE_T,
    PagefileUsage: win.SIZE_T,
    PeakPagefileUsage: win.SIZE_T,
    PrivatePageCount: win.SIZE_T,
    ReadOperationCount: win.LARGE_INTEGER,
    WriteOperationCount: win.LARGE_INTEGER,
    OtherOperationCount: win.LARGE_INTEGER,
    ReadTransferCount: win.LARGE_INTEGER,
    WriteTransferCount: win.LARGE_INTEGER,
    OtherTransferCount: win.LARGE_INTEGER,
    Threads: [1]SYSTEM_THREAD_INFORMATION,
};

pub extern "ntdll" fn NtOpenProcess(
    ProcessHandle: *win.HANDLE,
    DesiredAccess: win.ACCESS_MASK,
    ObjectAttributes: *const win.OBJECT.ATTRIBUTES,
    ClientId: ?*const win.CLIENT_ID,
) callconv(.winapi) win.NTSTATUS;

pub extern "ntdll" fn NtOpenDirectoryObject(
    DirectoryHandle: *win.HANDLE,
    DesiredAccess: win.ACCESS_MASK,
    ObjectAttributes: *const win.OBJECT.ATTRIBUTES,
) callconv(.winapi) win.NTSTATUS;

pub extern "ntdll" fn NtOpenSection(
    SectionHandle: *win.HANDLE,
    DesiredAccess: win.ACCESS_MASK,
    ObjectAttributes: *const win.OBJECT.ATTRIBUTES,
) callconv(.winapi) win.NTSTATUS;

pub extern "ntdll" fn NtQuerySection(
    SectionHandle: win.HANDLE,
    SectionInformationClass: SECTION_INFORMATION_CLASS,
    SectionInformation: *anyopaque,
    SectionInformationLength: win.SIZE_T,
    ReturnLength: ?*win.SIZE_T,
) callconv(.winapi) win.NTSTATUS;

pub extern "ntdll" fn NtAreMappedFilesTheSame(
    File1MappedAsAnImage: win.PVOID,
    File2MappedAsFile: win.PVOID,
) callconv(.winapi) win.NTSTATUS;

pub const PS_APC_ROUTINE = fn (
    ApcArgument1: ?win.PVOID,
    ApcArgument2: ?win.PVOID,
    ApcArgument3: ?win.PVOID,
) callconv(.winapi) void;

pub extern "ntdll" fn RtlQueueApcWow64Thread(
    ThreadHandle: win.HANDLE,
    ApcRoutine: *const PS_APC_ROUTINE,
    ApcArgument1: ?win.PVOID,
    ApcArgument2: ?win.PVOID,
    ApcArgument3: ?win.PVOID,
) callconv(.winapi) win.NTSTATUS;

pub extern "ntdll" fn NtTerminateThread(
    ThreadHandle: ?win.HANDLE,
    ExitStatus: win.NTSTATUS,
) callconv(.winapi) win.NTSTATUS;

const IMAGE_DOS_SIGNATURE = 0x5A4D;
const IMAGE_NT_SIGNATURE = 0x00004550;
const IMAGE_NT_OPTIONAL_HDR32_MAGIC = 0x10B;
const IMAGE_NT_OPTIONAL_HDR64_MAGIC = 0x20B;
const STATUS_DIRECTORY_NOT_SUPPORTED: win.NTSTATUS = @fromBackingInt(@intCast(0xC000047C));

const ExportTable = struct {
    base: [*]const u8,
    directory: *const _IMAGE_EXPORT_DIRECTORY,
    range: _IMAGE_DATA_DIRECTORY,
    function_rvas: [*]const win.ULONG,
    name_rvas: [*]const win.ULONG,
    name_ordinals: [*]const win.USHORT,
};

fn getExportTable(
    module_base: ?*const _IMAGE_DOS_HEADER,
    out: *ExportTable,
) win.NTSTATUS {
    const dos_header = module_base orelse return .INVALID_PARAMETER;
    if (dos_header.e_magic != IMAGE_DOS_SIGNATURE) return .INVALID_IMAGE_FORMAT;

    const base: [*]const u8 = @ptrCast(dos_header);
    const nt_offset = std.math.cast(usize, dos_header.e_lfanew) orelse return .INVALID_IMAGE_FORMAT;
    const nt_headers: *const _IMAGE_NT_HEADERS = @ptrCast(@alignCast(base + nt_offset));
    if (nt_headers.Signature != IMAGE_NT_SIGNATURE) return .INVALID_IMAGE_FORMAT;

    const export_directory: _IMAGE_DATA_DIRECTORY = switch (nt_headers.OptionalHeader.Magic) {
        IMAGE_NT_OPTIONAL_HDR32_MAGIC => nt_headers.OptionalHeader.DataDirectory[0],
        IMAGE_NT_OPTIONAL_HDR64_MAGIC => @as(*const _IMAGE_NT_HEADERS64, @ptrCast(@alignCast(nt_headers))).OptionalHeader.DataDirectory[0],
        else => return .INVALID_IMAGE_FORMAT,
    };
    if (export_directory.VirtualAddress == 0 or export_directory.Size == 0)
        return STATUS_DIRECTORY_NOT_SUPPORTED;

    const export_dir: *const _IMAGE_EXPORT_DIRECTORY = @ptrCast(@alignCast(base + export_directory.VirtualAddress));
    out.* = .{
        .base = base,
        .directory = export_dir,
        .range = export_directory,
        .function_rvas = @ptrCast(@alignCast(base + export_dir.AddressOfFunctions)),
        .name_rvas = @ptrCast(@alignCast(base + export_dir.AddressOfNames)),
        .name_ordinals = @ptrCast(@alignCast(base + export_dir.AddressOfNameOrdinals)),
    };
    return .SUCCESS;
}

fn isForwarder(table: *const ExportTable, function_rva: win.ULONG) bool {
    return function_rva >= table.range.VirtualAddress and
        function_rva - table.range.VirtualAddress < table.range.Size;
}

pub fn GetExport(
    module_base: ?*const _IMAGE_DOS_HEADER,
    target_hash: u32,
    out_address: *?win.PVOID,
    forwarder_name: ?[]u8,
) win.NTSTATUS {
    var table: ExportTable = undefined;
    switch (getExportTable(module_base, &table)) {
        .SUCCESS => {},
        else => |status| return status,
    }

    var name_index: usize = 0;
    var function_rva: win.ULONG = undefined;

    if (target_hash != 0) {
        while (name_index < table.directory.NumberOfNames) : (name_index += 1) {
            const name: [*:0]const u8 = @ptrCast(table.base + table.name_rvas[name_index]);
            if (std.hash.Fnv1a_32.hash(std.mem.span(name)) == target_hash) {
                function_rva = table.function_rvas[table.name_ordinals[name_index]];
                break;
            }
        } else return .NOT_FOUND;
    } else {
        if (table.directory.NumberOfFunctions == 0 or table.directory.Base != 0) return .NOT_FOUND;
        function_rva = table.function_rvas[0];
    }

    if (!isForwarder(&table, function_rva)) {
        out_address.* = @ptrFromInt(@intFromPtr(table.base) + function_rva);
        return .SUCCESS;
    }

    if (forwarder_name) |destination| {
        const name: [*:0]const u8 = @ptrCast(table.base + table.name_rvas[name_index]);
        _ = std.mem.copySentinelInclusive(u8, 0, destination, name);
    }
    return .INVALID_IMPORT_OF_NON_DLL;
}

pub fn GetExportOrdinal(
    module_base: ?*const _IMAGE_DOS_HEADER,
    ordinal: win.USHORT,
    out_address: *?win.PVOID,
) win.NTSTATUS {
    var table: ExportTable = undefined;
    switch (getExportTable(module_base, &table)) {
        .SUCCESS => {},
        else => |status| return status,
    }

    const ordinal_value: win.ULONG = ordinal;
    if (ordinal_value < table.directory.Base) return .NOT_FOUND;
    const index: usize = @intCast(ordinal_value - table.directory.Base);
    if (index >= table.directory.NumberOfFunctions) return .NOT_FOUND;

    const function_rva = table.function_rvas[index];
    if (isForwarder(&table, function_rva)) return .INVALID_IMPORT_OF_NON_DLL;

    out_address.* = @ptrFromInt(@intFromPtr(table.base) + function_rva);
    return .SUCCESS;
}

pub fn GetKnownDll(
    module_name: [:0]const win.WCHAR,
    directory: KnownDlls,
    out_base: *?*const _IMAGE_DOS_HEADER,
) win.NTSTATUS {
    out_base.* = null;

    var section_handle: win.HANDLE = undefined;
    switch (openKnownDllSection(module_name, directory, &section_handle)) {
        .SUCCESS => {},
        else => |status| return status,
    }
    defer switch (win.ntdll.NtClose(section_handle)) {
        .SUCCESS => {},
        else => {},
    };

    var base_address: ?win.PVOID = null;
    var view_size: win.SIZE_T = 0;
    switch (win.ntdll.NtMapViewOfSection(
        section_handle,
        win.current_process,
        @ptrCast(&base_address),
        null,
        0,
        null,
        &view_size,
        .Unmap,
        .{},
        .{ .EXECUTE_READ = true },
    )) {
        .SUCCESS, .IMAGE_NOT_AT_BASE, .IMAGE_MACHINE_TYPE_MISMATCH => {},
        else => |status| return status,
    }
    out_base.* = if (base_address) |base| @ptrCast(@alignCast(base)) else null;

    var section_information: SECTION_IMAGE_INFORMATION = undefined;
    switch (NtQuerySection(
        section_handle,
        .ImageInformation,
        @ptrCast(&section_information),
        @sizeOf(SECTION_IMAGE_INFORMATION),
        null,
    )) {
        .SUCCESS => {},
        else => |status| return status,
    }

    const transfer_address = section_information.TransferAddress orelse return .SUCCESS;
    const mapped_base = base_address orelse return .SUCCESS;

    const image: [*]const u8 = @ptrCast(mapped_base);
    const dos_header: *const _IMAGE_DOS_HEADER = @ptrCast(@alignCast(image));
    const nt_offset = std.math.cast(usize, dos_header.e_lfanew) orelse return .SUCCESS;
    const nt_headers: *const _IMAGE_NT_HEADERS = @ptrCast(@alignCast(image + nt_offset));
    const entry_point_rva = switch (nt_headers.OptionalHeader.Magic) {
        IMAGE_NT_OPTIONAL_HDR32_MAGIC => nt_headers.OptionalHeader.AddressOfEntryPoint,
        IMAGE_NT_OPTIONAL_HDR64_MAGIC => @as(*const _IMAGE_NT_HEADERS64, @ptrCast(@alignCast(nt_headers))).OptionalHeader.AddressOfEntryPoint,
        else => return .SUCCESS,
    };
    const transfer = @intFromPtr(transfer_address);
    if (transfer < entry_point_rva) return .SUCCESS;
    const candidate_base: win.PVOID = @ptrFromInt(transfer - entry_point_rva);
    if (candidate_base == mapped_base) return .SUCCESS;

    switch (NtAreMappedFilesTheSame(candidate_base, mapped_base)) {
        .SUCCESS => {
            switch (win.ntdll.NtUnmapViewOfSection(win.current_process, mapped_base)) {
                .SUCCESS => {},
                else => {},
            }
            out_base.* = @ptrCast(@alignCast(candidate_base));
        },
        else => {},
    }
    return .SUCCESS;
}

fn openKnownDllSection(
    module_name: [:0]const win.WCHAR,
    directory: KnownDlls,
    section_handle: *win.HANDLE,
) win.NTSTATUS {
    var directory_name = switch (directory) {
        .native => win.UNICODE_STRING.initZ(std.unicode.utf8ToUtf16LeStringLiteral("\\KnownDlls")),
        .wow64 => win.UNICODE_STRING.initZ(std.unicode.utf8ToUtf16LeStringLiteral("\\KnownDlls32")),
    };
    const directory_attributes: win.OBJECT.ATTRIBUTES = .{
        .ObjectName = &directory_name,
        .Attributes = .{ .CASE_INSENSITIVE = true },
    };

    var directory_handle: win.HANDLE = undefined;
    switch (NtOpenDirectoryObject(
        &directory_handle,
        .{ .SPECIFIC = .{ .DIRECTORY = .{
            .QUERY = true,
            .TRAVERSE = true,
        } } },
        &directory_attributes,
    )) {
        .SUCCESS => {},
        else => |status| return status,
    }
    defer switch (win.ntdll.NtClose(directory_handle)) {
        .SUCCESS => {},
        else => {},
    };

    var section_name = win.UNICODE_STRING.initZ(module_name);
    const section_attributes: win.OBJECT.ATTRIBUTES = .{
        .RootDirectory = directory_handle,
        .ObjectName = &section_name,
        .Attributes = .{ .CASE_INSENSITIVE = true },
    };

    switch (NtOpenSection(
        section_handle,
        .{ .SPECIFIC = .{ .SECTION = .{
            .QUERY = true,
            .MAP_WRITE = true,
            .MAP_READ = true,
            .MAP_EXECUTE = true,
        } } },
        &section_attributes,
    )) {
        .SUCCESS => {},
        else => |status| return status,
    }
    return .SUCCESS;
}

const THREAD_ALL_ACCESS: win.ACCESS_MASK = win.ACCESS_MASK.Specific.Thread.ALL_ACCESS;
const THREAD_STACK_SIZE: win.THREAD.StackSize = @fromBackingInt(@intCast(0x10000));
const THREAD_MAXIMUM_STACK_SIZE: win.THREAD.StackSize = @fromBackingInt(@intCast(0x100000));
const THREAD_WAIT_TIMEOUT: win.LARGE_INTEGER = -300_000_000;
const THREAD_TIMEOUT_EXIT_STATUS: win.NTSTATUS = @fromBackingInt(@intCast(128));
const RTL_EXIT_USER_THREAD_HASH: u32 = std.hash.Fnv1a_32.hash("RtlExitUserThread");
const PS_ATTRIBUTE_CLIENT_ID: win.PS.ATTRIBUTE.Type = @fromBackingInt(@intCast(
    win.PS.ATTRIBUTE.Type.construct(.ClientId, true, false, false),
));

pub fn CreateApcThread(
    process_handle: win.HANDLE,
    is_wow64: bool,
    apc_routine: *const PS_APC_ROUTINE,
    target_function: ?win.PVOID,
    system_argument1: ?win.PVOID,
    system_argument2: ?win.PVOID,
    out_status: *win.NTSTATUS,
) win.NTSTATUS {
    out_status.* = .SUCCESS;

    const known_dlls: KnownDlls = if (is_wow64) .wow64 else .native;
    var ntdll_base: ?*const _IMAGE_DOS_HEADER = null;
    switch (GetKnownDll(
        std.unicode.utf8ToUtf16LeStringLiteral("ntdll.dll"),
        known_dlls,
        &ntdll_base,
    )) {
        .SUCCESS => {},
        else => |status| {
            out_status.* = status;
            return status;
        },
    }
    const module_base = ntdll_base orelse {
        out_status.* = .DLL_NOT_FOUND;
        return .DLL_NOT_FOUND;
    };

    var rtl_exit_user_thread: ?win.PVOID = null;
    switch (GetExport(module_base, RTL_EXIT_USER_THREAD_HASH, &rtl_exit_user_thread, null)) {
        .SUCCESS => {},
        else => |status| {
            out_status.* = status;
            return status;
        },
    }
    const exit_routine_address = rtl_exit_user_thread orelse {
        out_status.* = .PROCEDURE_NOT_FOUND;
        return .PROCEDURE_NOT_FOUND;
    };
    const start_routine: *const win.USER_THREAD_START_ROUTINE = @ptrCast(exit_routine_address);

    var client_id = win.CLIENT_ID{
        .UniqueProcess = null,
        .UniqueThread = null,
    };
    var attribute_list: win.PS.ATTRIBUTE.LIST = .{
        .TotalLength = @sizeOf(win.PS.ATTRIBUTE.LIST),
        .Attributes = .{.{
            .Attribute = PS_ATTRIBUTE_CLIENT_ID,
            .Size = @sizeOf(win.CLIENT_ID),
            .u = .{ .ValuePtr = @ptrCast(&client_id) },
            .ReturnLength = null,
        }},
    };
    const object_attributes: win.OBJECT.ATTRIBUTES = .{
        .ObjectName = null,
        .Attributes = .{ .CASE_INSENSITIVE = false },
    };

    var thread_handle: win.HANDLE = undefined;
    const create_status = win.ntdll.NtCreateThreadEx(
        &thread_handle,
        THREAD_ALL_ACCESS,
        &object_attributes,
        process_handle,
        start_routine,
        null,
        .{
            .CREATE_SUSPENDED = true,
            .SKIP_THREAD_ATTACH = true,
            .HIDE_FROM_DEBUGGER = true,
        },
        0,
        THREAD_STACK_SIZE,
        THREAD_MAXIMUM_STACK_SIZE,
        &attribute_list,
    );
    out_status.* = create_status;
    switch (create_status) {
        .SUCCESS => {},
        else => |status| return status,
    }
    defer switch (win.ntdll.NtClose(thread_handle)) {
        .SUCCESS => {},
        else => {},
    };

    const apc_status = if (is_wow64) RtlQueueApcWow64Thread(
        thread_handle,
        apc_routine,
        target_function,
        system_argument1,
        system_argument2,
    ) else win.ntdll.NtQueueApcThread(
        thread_handle,
        @ptrCast(apc_routine),
        target_function,
        system_argument1,
        system_argument2,
    );
    out_status.* = apc_status;
    switch (apc_status) {
        .SUCCESS => {},
        else => |status| {
            _ = NtTerminateThread(thread_handle, .SUCCESS);
            return status;
        },
    }

    switch (win.ntdll.NtResumeThread(thread_handle, null)) {
        .SUCCESS => {},
        else => |status| {
            out_status.* = status;
            _ = NtTerminateThread(thread_handle, .SUCCESS);
            return status;
        },
    }

    const timeout: win.LARGE_INTEGER = THREAD_WAIT_TIMEOUT;
    switch (win.ntdll.NtWaitForSingleObject(thread_handle, .FALSE, &timeout)) {
        .SUCCESS => {
            out_status.* = .SUCCESS;
            return .SUCCESS;
        },
        .TIMEOUT => {
            out_status.* = .TIMEOUT;
            return NtTerminateThread(thread_handle, THREAD_TIMEOUT_EXIT_STATUS);
        },
        else => |status| {
            out_status.* = status;
            return status;
        },
    }
}
