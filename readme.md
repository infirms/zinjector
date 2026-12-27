# zinjector

![Zig](https://img.shields.io/badge/Zig-F7A41D?style=for-the-badge&logo=zig&logoColor=white)
![Windows](https://img.shields.io/badge/Windows-0078D4?style=for-the-badge)
![Wine](https://img.shields.io/badge/Wine-800000?style=for-the-badge&logo=wine&logoColor=white)

**zinjector** is a DLL injector written in Zig for Windows and Wine.
It utilizes shared memory and Asynchronous Procedure Calls (APCs) and
ultimately relies on `LoadLibraryW` for DLL loading, with support for
both native x64 and WoW64 environments.
## Usage

```text
zinjector <dllname> <process_name>
zinjector <dllname> -pid <pid>
zinjector -help
```

### Arguments

| Argument | Description |
| :--- | :--- |
| `<dllname>` | DLL file name or path. The `.dll` extension is appended if omitted. |
| `<process_name>` | Target process name. The `.exe` extension is appended if omitted. |

### Options

| Option | Description |
| :--- | :--- |
| `-pid <pid>` | Specify the target process ID instead of its name. |
| `-help`, `--help`, `-h` | Display the help message. |

### Examples

For use with processes you own or are authorized to test.

```shell
zinjector dllname process_name
zinjector dllname -pid 1337
zinjector C:/path/dllname.dll notepad.exe
```
