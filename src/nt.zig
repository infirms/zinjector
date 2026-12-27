const std = @import("std");

pub const _IMAGE_DOS_HEADER = extern struct {
    e_magic: std.os.windows.USHORT,
    e_cblp: std.os.windows.USHORT,
    e_cp: std.os.windows.USHORT,
    e_crlc: std.os.windows.USHORT,
    e_cparhdr: std.os.windows.USHORT,
    e_minalloc: std.os.windows.USHORT,
    e_maxalloc: std.os.windows.USHORT,
    e_ss: std.os.windows.USHORT,
    e_sp: std.os.windows.USHORT,
    e_csum: std.os.windows.USHORT,
    e_ip: std.os.windows.USHORT,
    e_cs: std.os.windows.USHORT,
    e_lfarlc: std.os.windows.USHORT,
    e_ovno: std.os.windows.USHORT,
    e_res: [4]std.os.windows.USHORT,
    e_oemid: std.os.windows.USHORT,
    e_oeminfo: std.os.windows.USHORT,
    e_res2: [10]std.os.windows.USHORT,
    e_lfanew: std.os.windows.LONG,
};

pub const _IMAGE_DATA_DIRECTORY = extern struct {
    VirtualAddress: std.os.windows.ULONG,
    Size: std.os.windows.ULONG,
};

pub const _IMAGE_EXPORT_DIRECTORY = extern struct {
    Characteristics: std.os.windows.ULONG,
    TimeDateStamp: std.os.windows.ULONG,
    MajorVersion: std.os.windows.USHORT,
    MinorVersion: std.os.windows.USHORT,
    Name: std.os.windows.ULONG,
    Base: std.os.windows.ULONG,
    NumberOfFunctions: std.os.windows.ULONG,
    NumberOfNames: std.os.windows.ULONG,
    AddressOfFunctions: std.os.windows.ULONG,
    AddressOfNames: std.os.windows.ULONG,
    AddressOfNameOrdinals: std.os.windows.ULONG,
};

pub const _IMAGE_FILE_HEADER = extern struct {
    Machine: std.os.windows.USHORT,
    NumberOfSections: std.os.windows.USHORT,
    TimeDateStamp: std.os.windows.ULONG,
    PointerToSymbolTable: std.os.windows.ULONG,
    NumberOfSymbols: std.os.windows.ULONG,
    SizeOfOptionalHeader: std.os.windows.USHORT,
    Characteristics: std.os.windows.USHORT,
};

pub const _IMAGE_OPTIONAL_HEADER = extern struct {
    Magic: std.os.windows.USHORT,
    MajorLinkerVersion: std.os.windows.UCHAR,
    MinorLinkerVersion: std.os.windows.UCHAR,
    SizeOfCode: std.os.windows.ULONG,
    SizeOfInitializedData: std.os.windows.ULONG,
    SizeOfUninitializedData: std.os.windows.ULONG,
    AddressOfEntryPoint: std.os.windows.ULONG,
    BaseOfCode: std.os.windows.ULONG,
    BaseOfData: std.os.windows.ULONG,
    ImageBase: std.os.windows.ULONG,
    SectionAlignment: std.os.windows.ULONG,
    FileAlignment: std.os.windows.ULONG,
    MajorOperatingSystemVersion: std.os.windows.USHORT,
    MinorOperatingSystemVersion: std.os.windows.USHORT,
    MajorImageVersion: std.os.windows.USHORT,
    MinorImageVersion: std.os.windows.USHORT,
    MajorSubsystemVersion: std.os.windows.USHORT,
    MinorSubsystemVersion: std.os.windows.USHORT,
    Win32VersionValue: std.os.windows.ULONG,
    SizeOfImage: std.os.windows.ULONG,
    SizeOfHeaders: std.os.windows.ULONG,
    CheckSum: std.os.windows.ULONG,
    Subsystem: std.os.windows.USHORT,
    DllCharacteristics: std.os.windows.USHORT,
    SizeOfStackReserve: std.os.windows.ULONG,
    SizeOfStackCommit: std.os.windows.ULONG,
    SizeOfHeapReserve: std.os.windows.ULONG,
    SizeOfHeapCommit: std.os.windows.ULONG,
    LoaderFlags: std.os.windows.ULONG,
    NumberOfRvaAndSizes: std.os.windows.ULONG,
    DataDirectory: [16]_IMAGE_DATA_DIRECTORY,
};

