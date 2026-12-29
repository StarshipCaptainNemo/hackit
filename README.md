# HACKIT - A BASIC CODING DUDE'S EDITOR

HACKIT is a compact, keyboard- and mouse-driven text editor for the Windows
console. It is written in FreeBASIC and designed primarily for BASIC source
code, while also supporting a useful collection of text and web formats.

The editor combines a deliberately traditional console interface with modern
editing conveniences such as multiple buffers, undo and redo, block
selections, live Find and Replace, clipboard support, file completion, and
include-aware definition lookup and identifier completion. Source files can be
compiled and executed directly from the editor, while the live compiler output
is retained in a reusable log and provides navigable links to reported source
lines.

![HACKIT editor screenshot](demo_screenshot.png)

## Highlights

- Multiple open buffers with cycling and a searchable buffer list
- Linear selections and rectangular block editing across multiple rows
- Mouse selection, multi-click selection, wheel scrolling, and scrollbar drag
- Undo and redo with grouped typing history
- Live Find and Replace with partial-text and whole-word modes
- ONE, RNG, and ALL replacement scopes
- Case-sensitive and case-insensitive matching
- Interactive file browser with automatic, live-filtered completion
- Single-line clipboard editing in Find, Replace, and prompt fields
- Definition lookup through FreeBASIC source files and nested includes
- Cached FreeBASIC syntax highlighting for `.bas` and `.bi` buffers
- Bracket-pair validation with active-pair and missing-pair colors
- Identifier and member completion, including nested `WITH` contexts
- Automatic closing statements and indentation for block openers
- Integrated RUN, LOG, LOGX, and BUILD commands with live verbose compiler output
- Reusable read-only Execution Log with colored, clickable diagnostics and include tree
- UTF-8, UTF-16, and UTF-32 byte-order-mark detection
- Insert and overwrite modes
- Configurable console colors and editor symbols
- Built-in read-only manual, changelog, and license views

## Requirements

HACKIT currently targets **64-bit Windows** and uses the Windows console API.

To build it from source, install:

