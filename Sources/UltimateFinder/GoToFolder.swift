import AppKit

/// Finder's "Go to Folder" (⇧⌘G): turns a typed path into a location, completing it with Tab.
enum GoToFolder {
    /// The item `text` names: an absolute path, `~/…`, a `file://` URL, or a path relative to `base`.
    static func resolve(_ text: String, relativeTo base: URL) -> URL? {
        var path = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !path.isEmpty else { return nil }
        if path.lowercased().hasPrefix("file://"), let url = URL(string: path), url.isFileURL {
            path = url.path
        }
        path = (path as NSString).expandingTildeInPath
        let url = path.hasPrefix("/") ? URL(fileURLWithPath: path) : base.appendingPathComponent(path)
        let clean = url.standardizedFileURL
        return FileManager.default.fileExists(atPath: clean.path) ? clean : nil
    }

    /// Completes the last path component as far as it is unambiguous, as Finder and the shell
    /// do, adding a slash once it names a folder. Returns nil when nothing matches.
    static func complete(_ text: String, relativeTo base: URL) -> String? {
        if text == "~" { return "~/" }
        let slash = text.lastIndex(of: "/")
        let folderPart = slash.map { String(text[...$0]) } ?? ""
        let prefix = slash.map { String(text[text.index(after: $0)...]) } ?? text

        let expanded = (folderPart as NSString).expandingTildeInPath
        let folder = expanded.hasPrefix("/") ? URL(fileURLWithPath: expanded, isDirectory: true)
            : base.appendingPathComponent(expanded, isDirectory: true)
        guard let names = try? FileManager.default.contentsOfDirectory(atPath: folder.path) else { return nil }

        let showHidden = prefix.hasPrefix(".") || Settings.showHiddenFiles
        let matches = names
            .filter { (showHidden || !$0.hasPrefix(".")) && $0.lowercased().hasPrefix(prefix.lowercased()) }
            .sorted { $0.localizedStandardCompare($1) == .orderedAscending }
        guard let first = matches.first else { return nil }

        if matches.count == 1 {
            var isDirectory: ObjCBool = false
            FileManager.default.fileExists(atPath: folder.appendingPathComponent(first).path, isDirectory: &isDirectory)
            return folderPart + first + (isDirectory.boolValue ? "/" : "")
        }
        // Several matches: extend to their common prefix, in the first match's spelling.
        var common = Array(first)
        for name in matches.dropFirst() {
            let chars = Array(name)
            var n = 0
            while n < min(common.count, chars.count), String(common[n]).lowercased() == String(chars[n]).lowercased() { n += 1 }
            common = Array(common.prefix(n))
        }
        return common.count > prefix.count ? folderPart + String(common) : text
    }
}

/// The path field in the Go to Folder sheet; Tab completes instead of moving focus.
final class GoToFolderField: NSTextField, NSTextFieldDelegate {
    private let base: URL

    init(text: String, base: URL) {
        self.base = base
        super.init(frame: NSRect(x: 0, y: 0, width: 360, height: 24))
        stringValue = text
        placeholderString = "~/Library or /usr/local"
        delegate = self
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) is not supported") }

    func control(_ control: NSControl, textView: NSTextView, doCommandBy selector: Selector) -> Bool {
        guard selector == #selector(NSResponder.insertTab(_:)) else { return false }
        if let completed = GoToFolder.complete(textView.string, relativeTo: base), completed != textView.string {
            textView.string = completed
            textView.setSelectedRange(NSRange(location: completed.utf16.count, length: 0))
        } else {
            NSSound.beep()
        }
        return true
    }
}