pub const _IMAGE_OPTIONAL_HEADER64 = extern struct {
    Magic: std.os.windows.USHORT,
    MajorLinkerVersion: std.os.windows.UCHAR,
    MinorLinkerVersion: std.os.windows.UCHAR,
    SizeOfCode: std.os.windows.ULONG,
    SizeOfInitializedData: std.os.windows.ULONG,
    SizeOfUninitializedData: std.os.windows.ULONG,
    AddressOfEntryPoint: std.os.windows.ULONG,
    BaseOfCode: std.os.windows.ULONG,
    ImageBase: std.os.windows.ULONGLONG,
    SectionAlignment: std.os.windows.ULONG,
    FileAlignment: std.os.windows.ULONG,
    MajorOperatingSystemVersion: std.os.windows.USHORT,
    MinorOperatingSystemVersion: std.os.windows.USHORT,
    MajorImageVersion: std.os.windows.USHORT,
    MinorImageVersion: std.os.windows.USHORT,
    MajorSubsystemVersion: std.os.windows.USHORT,
    MinorSubsystemVersion: std.os.windows.USHORT,
    Win32VersionValue: std.os.windows.ULONG,
    SizeOfImage: std.os.windows.ULONG,
    SizeOfHeaders: std.os.windows.ULONG,
    CheckSum: std.os.windows.ULONG,
    Subsystem: std.os.windows.USHORT,
    DllCharacteristics: std.os.windows.USHORT,
    SizeOfStackReserve: std.os.windows.ULONGLONG,
    SizeOfStackCommit: std.os.windows.ULONGLONG,
    SizeOfHeapReserve: std.os.windows.ULONGLONG,
    SizeOfHeapCommit: std.os.windows.ULONGLONG,
    LoaderFlags: std.os.windows.ULONG,
    NumberOfRvaAndSizes: std.os.windows.ULONG,
    DataDirectory: [16]_IMAGE_DATA_DIRECTORY,
};

pub const _IMAGE_NT_HEADERS64 = extern struct {
    Signature: std.os.windows.ULONG,
    FileHeader: _IMAGE_FILE_HEADER,
    OptionalHeader: _IMAGE_OPTIONAL_HEADER64,
};

pub const _IMAGE_NT_HEADERS = extern struct {
    Signature: std.os.windows.ULONG,
    FileHeader: _IMAGE_FILE_HEADER,
    OptionalHeader: _IMAGE_OPTIONAL_HEADER,
};

pub const SECTION_IMAGE_INFORMATION = extern struct {
    TransferAddress: ?std.os.windows.PVOID,
    ZeroBits: std.os.windows.ULONG,
    MaximumStackSize: std.os.windows.SIZE_T,
    CommittedStackSize: std.os.windows.SIZE_T,
    SubSystemType: std.os.windows.ULONG,
    SubSystemMinorVersion: std.os.windows.USHORT,
    SubSystemMajorVersion: std.os.windows.USHORT,
    MajorOperatingSystemVersion: std.os.windows.USHORT,
    MinorOperatingSystemVersion: std.os.windows.USHORT,
    ImageCharacteristics: std.os.windows.USHORT,
    DllCharacteristics: std.os.windows.USHORT,
    Machine: std.os.windows.USHORT,
    ImageContainsCode: std.os.windows.BOOLEAN,
    ImageFlags: packed struct(u8) {
        ComPlusNativeReady: bool = false,
        ComPlusILOnly: bool = false,
        ImageDynamicallyRelocated: bool = false,
        ImageMappedFlat: bool = false,
        BaseBelow4gb: bool = false,
        ComPlusPrefer32bit: bool = false,
        Reserved: u2 = 0,
    },
    LoaderFlags: std.os.windows.ULONG,
    ImageFileSize: std.os.windows.ULONG,
    CheckSum: std.os.windows.ULONG,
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
    KernelTime: std.os.windows.LARGE_INTEGER,
    UserTime: std.os.windows.LARGE_INTEGER,
    CreateTime: std.os.windows.LARGE_INTEGER,
    WaitTime: std.os.windows.ULONG,
    StartAddress: std.os.windows.PVOID,
    ClientId: std.os.windows.CLIENT_ID,
    Priority: std.os.windows.KPRIORITY,
    BasePriority: std.os.windows.KPRIORITY,
    ContextSwitches: std.os.windows.ULONG,
    ThreadState: KTHREAD_STATE,
    WaitReason: KWAIT_REASON,
};