- [FreeBASIC](https://www.freebasic.net/) with the 64-bit compiler
- PowerShell

The supplied build script currently expects the compiler at:

```text
D:\Coding\Tools\FreeBASIC\fbc64.exe
```

If FreeBASIC is installed elsewhere, change that path in `buildit.ps1`.

## Quick start

### Using a release

Download the Windows x64 release ZIP and keep these files together:

```text
hackit.exe
hackit-help.txt
changelog.md
README.md
LICENSE.TXT
```

The local identifier cache is created beside the executable after you use
`Ctrl+Shift+I` for a buffer with includes.

Start the editor:

```powershell
.\hackit.exe
```

Open one or more files directly:

```powershell
.\hackit.exe example.bas windows.bi notes.txt
```

The startup files are opened as separate buffers. Startup paths may use `\` or
`/` as separator. A file that is not a readable text file shows an error in the
status bar that any key acknowledges. Use `Ctrl+Tab` to cycle
through them or `Ctrl+B` to select one from the buffer list.

### Building from source

Open PowerShell in the project directory and run:

```powershell
New-Item -ItemType Directory -Force build | Out-Null
.\buildit.ps1
```

The resulting files are placed in `build\`:

```text
build\hackit.exe
build\hackit-help.txt
build\changelog.md
build\README.md
build\LICENSE.TXT
```

The build script generates `snapshotid.bi` before compilation and embeds the
next available daily build identifier in the executable. When no legacy build
index is available, it reuses an author suffix from the existing build or the
latest author-tagged build archive. If neither contains one, it asks for an
identifiable author name and creates an ID such as
`20260906-1-authorname`.

When the existing build is exactly one daily index ahead of the latest source
checkpoint, repeated runs rebuild it in place with the same build ID. After a
matching source checkpoint exists, the next run packages that build as
`build\archive\hackit-<build-id>-windows-x64.zip`, removes its loose runtime
files, and advances to the next build ID. Without a source checkpoint, each
run retains the previous behavior of archiving the existing build and creating
a new ID.

The script invokes:

```text
D:\Coding\Tools\FreeBASIC\fbc64.exe
```

Edit the compiler path in `buildit.ps1` when FreeBASIC is installed elsewhere.
Run the script from the project directory so the source, generated identifier,
manual, changelog, license, and output directory resolve together.

The author suffix keeps independently produced executables distinguishable
from original HACKIT builds. Changes to the source code must also be annotated
with an identifiable author name so modifications remain attributable.

## Command-line options

| Command | Description |
| --- | --- |
| `hackit.exe [file ...]` | Open one or more files, or start with an empty UTF-8 buffer |
| `hackit.exe --readonly file ...` | Open the files in read-only buffers (viewer mode, e.g. Midnight Commander `VIEWER`) |
| `hackit.exe --help` | Open the complete manual inside HACKIT |
| `hackit.exe --version` | Print the program and build identifier |
| `hackit.exe --changelog` | Open the installed changelog inside HACKIT |
| `hackit.exe --license` | Open the installed GPL license inside HACKIT |

The help aliases `-h`, `-?`, `/h`, and `/?` are also accepted.

## Essential controls

| Keys | Action |
| --- | --- |
| `F1` | Open the built-in manual |
| `F10` | Toggle the Execution Log |
| `Ctrl+N` | Create a new buffer |
| `Ctrl+O` | Open a file in a new buffer |
| `Ctrl+Shift+O` | Replace the current buffer with another file |
| `Ctrl+S` | Save the current buffer |
| `Ctrl+Shift+S` | Save all buffers |
| `Ctrl+E` | Open the Execute Command prompt |
| `Ctrl+Q` | Close the current buffer |
| `Ctrl+Shift+Q` | Close all buffers and exit |
| `Ctrl+Tab` | Cycle through open buffers |
| `Ctrl+B` | Open the buffer list |
| `Ctrl+Z` / `Ctrl+Y` | Undo or redo |
| `Ctrl+X` / `Ctrl+C` / `Ctrl+V` | Cut, copy, or paste |
| `Ctrl+F` | Open Find |
| `Ctrl+R` | Open Find and Replace |
| `Ctrl+G` | Go to a line |
| `Ctrl+D` | Find a definition |
| `Ctrl+I` | Toggle identifier completion for the active buffer |
| `Ctrl+Shift+I` | Rebuild the active buffer's identifier cache |
| `Shift+Alt` | Prime or toggle rectangular selection while Shift is held |
| `F5` / `Shift+F5` | Execute RUN / LOG |
| `Alt+F5` / `Ctrl+F5` | Execute LOGX / BUILD |
| `Insert` | Toggle insert and overwrite mode |

Hold `Shift` while navigating to create or extend a selection. Mouse dragging
selects text; double-click selects a word, triple-click selects a line, and a
fourth consecutive click selects the complete document. While `Shift` remains
held, press `Alt` to prime or toggle rectangular BLK mode. Releasing `Shift`
without extending a newly primed selection cancels it and restores LIN mode.
`Alt+S` is unassigned.

See [`hackit-help.txt`](hackit-help.txt) for the complete reference.

## Editing assistance

With identifier completion enabled, pressing Space immediately after a
supported block opener inserts its matching closing statement before the next
nonblank line at the same or a lower indentation level. Pressing Enter after
an opening statement indents the next line one level further when needed.
Ordinary line continuations retain their inherited indentation.

Starting a rectangular selection with `Shift+Up` or `Shift+Down` creates a
visible one-column-wide block. In Insert mode, Space or Tab shifts a multiline
rectangular selection right without clearing it, and Backspace shifts it left.
`Shift+Tab` dedents every row spanned by a multiline linear or rectangular
selection. Other typed characters are inserted at the left edge of every
selected row.

Outside leading indentation, `Alt+Left` and `Alt+Right` move an active BLK
selection by one column. `Tab` and `Shift+Tab` move it to the next or previous
tab stop. Crossed columns rotate to the opposite side of the block, preserving
row lengths and surrounding content. Inside leading indentation, the existing
indent and dedent behavior remains active.

Pasting a copied BLK selection preserves its rectangle and pads short target
rows when necessary. Clipboard tab characters are expanded to spaces at the
correct tab stops before linear or block insertion. After a BLK paste, the
cursor remains at the rectangle's upper-right edge so another block can be
pasted directly beside it.

## Run and compiler output

`Ctrl+E` opens the **EXECUTE COMMAND** prompt. It accepts the case-insensitive
commands `RUN`, `LOG`, `LOGX`, `BUILD`, and `CLS`; anything else is reported as
an unknown command.

`RUN` saves the active buffer, asking for a filename when necessary, then
compiles it verbosely (`-v`) with FreeBASIC beside the source file. HACKIT runs
the temporary executable, restores its console state afterward, and deletes the
executable. The compiler is looked up as `fbc64.exe`, `fbc.exe`, or `fbc32.exe`
through `PATH` or a remembered location; if none is found, HACKIT asks for the
compiler executable.

| Command | Keys | Behavior |
| --- | --- | --- |
| `RUN` | `F5` | Compile, run, delete the executable |
| `LOG` | `Shift+F5` | Like RUN, with the program's console output shown live in the log |
| `LOGX` | `Alt+F5` | Like LOG, compiled with `-exx` (extended runtime checks) |
| `BUILD` | `Ctrl+F5` | Compile with `-showincludes` (no `-exx`), keep the executable in an `output` folder beside the source, and append the include tree |
| `CLS` | | Clear the Execution Log |

LOG and LOGX are intended for applications that do not need interactive console
input or dynamic console display.

The **EXECUTION LOG** page is cleared at the start of every run, shown live
while compiling, and retained after the run. RUN returns to the source buffer
after a clean compile; errors and warnings keep the log open, as do LOG, LOGX,
and BUILD. Press `F10` to open the log at any time and again to return to the
originating buffer. Errors are colored red, warnings yellow, and success lines
green. Titles are light yellow, file names light magenta, type names cyan, and
arrows and brackets white. `Click` or `Enter` on a diagnostic line jumps to its
file, line, and buffer; on the `BUILD OK` line it starts the built executable
from its folder.

Each run starts with `PROJECT ROOT:` and `COMPILER LOCATION:` lines, then an
`EXECUTING COMMAND:` line showing the compiler by file name only, with the exact
flags, so compile times can be traced back to them. Paths in the log are shown
in their on-disk spelling.

While compiling, the log shows the compiler steps as a table that grows live:
stage (`FBC`, `GCC`, `AS`, `LD`), tool, input, output, and elapsed time. While a
step runs, its time column shows a spinner and the running seconds. The table
is preceded and followed by a blank line; the HACKIT title and copyright lines
follow the table, then a blank line, then the include tree. The verbose command
lines of the individual tools are not shown.

The BUILD include tree lists each file with its line count and its types.
`+--` marks inheritance, `<==` a type that extends a type from the same file,
`<::` a type that extends a type from another file (named in parentheses),
`<--` the use of a type from the same file, and `<..`
the use of a type from another file. Repeated includes appear in brackets.
Files with nested includes or types show `[+]` when collapsed and `[-]` when
expanded; `Click` or `Enter` on such a line toggles it. The whole tree starts
collapsed. The raw `-showincludes` output is not shown in the log.

The built-in manual, license, and changelog similarly use read-only buffers
titled **HELP**, **LICENSE**, and **CHANGE LOG**; they never replace writable
content and never appear in the buffer list.

## Find and Replace

Find and Replace runs live while the editor remains visible:

- `Ctrl+F` opens Find-only mode.
- `Ctrl+R` opens the dual Find and Replace interface.
- Without a preselection, `Ctrl+R` focuses Find.
- With a valid single-line preselection, `Ctrl+R` starts in Replace.
- `Tab` switches between the Find and Replace fields.
- `Alt+F` toggles partial-text and whole-word matching.
- `Alt+C` toggles case sensitivity.
- `Alt+R` changes the replacement scope.
- `Enter` commits a replacement and `Escape` cancels its live preview.

A multiline linear or block selection can become a saved replacement range.
While Find has focus, double-clicking a word in the editor replaces the current
Find input with that word.

## File browser

Typing in a file prompt automatically opens and filters the completion list.
Use `Up` and `Down` to navigate; the input field follows the selected entity.
Press `Tab` or `Enter` to accept it, or `Escape` to close the list and clear the
input.

With an empty input field, `Tab` opens the complete unfiltered list. Opening a
filename that does not exist creates a named empty buffer, but no filesystem
entry is created until the buffer is deliberately saved.

## Supported file types

HACKIT opens files of any type (`*.*`), including files without an extension.
A file whose first 8 KB contain a NUL byte (and that has no UTF-16 or UTF-32
byte-order mark) is rejected as not a readable text file, with an error in the
status bar that any key acknowledges.

Files without a recognized byte-order mark are treated as ASCII. Tab
characters are expanded to configured tab stops while loading.

Syntax highlighting is enabled only for nonempty, named `.bas` and `.bi`
buffers. It distinguishes comments, preprocessor commands, types, strings,
numbers, operators, structural characters, keywords, native identifiers, user
types (declared `TYPE`, `ENUM`, and `UNION` names, teal), user functions
(declared `SUB` and `FUNCTION` names followed by an opening parenthesis,
brown; also the method name in `SUB TYPENAME.METHOD(` and
`FUNCTION TYPENAME.METHOD(`), macros (`#DEFINE` and `#MACRO` names, with or without parameter list,
blue; `TRUE` and `FALSE` only when redefined), and
user identifiers. Bracket pairs are checked outside strings and comments.
While you type, delete, or undo and redo single-row changes, only the edited row
is recolored; changes that affect other rows, such as brackets and `TYPE`,
`ENUM`, or `UNION` declarations, are applied to the whole buffer once, when the
cursor leaves the row or `Enter` is pressed.
Completed `TYPE`, `ENUM`, and `UNION` declarations from recursively included
`.bas` and `.bi` files are recognized even when identifier completion is off;
cyclic include graphs are handled without repeatedly collecting the same type.

Identifier completion is toggled per buffer with `Ctrl+I`. Built-in and
declared identifiers are matched after three characters, while typing `.` after
a variable with a known user-defined type lists that type's members immediately.
Inside `WITH Variable ... END WITH`, a leading `.` uses the innermost active
`WITH` variable, including correctly nested blocks. In member implementations
(`SUB`, `FUNCTION`, or `PROPERTY` followed by `TypeName.`) the type's declared
members are listed. Exact matches are preferred
before longer prefix matches. Included declarations are loaded lazily from the
matching section of `hackit-identifier-cache.txt` beside the executable. Cache
sections are scoped to the active buffer's direct includes and reused across
buffer switches without exposing unrelated names. This generated local cache is
not part of the repository. After defining a new include, use `Ctrl+Shift+I` to
build or update the active include section; this also creates the cache file
when it does not exist. Escape cancels rebuilding and retains the previous
cache. Ordinary typing and editing never crawl include files.

## Project layout

```text
hackit.bas          Main FreeBASIC source
hackit-help.txt     Complete in-editor manual
snapshotid.bi       Build identifier included by the source
buildit.ps1         Build automation
LICENSE.TXT         GNU General Public License version 3
changelog.md        Development history
```

Generated executables and their accompanying runtime files are placed under
`build\`. The untracked `hackit-identifier-cache.txt` is generated beside the
executable when `Ctrl+Shift+I` first builds an include-cache section.

See [`changelog.md`](changelog.md) for the complete development history.

## Project status

HACKIT is an actively developed personal project. Its interface and shortcuts
may continue to evolve as new workflows are tested and refined.

## License

Copyright (C) 2026 StarshipCaptainNemo.

HACKIT is free software licensed under the
[GNU General Public License version 3 or later](LICENSE.TXT). It is distributed
without any warranty; see `LICENSE.TXT` for the complete terms.
