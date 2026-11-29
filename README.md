<div align="center">

<img src="docs/images/icon.png" width="128" alt="UltimateFinder icon">

# UltimateFinder

**A Finder visor for macOS.** Press <kbd>⌥</kbd> <kbd>Space</kbd> anywhere and a Finder-style browser slides down from the top of the screen. Press it again and it's gone.

[![Latest release](https://img.shields.io/github/v/release/mzogot/UltimateFinder?label=release&color=2f7cf6)](https://github.com/mzogot/UltimateFinder/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/mzogot/UltimateFinder/total?color=2f7cf6)](https://github.com/mzogot/UltimateFinder/releases)
![macOS 13+](https://img.shields.io/badge/macOS-13%2B-black?logo=apple)
![Universal](https://img.shields.io/badge/Apple%20silicon%20%2B%20Intel-universal-black)
![Notarized](https://img.shields.io/badge/signed%20%26%20notarized-Apple-black)
[![License: MIT](https://img.shields.io/badge/license-MIT-green)](LICENSE)

[**⬇ Download for macOS**](https://github.com/mzogot/UltimateFinder/releases/latest/download/UltimateFinder.dmg) · [What Finder can't do](#what-finder-doesnt-do) · [Features](#features) · [Shortcuts](#keyboard-shortcuts) · [Security](#security) · [Changelog](CHANGELOG.md) · [Releases](https://github.com/mzogot/UltimateFinder/releases)

<br>

<img src="docs/images/visor.gif" width="900" alt="Animation: pressing Option-Space slides the UltimateFinder visor down over the desktop, Command-U switches it to split view, and Option-Space slides it away again">

</div>

## Why UltimateFinder

If you remember [TotalFinder](https://totalfinder.binaryage.com)'s visor, you know the idea: your file browser is always one keystroke away. UltimateFinder brings it back as a small, native app for current macOS.

- **Always one keystroke away.** No switching to the Dock or digging for the right Finder window. The visor appears on the display your mouse is on, takes the keyboard straight away, and gives focus back to the app you were using when it hides.
- **Works like Finder.** Same shortcuts, same drag-and-drop rules, tabs, back/forward history, Quick Look and color tags. You already know how to use it.
- **Does what Finder doesn't.** Cut and paste, *Copy Name*, *Copy Path* right in the menu, *New Text File*, WebP conversion, split view, and drag-selection that lets you start over. [See the comparison.](#what-finder-doesnt-do)
- **Light and private.** Native Swift and AppKit, a 2 MB download, no Electron. No account, no telemetry, no network access at all.
- **Free and open source** under the MIT license.

## What Finder doesn't do

<img src="docs/images/context-menu.png" width="620" alt="UltimateFinder's right-click menu on ten selected photos: Open, Open With, Quick Look, Show in Finder, Cut 10 Items, Copy 10 Items, Copy Name, Copy Name Without Extension, Copy Path, Duplicate, Convert Image with JPEG, PNG and WebP, a red Move to Trash, color labels, Share, New Folder, New Text File and Open in Terminal">

Everything you reach for daily is one right-click away:

| | UltimateFinder | Finder |
|---|---|---|
| **Cut and paste files** | *Cut*, or <kbd>⌘</kbd> <kbd>X</kbd> then <kbd>⌘</kbd> <kbd>V</kbd>, also across split view | No Cut: copy, then remember <kbd>⌥</kbd> <kbd>⌘</kbd> <kbd>V</kbd> |
| **Copy Name** | In the menu, one name per line for several files | ✕ |
| **Copy Name Without Extension** | `photo.jpg` → `photo` | ✕ |
| **Copy Path** | In the menu, and <kbd>⌥</kbd> <kbd>⌘</kbd> <kbd>C</kbd> | Hidden until you hold <kbd>⌥</kbd> |
| **New Text File** | Creates `untitled.rtf` and lets you name it | ✕ |
| **Convert Image** | JPEG, PNG **and WebP**, keeps EXIF/GPS | JPEG, PNG, HEIF |
| **Keep folders on top** | In every sort order | Only when sorting by name |
| **Split view** | <kbd>⌘</kbd> <kbd>U</kbd>: two folders side by side | Two windows to arrange |
| **Re-select by dragging** | Drag beside the names, again and again | Drags your files instead ([see below](#selecting-with-the-mouse)) |

### Selecting with the mouse

<img src="docs/images/drag-select.gif" width="760" alt="Side-by-side recording. UltimateFinder: dragging beside the file names selects rows, and dragging again from inside the selection starts a new selection. Finder: the same drag from inside a selection picks up and moves the selected files.">

Finder used to work like this for decades: press **beside** a file name and drag to select rows; press **on** the name to drag the files. Current Finder drags the files whenever you press inside a selection, even beside the name. So when a selection comes out wrong, you have to click somewhere empty and start over, or you move files by accident.

UltimateFinder keeps the old rule, in list view and column view alike. Drag beside the names to select, and drag again to make a new selection straight away. Grab an icon or name to move files.

## Features

### Column view with previews

<img src="docs/images/columns.png" alt="Column view: sidebar favorites, folders, a list of photos and a large preview of the selected image with its kind, size and dates">

Finder's column view, with an icon preview for each image, PDF and movie, and a preview column with the file's details. Columns update live when files change, and their widths are remembered.

### Icon, list and column views

Switch with the buttons in the toolbar or <kbd>⌘</kbd> <kbd>1</kbd> / <kbd>⌘</kbd> <kbd>2</kbd> / <kbd>⌘</kbd> <kbd>3</kbd>, as in Finder. Icon view shows large icons and previews in a grid.

### List view and color labels

<img src="docs/images/list.png" alt="List view with Name, Date Modified, Size and Kind columns; folder rows tinted purple, blue, green and orange">

A sortable list with Name, Date Modified, Size and Kind columns, disclosure triangles to expand folders in place, and columns you can drag and resize. Color labels tint the whole row, the way Finder's labels used to. They are Finder's own color tags, so Finder shows them too.

### Split view

<img src="docs/images/split.png" alt="Split view: column view of Photos on the left, list view of a Website project on the right">

Press <kbd>⌘</kbd> <kbd>U</kbd> for two browsers side by side, then drag files from one to the other, or cut on one side and paste on the other. Each side has its own sidebar, tabs, history and view mode.

### And everything else you'd expect

- **Tabs** like Finder's, restored after a relaunch, with back/forward history per tab.
- **Editable sidebar.** Drag folders in, reorder them, drop files onto a favorite, or import Finder's own favorites in one click. Drives and network volumes can be ejected from there.
- **Drag and drop** with the desktop, Finder or any app, following Finder's rules: same volume moves, another volume copies, <kbd>⌥</kbd> copies, <kbd>⌘</kbd> moves.
- **Convert Image:** right-click photos and save a JPEG, PNG or WebP copy of each. Rotation and EXIF/GPS data are kept, and originals are never touched.
- **Cut and paste** to move files (<kbd>⌘</kbd> <kbd>X</kbd>, then <kbd>⌘</kbd> <kbd>V</kbd>), including between the two sides of split view.
- **Quick Look** with <kbd>Space</kbd>; the arrow keys keep browsing while it's open.
- **Copy Name**, **Copy Name Without Extension** and **Copy Path**, for one item or several.
- **Keep Folders on Top** in every sort order and direction.
- **New Folder**, **New Folder with Selection**, **New Text File**, **Compress**, **Duplicate**, **Rename**, **Move to Trash**, **Share**, **Open With** and **Open in Terminal**.
- **Go to Folder** (<kbd>⇧</kbd> <kbd>⌘</kbd> <kbd>G</kbd>, or the arrow button in the toolbar): type a path such as `~/Library`, with <kbd>Tab</kbd> to complete names.
- **Hidden files** toggle, **Reveal in Finder**, and **Launch at Login**.
- **Mouse and trackpad:** back/forward mouse buttons and page swipes work as they do in Finder.

## Download and install

1. Download **[UltimateFinder.dmg](https://github.com/mzogot/UltimateFinder/releases/latest/download/UltimateFinder.dmg)** from the [latest release](https://github.com/mzogot/UltimateFinder/releases/latest).
2. Open it and drag **UltimateFinder** into **Applications**.
3. Launch it, then press <kbd>⌥</kbd> <kbd>Space</kbd>.

The app is signed with a Developer ID and notarized by Apple, so it opens without warnings. It's a universal app for Apple silicon and Intel Macs, and needs **macOS 13 Ventura or later**.

UltimateFinder lives in the menu bar, with no Dock icon. The menu-bar icon lets you change the shortcut (<kbd>⌥</kbd> <kbd>Space</kbd>, <kbd>⌥</kbd> <kbd>\`</kbd> or <kbd>⌃</kbd> <kbd>⌥</kbd> <kbd>Space</kbd>) and turn on *Launch at Login*. It also has *Hide When Focus Is Lost*, *Show Hidden Files* and *Split View*.

**Updating:** download the new version and replace the app in Applications. Your tabs, favorites and settings are kept.

**Uninstalling:** quit it from the menu-bar icon and move it to the Trash. To remove its settings too, run `defaults delete com.ultimatefinder.visor`.

## Keyboard shortcuts

| Action | Shortcut |
|---|---|
| Show / hide the visor | <kbd>⌥</kbd> <kbd>Space</kbd> (configurable), <kbd>Esc</kbd> or <kbd>⌘</kbd> <kbd>W</kbd> to hide |
| Quick Look | <kbd>Space</kbd> or <kbd>⌘</kbd> <kbd>Y</kbd> |
| Open | double-click, <kbd>⌘</kbd> <kbd>O</kbd> or <kbd>⌘</kbd> <kbd>↓</kbd> |
| Back / forward | <kbd>⌘</kbd> <kbd>[</kbd> / <kbd>⌘</kbd> <kbd>]</kbd>, mouse buttons 4 / 5, or swipe |
| Parent folder | <kbd>⌘</kbd> <kbd>↑</kbd> |
| Rename | <kbd>Return</kbd>, or click the name of the selected item |
| New folder | <kbd>⇧</kbd> <kbd>⌘</kbd> <kbd>N</kbd> |
| New folder with selection | <kbd>⌃</kbd> <kbd>⌘</kbd> <kbd>N</kbd> |
| Go to Folder | <kbd>⇧</kbd> <kbd>⌘</kbd> <kbd>G</kbd> or <kbd>⌃</kbd> <kbd>⇧</kbd> <kbd>G</kbd> |
| Cut / copy / paste | <kbd>⌘</kbd> <kbd>X</kbd> / <kbd>⌘</kbd> <kbd>C</kbd> / <kbd>⌘</kbd> <kbd>V</kbd> |
| Move here | <kbd>⌥</kbd> <kbd>⌘</kbd> <kbd>V</kbd> |
| Copy path | <kbd>⌥</kbd> <kbd>⌘</kbd> <kbd>C</kbd> |
| Duplicate | <kbd>⌘</kbd> <kbd>D</kbd> |
| Move to Trash | <kbd>⌘</kbd> <kbd>⌫</kbd> |
| Reveal in Finder | <kbd>⌘</kbd> <kbd>R</kbd> |
| Get Info | <kbd>⌘</kbd> <kbd>I</kbd> |
| Show hidden files | <kbd>⇧</kbd> <kbd>⌘</kbd> <kbd>.</kbd> |
| Split view | <kbd>⌘</kbd> <kbd>U</kbd> |
| Icon / list / column view | <kbd>⌘</kbd> <kbd>1</kbd> / <kbd>⌘</kbd> <kbd>2</kbd> / <kbd>⌘</kbd> <kbd>3</kbd> |
| New tab / close tab | <kbd>⌘</kbd> <kbd>T</kbd> / <kbd>⌘</kbd> <kbd>W</kbd> |
| Next / previous tab | <kbd>⌃</kbd> <kbd>Tab</kbd> / <kbd>⌃</kbd> <kbd>⇧</kbd> <kbd>Tab</kbd>, or <kbd>⇧</kbd> <kbd>⌘</kbd> <kbd>]</kbd> / <kbd>⇧</kbd> <kbd>⌘</kbd> <kbd>[</kbd> |
| Open folder in new tab | <kbd>⌘</kbd>-double-click |
| Add folder to sidebar | <kbd>⌃</kbd> <kbd>⌘</kbd> <kbd>T</kbd> |

On a German keyboard, <kbd>⌘</kbd> <kbd>[</kbd> / <kbd>⌘</kbd> <kbd>]</kbd> are <kbd>⌘</kbd> <kbd>Ü</kbd> / <kbd>⌘</kbd> <kbd>+</kbd>, as in Finder.

<details>
<summary><b>Full feature reference</b></summary>

- **Right-click** an item or empty space for: Open, Open in New Tab, Open With, Quick Look, Get Info, Show in Finder, Cut, Copy, Copy Name, Copy Name Without Extension, Copy Path, Add to Sidebar, Duplicate, Convert Image, Rename, Move to Trash, color labels, Share, New Folder, New Text File, Paste and Open in Terminal.
- **Split view** shows two browsers side by side, 50/50. Each side has its own sidebar, tabs, history and icon/list/column view (all remembered); sort order, hidden files and favorites are shared. Keys act on the side you last clicked in. Drag the divider to resize; the proportion is kept across displays.
- **Cut** marks items to be moved: the next Paste moves them instead of copying, even into the other side of split view. Copying anything else first cancels the cut. Holding <kbd>⌥</kbd> in the right-click menu turns *Paste* into *Move Items Here*.
- **New Text File** creates a blank `untitled.rtf` (opens in TextEdit) and asks for its name, like New Folder.
- **Convert Image** (shown when only images are selected) saves a JPEG, PNG or WebP copy next to each original; existing files are never overwritten (`photo 2.png`). Rotation from the camera is applied, EXIF/GPS metadata is kept for JPEG and PNG, and transparency turns white in JPEG. WebP is lossy (quality 90) from JPEG/HEIC photos and lossless otherwise.
- **List view** works like Finder's: click a header to sort by it (click again to reverse), drag headers to reorder or resize them, use the disclosure triangles (or <kbd>→</kbd> / <kbd>←</kbd>) to expand folders in place. The sort order is shared with column view, where the sort button picks it.
- **Icon view** (<kbd>⌘</kbd> <kbd>1</kbd>) shows large icons, with previews of images, PDFs and movies, in a grid sorted like the other views. Color labels tint the name. Type the start of a name to jump to it.
- **Get Info** (<kbd>⌘</kbd> <kbd>I</kbd>) opens Finder's own Info window for each selected item; the visor slides away so the window is in view.
- **Back / forward** history is kept per tab. A step is recorded whenever the folder you're looking into changes, and going back also restores what was selected there.
- **Tabs** appear once you have two or more. Each is titled after the folder you're looking into; middle-click closes one. Tabs and their selection are restored when the visor reopens and after relaunching.
- **Favorites** in the sidebar: drag folders *between* rows to add them and drag favorites to reorder; drop files *onto* a favorite to move or copy them there; right-click for *Open in New Tab*, *Show in Finder* or *Remove from Sidebar* (or press <kbd>Delete</kbd>); right-click empty sidebar space for *Import Finder Favorites…* or *Restore Default Favorites*.
- **Selecting with the mouse:** pressing on an item's icon or name and dragging drags the item; pressing beside the name and dragging selects every row the mouse passes over.
- **Icon previews** load in the background; the file-type icon shows until each thumbnail is ready.
- **Color labels** are stored as Finder's color tags (Red, Orange, Yellow, Green, Blue, Purple, Gray). Other tags on the item are kept. Click the current color again to remove it.
- **Placement:** the visor spans the full width of the display with the mouse, just under the menu bar, and starts at 60% of its height. Drag its bottom edge to make it shorter or taller (to uncover something underneath, say); the height is remembered. Double-click the edge to go back to 60%.
- **Launching** the app again while it runs (from Spotlight, say) toggles the visor. `open -a UltimateFinder --args --show` shows it on launch.

</details>

## Privacy and permissions

UltimateFinder makes **no network connections**: no analytics, no update checks, no account. Your settings stay in `~/Library/Preferences/com.ultimatefinder.visor.plist`.

| Permission | When it's asked | Why |
|---|---|---|
| Desktop, Documents, Downloads, removable and network volumes | The first time you open one of them | macOS asks before any app reads these folders. Folders are only watched while they're on screen, and favorites are stored as plain paths, so you're never asked about a folder you didn't open. |
| Accessibility | Only if another app already owns your shortcut | The shortcut normally uses Carbon's `RegisterEventHotKey`, which needs no permission. If that combination is taken, UltimateFinder explains why and offers to open System Settings, or you can pick another shortcut. |
| Full Disk Access | Never asked; optional | Only *Import Finder Favorites* can use it, to read Finder's sidebar list. Without it, the import falls back to macOS's own `sfltool`. |

## Security

UltimateFinder can read and move all your files, so here is what it does to deserve that, and how to check it yourself.

- **Signed and notarized.** Every release is signed with a Developer ID (team `854T64H39D`) and notarized by Apple.
- **Hardened runtime, no entitlements.** The app asks macOS for no exceptions: no unsigned code, no library injection, no debugging. Only code signed by Apple or by the app's own team can load into it.
- **No shell commands.** Opening files, *Open in Terminal*, *Show in Finder* and ejecting all go through macOS's `NSWorkspace`. File names are never pasted into a command line, so a name like `$(rm -rf ~)` is just a name.
- **Never overwrites.** Copying, duplicating, converting and creating files always pick a free name ("Photo 2.png") and fail rather than replace an existing item.
- **No network, one dependency.** No analytics, updates or telemetry. The only third-party code is [libwebp](https://github.com/SDWebImage/libwebp-Xcode), pinned to an exact version and commit, and used only to write WebP files.
- **Open source.** Every release is built from the tagged source in this repository with [`scripts/release.sh`](scripts/release.sh).

To check a download, get the versioned DMG and its `.sha256` file from the [release page](https://github.com/mzogot/UltimateFinder/releases/latest), then run this in the folder you saved them to:

```sh
shasum -a 256 -c UltimateFinder-*.dmg.sha256                                                 # matches the release checksum
spctl --assess --type open --context context:primary-signature -v UltimateFinder-*.dmg      # notarized by Apple
codesign -dvv --entitlements - /Applications/UltimateFinder.app 2>&1 | grep -E "Authority|flags"   # after installing
```

The last line should show `Developer ID Application: Michael Zogot (854T64H39D)` and `flags=0x10000(runtime)`, and no entitlements.

**Found a vulnerability?** Please don't open a public issue. Report it privately as described in [SECURITY.md](SECURITY.md).

## Build from source

No Xcode needed; the Command Line Tools (`xcode-select --install`) are enough.

```sh
git clone https://github.com/mzogot/UltimateFinder.git
cd UltimateFinder
./build.sh install    # build, copy to /Applications, launch
```

`./build.sh` alone builds `build/UltimateFinder.app`, and `./build.sh run` launches it from there. The first build fetches [libwebp](https://github.com/SDWebImage/libwebp-Xcode), so it needs network access. `build.sh` signs with your *Developer ID* or *Apple Development* certificate if you have one, otherwise ad hoc. An ad-hoc build works, but macOS asks for folder access again after every rebuild.

See [docs/DEVELOPMENT.md](docs/DEVELOPMENT.md) for the project layout, the release process and implementation notes.

## Contributing

Bug reports and feature ideas are welcome in [Issues](https://github.com/mzogot/UltimateFinder/issues). For code changes, read [CONTRIBUTING.md](CONTRIBUTING.md) first.

## Credits

Inspired by the visor in [TotalFinder](https://totalfinder.binaryage.com) by BinaryAge. UltimateFinder is an independent project, not affiliated with BinaryAge or Apple. It uses [libwebp](https://chromium.googlesource.com/webm/libwebp) to write WebP files; see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

## License

[MIT](LICENSE) © 2026 Michael Zogot