pub const SYSTEM_PROCESS_INFORMATION = extern struct {
    NextEntryOffset: std.os.windows.ULONG,
    NumberOfThreads: std.os.windows.ULONG,
    WorkingSetPrivateSize: std.os.windows.ULONGLONG,
    HardFaultCount: std.os.windows.ULONG,
    NumberOfThreadsHighWatermark: std.os.windows.ULONG,
    CycleTime: std.os.windows.ULONGLONG,
    CreateTime: std.os.windows.LARGE_INTEGER,
    UserTime: std.os.windows.LARGE_INTEGER,
    KernelTime: std.os.windows.LARGE_INTEGER,
    ImageName: std.os.windows.UNICODE_STRING,
    BasePriority: std.os.windows.KPRIORITY,
    UniqueProcessId: std.os.windows.HANDLE,
    InheritedFromUniqueProcessId: std.os.windows.HANDLE,
    HandleCount: std.os.windows.ULONG,
    SessionId: std.os.windows.ULONG,
    UniqueProcessKey: std.os.windows.ULONG_PTR,
    PeakVirtualSize: std.os.windows.SIZE_T,
    VirtualSize: std.os.windows.SIZE_T,
    PageFaultCount: std.os.windows.ULONG,
    PeakWorkingSetSize: std.os.windows.SIZE_T,
    WorkingSetSize: std.os.windows.SIZE_T,
    QuotaPeakPagedPoolUsage: std.os.windows.SIZE_T,
    QuotaPagedPoolUsage: std.os.windows.SIZE_T,
    QuotaPeakNonPagedPoolUsage: std.os.windows.SIZE_T,
    QuotaNonPagedPoolUsage: std.os.windows.SIZE_T,
    PagefileUsage: std.os.windows.SIZE_T,
    PeakPagefileUsage: std.os.windows.SIZE_T,
    PrivatePageCount: std.os.windows.SIZE_T,
    ReadOperationCount: std.os.windows.LARGE_INTEGER,
    WriteOperationCount: std.os.windows.LARGE_INTEGER,
    OtherOperationCount: std.os.windows.LARGE_INTEGER,
    ReadTransferCount: std.os.windows.LARGE_INTEGER,
    WriteTransferCount: std.os.windows.LARGE_INTEGER,
    OtherTransferCount: std.os.windows.LARGE_INTEGER,
    Threads: [1]SYSTEM_THREAD_INFORMATION,
};

pub extern "ntdll" fn NtOpenProcess(
    ProcessHandle: *std.os.windows.HANDLE,
    DesiredAccess: std.os.windows.ACCESS_MASK,
    ObjectAttributes: *const std.os.windows.OBJECT.ATTRIBUTES,
    ClientId: ?*const std.os.windows.CLIENT_ID,
) callconv(.winapi) std.os.windows.NTSTATUS;

pub extern "ntdll" fn NtOpenDirectoryObject(
    DirectoryHandle: *std.os.windows.HANDLE,
    DesiredAccess: std.os.windows.ACCESS_MASK,
    ObjectAttributes: *const std.os.windows.OBJECT.ATTRIBUTES,
) callconv(.winapi) std.os.windows.NTSTATUS;

pub extern "ntdll" fn NtOpenSection(
    SectionHandle: *std.os.windows.HANDLE,
    DesiredAccess: std.os.windows.ACCESS_MASK,
    ObjectAttributes: *const std.os.windows.OBJECT.ATTRIBUTES,
) callconv(.winapi) std.os.windows.NTSTATUS;

pub extern "ntdll" fn NtQuerySection(
    SectionHandle: std.os.windows.HANDLE,
    SectionInformationClass: SECTION_INFORMATION_CLASS,
    SectionInformation: *anyopaque,
    SectionInformationLength: std.os.windows.SIZE_T,
    ReturnLength: ?*std.os.windows.SIZE_T,
) callconv(.winapi) std.os.windows.NTSTATUS;

pub extern "ntdll" fn NtAreMappedFilesTheSame(
    File1MappedAsAnImage: std.os.windows.PVOID,
    File2MappedAsFile: std.os.windows.PVOID,
) callconv(.winapi) std.os.windows.NTSTATUS;

pub const PS_APC_ROUTINE = fn (
    ApcArgument1: ?std.os.windows.PVOID,
    ApcArgument2: ?std.os.windows.PVOID,
    ApcArgument3: ?std.os.windows.PVOID,
) callconv(.winapi) void;

pub extern "ntdll" fn RtlQueueApcWow64Thread(
    ThreadHandle: std.os.windows.HANDLE,
    ApcRoutine: *const PS_APC_ROUTINE,
    ApcArgument1: ?std.os.windows.PVOID,
    ApcArgument2: ?std.os.windows.PVOID,
    ApcArgument3: ?std.os.windows.PVOID,
) callconv(.winapi) std.os.windows.NTSTATUS;

pub extern "ntdll" fn NtTerminateThread(
    ThreadHandle: ?std.os.windows.HANDLE,
    ExitStatus: std.os.windows.NTSTATUS,
) callconv(.winapi) std.os.windows.NTSTATUS;

const IMAGE_DOS_SIGNATURE = 0x5A4D;
const IMAGE_NT_SIGNATURE = 0x00004550;
const IMAGE_NT_OPTIONAL_HDR32_MAGIC = 0x10B;
const IMAGE_NT_OPTIONAL_HDR64_MAGIC = 0x20B;
const STATUS_DIRECTORY_NOT_SUPPORTED: std.os.windows.NTSTATUS = @fromBackingInt(@intCast(0xC000047C));

const ExportTable = struct {
    base: [*]const u8,
    directory: *const _IMAGE_EXPORT_DIRECTORY,
    range: _IMAGE_DATA_DIRECTORY,
    function_rvas: [*]const std.os.windows.ULONG,
    name_rvas: [*]const std.os.windows.ULONG,
    name_ordinals: [*]const std.os.windows.USHORT,
};

fn getExportTable(
    module_base: ?*const _IMAGE_DOS_HEADER,
    out: *ExportTable,
) std.os.windows.NTSTATUS {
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

fn isForwarder(table: *const ExportTable, function_rva: std.os.windows.ULONG) bool {
    return function_rva >= table.range.VirtualAddress and
        function_rva - table.range.VirtualAddress < table.range.Size;
}

pub fn GetExport(
    module_base: ?*const _IMAGE_DOS_HEADER,
    target_hash: u32,
    out_address: *?std.os.windows.PVOID,
    forwarder_name: ?[]u8,
) std.os.windows.NTSTATUS {
    var table: ExportTable = undefined;
    switch (getExportTable(module_base, &table)) {
        .SUCCESS => {},
        else => |status| return status,
    }

    var name_index: usize = 0;
    var function_rva: std.os.windows.ULONG = undefined;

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
    ordinal: std.os.windows.USHORT,
    out_address: *?std.os.windows.PVOID,
) std.os.windows.NTSTATUS {
    var table: ExportTable = undefined;
    switch (getExportTable(module_base, &table)) {
        .SUCCESS => {},
        else => |status| return status,
    }

    const ordinal_value: std.os.windows.ULONG = ordinal;
    if (ordinal_value < table.directory.Base) return .NOT_FOUND;
    const index: usize = @intCast(ordinal_value - table.directory.Base);
    if (index >= table.directory.NumberOfFunctions) return .NOT_FOUND;

    const function_rva = table.function_rvas[index];
    if (isForwarder(&table, function_rva)) return .INVALID_IMPORT_OF_NON_DLL;

    out_address.* = @ptrFromInt(@intFromPtr(table.base) + function_rva);
    return .SUCCESS;
}

pub fn GetKnownDll(
    module_name: [:0]const std.os.windows.WCHAR,
    directory: KnownDlls,
    out_base: *?*const _IMAGE_DOS_HEADER,
) std.os.windows.NTSTATUS {
    out_base.* = null;

    var section_handle: std.os.windows.HANDLE = undefined;
    switch (openKnownDllSection(module_name, directory, &section_handle)) {
        .SUCCESS => {},
        else => |status| return status,
    }
    defer switch (std.os.windows.ntdll.NtClose(section_handle)) {
        .SUCCESS => {},
        else => {},
    };

    var base_address: ?std.os.windows.PVOID = null;
    var view_size: std.os.windows.SIZE_T = 0;
    switch (std.os.windows.ntdll.NtMapViewOfSection(
        section_handle,
        std.os.windows.current_process,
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
    const candidate_base: std.os.windows.PVOID = @ptrFromInt(transfer - entry_point_rva);
    if (candidate_base == mapped_base) return .SUCCESS;

    switch (NtAreMappedFilesTheSame(candidate_base, mapped_base)) {
        .SUCCESS => {
            switch (std.os.windows.ntdll.NtUnmapViewOfSection(std.os.windows.current_process, mapped_base)) {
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
    module_name: [:0]const std.os.windows.WCHAR,
    directory: KnownDlls,
    section_handle: *std.os.windows.HANDLE,
) std.os.windows.NTSTATUS {
    var directory_name = switch (directory) {
        .native => std.os.windows.UNICODE_STRING.initZ(std.unicode.utf8ToUtf16LeStringLiteral("\\KnownDlls")),
        .wow64 => std.os.windows.UNICODE_STRING.initZ(std.unicode.utf8ToUtf16LeStringLiteral("\\KnownDlls32")),
    };
    const directory_attributes: std.os.windows.OBJECT.ATTRIBUTES = .{
        .ObjectName = &directory_name,
        .Attributes = .{ .CASE_INSENSITIVE = true },
    };

    var directory_handle: std.os.windows.HANDLE = undefined;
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
    defer switch (std.os.windows.ntdll.NtClose(directory_handle)) {
        .SUCCESS => {},
        else => {},
    };

    var section_name = std.os.windows.UNICODE_STRING.initZ(module_name);
    const section_attributes: std.os.windows.OBJECT.ATTRIBUTES = .{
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

const THREAD_ALL_ACCESS: std.os.windows.ACCESS_MASK = std.os.windows.ACCESS_MASK.Specific.Thread.ALL_ACCESS;
const THREAD_STACK_SIZE: std.os.windows.THREAD.StackSize = @fromBackingInt(@intCast(0x10000));
const THREAD_MAXIMUM_STACK_SIZE: std.os.windows.THREAD.StackSize = @fromBackingInt(@intCast(0x100000));
const THREAD_WAIT_TIMEOUT: std.os.windows.LARGE_INTEGER = -300_000_000;
const THREAD_TIMEOUT_EXIT_STATUS: std.os.windows.NTSTATUS = @fromBackingInt(@intCast(128));
const RTL_EXIT_USER_THREAD_HASH: u32 = std.hash.Fnv1a_32.hash("RtlExitUserThread");
const PS_ATTRIBUTE_CLIENT_ID: std.os.windows.PS.ATTRIBUTE.Type = @fromBackingInt(@intCast(
    std.os.windows.PS.ATTRIBUTE.Type.construct(.ClientId, true, false, false),
));

pub fn CreateApcThread(
    process_handle: std.os.windows.HANDLE,
    is_wow64: bool,
    apc_routine: *const PS_APC_ROUTINE,
    target_function: ?std.os.windows.PVOID,
    system_argument1: ?std.os.windows.PVOID,
    system_argument2: ?std.os.windows.PVOID,
    out_status: *std.os.windows.NTSTATUS,
) std.os.windows.NTSTATUS {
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

    var rtl_exit_user_thread: ?std.os.windows.PVOID = null;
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
    const start_routine: *const std.os.windows.USER_THREAD_START_ROUTINE = @ptrCast(exit_routine_address);

    var client_id = std.os.windows.CLIENT_ID{
        .UniqueProcess = null,
        .UniqueThread = null,
    };
    var attribute_list: std.os.windows.PS.ATTRIBUTE.LIST = .{
        .TotalLength = @sizeOf(std.os.windows.PS.ATTRIBUTE.LIST),
        .Attributes = .{.{
            .Attribute = PS_ATTRIBUTE_CLIENT_ID,
            .Size = @sizeOf(std.os.windows.CLIENT_ID),
            .u = .{ .ValuePtr = @ptrCast(&client_id) },
            .ReturnLength = null,
        }},
    };
    const object_attributes: std.os.windows.OBJECT.ATTRIBUTES = .{
        .ObjectName = null,
        .Attributes = .{ .CASE_INSENSITIVE = false },
    };

    var thread_handle: std.os.windows.HANDLE = undefined;
    const create_status = std.os.windows.ntdll.NtCreateThreadEx(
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
    defer switch (std.os.windows.ntdll.NtClose(thread_handle)) {
        .SUCCESS => {},
        else => {},
    };

    const apc_status = if (is_wow64) RtlQueueApcWow64Thread(
        thread_handle,
        apc_routine,
        target_function,
        system_argument1,
        system_argument2,
    ) else std.os.windows.ntdll.NtQueueApcThread(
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

    switch (std.os.windows.ntdll.NtResumeThread(thread_handle, null)) {
        .SUCCESS => {},
        else => |status| {
            out_status.* = status;
            _ = NtTerminateThread(thread_handle, .SUCCESS);
            return status;
        },
    }

    const timeout: std.os.windows.LARGE_INTEGER = THREAD_WAIT_TIMEOUT;
    switch (std.os.windows.ntdll.NtWaitForSingleObject(thread_handle, .FALSE, &timeout)) {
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
