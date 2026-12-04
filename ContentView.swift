import SwiftUI
import WebKit
import UniformTypeIdentifiers
import Compression

struct DevFile: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let url: URL
    let isDirectory: Bool
    let size: Int64
    let modifiedDate: Date
    
    var fileExtension: String {
        url.pathExtension.lowercased()
    }
    
    var isArchive: Bool {
        ["zip", "ipa", "tar", "gz"].contains(fileExtension)
    }
    
    var isWebPreviewable: Bool {
        ["html", "htm", "svg", "xml"].contains(fileExtension)
    }
    
    var formattedSize: String {
        ByteCountFormatter.string(fromByteCount: size, countStyle: .file)
    }
}

class WorkspaceManager: ObservableObject {
    @Published var files: [DevFile] = []
    @Published var currentDirectory: URL
    let rootDirectory: URL
    
    init() {
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let workspace = docs.appendingPathComponent("DevWorkspace", isDirectory: true)
        if !FileManager.default.fileExists(atPath: workspace.path) {
            try? FileManager.default.createDirectory(at: workspace, withIntermediateDirectories: true)
        }
        self.rootDirectory = workspace
        self.currentDirectory = workspace
        seedDefaultFilesIfNeeded()
        loadFiles()
    }
    
    private func seedDefaultFilesIfNeeded() {
        let indexFile = rootDirectory.appendingPathComponent("index.html")
        if !FileManager.default.fileExists(atPath: indexFile.path) {
            let sampleHTML = """
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Developer Tools Sandbox</title>
    <style>
        body { background: #0d1117; color: #c9d1d9; font-family: -apple-system, sans-serif; padding: 20px; }
        .card { background: #161b22; border: 1px solid #30363d; border-radius: 12px; padding: 16px; }
        h1 { color: #58a6ff; font-size: 22px; }
        button { background: #238636; color: white; border: none; padding: 10px 16px; border-radius: 8px; font-weight: bold; }
    </style>
</head>
<body>
    <div class="card">
        <h1>Developer Tools HTML Live</h1>
        <p>Редактируйте этот файл или создавайте любые другие (.html, .js, .json, .py, .swift, .txt) и упаковывайте их в .zip архивы.</p>
        <button onclick="document.getElementById('out').innerText = 'JS работает: ' + new Date().toLocaleTimeString()">Тест JS</button>
        <p id="out" style="color: #3fb950; margin-top: 12px;"></p>
    </div>
</body>
</html>
"""
            try? sampleHTML.write(to: indexFile, atomically: true, encoding: .utf8)
        }
    }
    
    func loadFiles() {
        guard let urls = try? FileManager.default.contentsOfDirectory(
            at: currentDirectory,
            includingPropertiesForKeys: [.isDirectoryKey, .fileSizeKey, .contentModificationDateKey],
            options: [.skipsHiddenFiles]
        ) else {
            files = []
            return
        }
        
        files = urls.compactMap { url in
            let res = try? url.resourceValues(forKeys: [.isDirectoryKey, .fileSizeKey, .contentModificationDateKey])
            let isDir = res?.isDirectory ?? false
            let size = Int64(res?.fileSize ?? 0)
            let date = res?.contentModificationDate ?? Date()
            return DevFile(name: url.lastPathComponent, url: url, isDirectory: isDir, size: size, modifiedDate: date)
        }.sorted {
            if $0.isDirectory != $1.isDirectory {
                return $0.isDirectory && !$1.isDirectory
            }
            return $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending
        }
    }
    
    func createFile(named rawName: String, initialContent: String = "") {
        let cleanName = rawName.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleanName.isEmpty else { return }
        let fileURL = currentDirectory.appendingPathComponent(cleanName)
        try? initialContent.write(to: fileURL, atomically: true, encoding: .utf8)
        loadFiles()
    }
    
    func createFolder(named rawName: String) {
        let cleanName = rawName.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleanName.isEmpty else { return }
        let folderURL = currentDirectory.appendingPathComponent(cleanName, isDirectory: true)
        try? FileManager.default.createDirectory(at: folderURL, withIntermediateDirectories: true)
        loadFiles()
    }
    
    func deleteFile(_ file: DevFile) {
        try? FileManager.default.removeItem(at: file.url)
        loadFiles()
    }
    
    func renameFile(_ file: DevFile, to newName: String) {
        let cleanName = newName.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleanName.isEmpty else { return }
        let dest = file.url.deletingLastPathComponent().appendingPathComponent(cleanName)
        try? FileManager.default.moveItem(at: file.url, to: dest)
        loadFiles()
    }
    
    func duplicateFile(_ file: DevFile) {
        let base = file.url.deletingPathExtension().lastPathComponent
        let ext = file.url.pathExtension
        let copyName = ext.isEmpty ? "\(base)_copy" : "\(base)_copy.\(ext)"
        let dest = file.url.deletingLastPathComponent().appendingPathComponent(copyName)
        try? FileManager.default.copyItem(at: file.url, to: dest)
        loadFiles()
    }
    
    func createZipArchive(from selectedFiles: [DevFile], archiveName: String) -> Bool {
        var finalName = archiveName.trimmingCharacters(in: .whitespacesAndNewlines)
        if finalName.isEmpty { finalName = "archive.zip" }
        if !finalName.lowercased().hasSuffix(".zip") && !finalName.lowercased().hasSuffix(".ipa") {
            finalName += ".zip"
        }
        
        let tempFolder = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString, isDirectory: true)
        try? FileManager.default.createDirectory(at: tempFolder, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: tempFolder) }
        
        for item in selectedFiles {
            let dest = tempFolder.appendingPathComponent(item.name)
            try? FileManager.default.copyItem(at: item.url, to: dest)
        }
        
        var coordinatorError: NSError?
        var archiveSuccess = false
        let coordinator = NSFileCoordinator()
        coordinator.coordinate(readingItemAt: tempFolder, options: [.forUploading], error: &coordinatorError) { zipURL in
            let targetURL = currentDirectory.appendingPathComponent(finalName)
            try? FileManager.default.removeItem(at: targetURL)
            do {
                try FileManager.default.copyItem(at: zipURL, to: targetURL)
                archiveSuccess = true
            } catch {
                archiveSuccess = false
            }
        }
        
        loadFiles()
        return archiveSuccess
    }
    
    func clearAllWorkspace() {
        try? FileManager.default.removeItem(at: rootDirectory)
        try? FileManager.default.createDirectory(at: rootDirectory, withIntermediateDirectories: true)
        currentDirectory = rootDirectory
        loadFiles()
    }
    
    func totalWorkspaceSize() -> String {
        guard let enumerator = FileManager.default.enumerator(at: rootDirectory, includingPropertiesForKeys: [.fileSizeKey]) else {
            return "0 Б"
        }
        var total: Int64 = 0
        for case let fileURL as URL in enumerator {
            if let size = try? fileURL.resourceValues(forKeys: [.fileSizeKey]).fileSize {
                total += Int64(size)
            }
        }
        return ByteCountFormatter.string(fromByteCount: total, countStyle: .file)
    }
}

struct ContentView: View {
    @StateObject private var workspace = WorkspaceManager()
    @AppStorage("appTitle") private var appTitle: String = "Developer Tools"
    @AppStorage("accentColorName") private var accentColorName: String = "blue"
    @AppStorage("editorFontSize") private var editorFontSize: Double = 14
    @AppStorage("editorTabSpaces") private var editorTabSpaces: Int = 4
    @AppStorage("autoWrapLines") private var autoWrapLines: Bool = true
    @AppStorage("showHiddenStats") private var showHiddenStats: Bool = true
    @AppStorage("defaultNewFileExt") private var defaultNewFileExt: String = "html"
    @AppStorage("userAgentCustom") private var userAgentCustom: String = "Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X)"
    @AppStorage("enableJavaScript") private var enableJavaScript: Bool = true
    @AppStorage("autoSaveInterval") private var autoSaveInterval: Int = 5
    @AppStorage("confirmBeforeDelete") private var confirmBeforeDelete: Bool = true
    @AppStorage("stealthModeEnabled") private var stealthModeEnabled: Bool = false
    @AppStorage("stealthPreset") private var stealthPreset: String = "Developer Tools"
    @AppStorage("appTheme") private var appTheme: String = "dark"
    
    @State private var showNewFileSheet = false
    @State private var showNewFolderAlert = false
    @State private var newFolderName = ""
    @State private var showZipCreator = false
    @State private var showImporter = false
    @State private var statusBanner: String? = nil
    
    var accentColor: Color {
        switch accentColorName {
        case "purple": return .purple
        case "green": return .green
        case "orange": return .orange
        case "red": return .red
        case "cyan": return .cyan
        default: return .blue
        }
    }
    
    var body: some View {
        TabView {
            // TAB 1: WORKSPACE & FILE MANAGER
            NavigationView {
                ZStack {
                    Color(UIColor.systemGroupedBackground).ignoresSafeArea()
                    
                    VStack(spacing: 0) {
                        if let banner = statusBanner {
                            HStack {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(.green)
                                Text(banner)
                                    .font(.caption)
                                Spacer()
                                Button("×") { statusBanner = nil }
                            }
                            .padding(.horizontal)
                            .padding(.vertical, 8)
                            .background(Color(UIColor.secondarySystemGroupedBackground))
                        }
                        
                        if workspace.currentDirectory != workspace.rootDirectory {
                            HStack {
                                Button(action: {
                                    workspace.currentDirectory = workspace.currentDirectory.deletingLastPathComponent()
                                    workspace.loadFiles()
                                }) {
                                    Label("Назад в /\(workspace.currentDirectory.deletingLastPathComponent().lastPathComponent)", systemImage: "arrow.uturn.backward")
                                        .font(.caption)
                                        .foregroundColor(accentColor)
                                }
                                Spacer()
                            }
                            .padding(.horizontal)
                            .padding(.vertical, 8)
                        }
                        
                        if workspace.files.isEmpty {
                            VStack(spacing: 14) {
                                Image(systemName: "chevron.left.forwardslash.chevron.right")
                                    .font(.system(size: 48))
                                    .foregroundColor(accentColor)
                                Text("Рабочая директория пуста")
                                    .font(.headline)
                                Text("Создайте .html, .json, .js, .txt файл или упакуйте файлы в .zip архив")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                                    .multilineTextAlignment(.center)
                                    .padding(.horizontal, 32)
                                Button(action: { showNewFileSheet = true }) {
                                    Label("Создать первый файл", systemImage: "plus.circle.fill")
                                        .padding(.horizontal, 16)
                                        .padding(.vertical, 10)
                                        .background(accentColor)
                                        .foregroundColor(.white)
                                        .cornerRadius(10)
                                }
                            }
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                        } else {
                            List {
                                if showHiddenStats {
                                    Section {
                                        HStack {
                                            Label("Объектов: \(workspace.files.count)", systemImage: "doc.on.doc")
                                            Spacer()
                                            Text("Размер: \(workspace.totalWorkspaceSize())")
                                        }
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                    }
                                }
                                
                                Section(header: Text("Файлы и архивы")) {
                                    ForEach(workspace.files) { file in
                                        if file.isDirectory {
                                            Button(action: {
                                                workspace.currentDirectory = file.url
                                                workspace.loadFiles()
                                            }) {
                                                FileRowView(file: file, accentColor: accentColor)
                                            }
                                        } else {
                                            NavigationLink(destination: CodeEditorView(file: file, workspace: workspace)) {
                                                FileRowView(file: file, accentColor: accentColor)
                                            }
                                        }
                                    }
                                    .onDelete { indexSet in
                                        for index in indexSet {
                                            workspace.deleteFile(workspace.files[index])
                                        }
                                    }
                                }
                            }
                            .listStyle(InsetGroupedListStyle())
                        }
                    }
                }
                .navigationTitle(appTitle)
                .toolbar {
                    ToolbarItemGroup(placement: .navigationBarTrailing) {
                        Button(action: { showZipCreator = true }) {
                            Image(systemName: "archivebox")
                        }
                        Menu {
                            Button(action: { showNewFileSheet = true }) {
                                Label("Новый файл (любое расширение)", systemImage: "doc.badge.plus")
                            }
                            Button(action: { showNewFolderAlert = true }) {
                                Label("Новая папка", systemImage: "folder.badge.plus")
                            }
                            Button(action: { showZipCreator = true }) {
                                Label("Упаковать в .ZIP / .IPA", systemImage: "doc.zipper")
                            }
                            Button(action: { showImporter = true }) {
                                Label("Импортировать из Файлов", systemImage: "square.and.arrow.down")
                            }
                        } label: {
                            Image(systemName: "plus.circle.fill")
                                .font(.title3)
                        }
                    }
                }
                .sheet(isPresented: $showNewFileSheet) {
                    CreateFileSheet(workspace: workspace, defaultExt: defaultNewFileExt) { createdName in
                        statusBanner = "Создан файл: \(createdName)"
                    }
                }
                .sheet(isPresented: $showZipCreator) {
                    ZipBuilderSheet(workspace: workspace) { archiveName in
                        statusBanner = "Архив создан: \(archiveName)"
                    }
                }
                .fileImporter(isPresented: $showImporter, allowedContentTypes: [.item], allowsMultipleSelection: true) { result in
                    if case .success(let urls) = result {
                        for url in urls {
                            let access = url.startAccessingSecurityScopedResource()
                            defer { if access { url.stopAccessingSecurityScopedResource() } }
                            let dest = workspace.currentDirectory.appendingPathComponent(url.lastPathComponent)
                            try? FileManager.default.removeItem(at: dest)
                            try? FileManager.default.copyItem(at: url, to: dest)
                        }
                        workspace.loadFiles()
                        statusBanner = "Импортировано файлов: \(urls.count)"
                    }
                }
                .alert("Новая папка", isPresented: $showNewFolderAlert) {
                    TextField("Имя папки", text: $newFolderName)
                    Button("Создать") {
                        workspace.createFolder(named: newFolderName)
                        newFolderName = ""
                    }
                    Button("Отмена", role: .cancel) { newFolderName = "" }
                }
            }
            .tabItem {
                Label("Workspace", systemImage: "folder.fill.badge.gearshape")
            }
            
            // TAB 2: QUICK SANDBOX & TOOLS
            NavigationView {
                DevSandboxView(accentColor: accentColor)
                    .navigationTitle("Sandbox & Utils")
            }
            .tabItem {
                Label("Sandbox", systemImage: "hammer.fill")
            }
            
            // TAB 3: EXTENSIVE DEVELOPER SETTINGS
            NavigationView {
                DevSettingsView(
                    workspace: workspace,
                    appTitle: $appTitle,
                    accentColorName: $accentColorName,
                    editorFontSize: $editorFontSize,
                    editorTabSpaces: $editorTabSpaces,
                    autoWrapLines: $autoWrapLines,
                    showHiddenStats: $showHiddenStats,
                    defaultNewFileExt: $defaultNewFileExt,
                    userAgentCustom: $userAgentCustom,
                    enableJavaScript: $enableJavaScript,
                    autoSaveInterval: $autoSaveInterval,
                    confirmBeforeDelete: $confirmBeforeDelete,
                    stealthModeEnabled: $stealthModeEnabled,
                    stealthPreset: $stealthPreset,
                    appTheme: $appTheme
                )
                .navigationTitle("Settings")
            }
            .tabItem {
                Label("Settings", systemImage: "slider.horizontal.3")
            }
        }
        .accentColor(accentColor)
    }
}

struct FileRowView: View {
    let file: DevFile
    let accentColor: Color
    
    var iconName: String {
        if file.isDirectory { return "folder.fill" }
        switch file.fileExtension {
        case "html", "htm": return "globe"
        case "js", "ts", "swift", "py": return "chevron.left.forwardslash.chevron.right"
        case "json", "xml", "yml", "yaml": return "curlybraces"
        case "css": return "paintbrush.fill"
        case "zip", "ipa", "rar", "7z": return "doc.zipper"
        case "sh", "bat", "ps1": return "terminal.fill"
        default: return "doc.text.fill"
        }
    }
    
    var badgeColor: Color {
        if file.isDirectory { return .blue }
        switch file.fileExtension {
        case "html", "htm": return .orange
        case "zip", "ipa": return .purple
        case "json", "yml": return .yellow
        case "swift": return .red
        default: return accentColor
        }
    }
    
    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(badgeColor.opacity(0.18))
                    .frame(width: 36, height: 36)
                Image(systemName: iconName)
                    .foregroundColor(badgeColor)
            }
            
            VStack(alignment: .leading, spacing: 3) {
                Text(file.name)
                    .font(.system(.body, design: .monospaced))
                    .lineLimit(1)
                HStack(spacing: 8) {
                    Text(file.isDirectory ? "Папка" : file.formattedSize)
                    if !file.fileExtension.isEmpty && !file.isDirectory {
                        Text(".\(file.fileExtension.uppercased())")
                            .padding(.horizontal, 5)
                            .padding(.vertical, 1)
                            .background(badgeColor.opacity(0.2))
                            .cornerRadius(4)
                    }
                }
                .font(.caption2)
                .foregroundColor(.secondary)
            }
            Spacer()
        }
        .padding(.vertical, 2)
    }
}

struct CreateFileSheet: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var workspace: WorkspaceManager
    let defaultExt: String
    let onCreated: (String) -> Void
    
    @State private var fileName: String = ""
    @State private var selectedTemplate: String = "Пустой"
    @State private var customContent: String = ""
    
    let templates = ["Пустой", "HTML5 Шаблон", "JSON Конфиг", "Swift Скрипт", "Manifest.plist"]
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Имя файла и любое расширение")) {
                    TextField("Например: index.html, payload.json, test.txt", text: $fileName)
                        .autocapitalization(.none)
                        .disableAutocorrection(true)
                        .font(.system(.body, design: .monospaced))
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack {
                            ForEach([".html", ".css", ".js", ".json", ".txt", ".xml", ".plist", ".swift", ".md"], id: \.self) { ext in
                                Button(ext) {
                                    if let dotIndex = fileName.lastIndex(of: ".") {
                                        fileName = String(fileName[..<dotIndex]) + ext
                                    } else {
                                        fileName = (fileName.isEmpty ? "file" : fileName) + ext
                                    }
                                }
                                .font(.caption)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 5)
                                .background(Color.blue.opacity(0.15))
                                .cornerRadius(6)
                            }
                        }
                    }
                }
                
                Section(header: Text("Стартовый шаблон")) {
                    Picker("Шаблон", selection: $selectedTemplate) {
                        ForEach(templates, id: \.self) { tpl in
                            Text(tpl)
                        }
                    }
                    .onChange(of: selectedTemplate) { newVal in
                        applyTemplate(newVal)
                    }
                }
                
                Section(header: Text("Начальный текст / код")) {
                    TextEditor(text: $customContent)
                        .font(.system(size: 13, design: .monospaced))
                        .frame(minHeight: 160)
                }
            }
            .navigationTitle("Новый файл")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Отмена") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Создать") {
                        let finalName = fileName.isEmpty ? "untitled.\(defaultExt)" : fileName
                        workspace.createFile(named: finalName, initialContent: customContent)
                        onCreated(finalName)
                        dismiss()
                    }
                }
            }
        }
    }
    
    private func applyTemplate(_ name: String) {
        switch name {
        case "HTML5 Шаблон":
            if fileName.isEmpty { fileName = "page.html" }
            customContent = "<!DOCTYPE html>\n<html>\n<head><meta charset=\"UTF-8\"><title>Page</title></head>\n<body>\n  <h1>Hello World</h1>\n</body>\n</html>"
        case "JSON Конфиг":
            if fileName.isEmpty { fileName = "config.json" }
            customContent = "{\n  \"app\": \"Developer Tools\",\n  \"version\": \"1.0.0\",\n  \"debug\": true\n}"
        case "Swift Скрипт":
            if fileName.isEmpty { fileName = "Script.swift" }
            customContent = "import Foundation\n\nprint(\"Developer Tools Swift Script\")"
        case "Manifest.plist":
            if fileName.isEmpty { fileName = "Info.plist" }
            customContent = "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<!DOCTYPE plist PUBLIC \"-//Apple//DTD PLIST 1.0//EN\" \"http://www.apple.com/DTDs/PropertyList-1.0.dtd\">\n<plist version=\"1.0\">\n<dict>\n  <key>CFBundleName</key>\n  <string>App</string>\n</dict>\n</plist>"
        default:
            customContent = ""
        }
    }
}

struct CodeEditorView: View {
    let file: DevFile
    @ObservedObject var workspace: WorkspaceManager
    @AppStorage("editorFontSize") private var editorFontSize: Double = 14
    @AppStorage("enableJavaScript") private var enableJavaScript: Bool = true
    @AppStorage("userAgentCustom") private var userAgentCustom: String = ""
    
    @State private var textContent: String = ""
    @State private var mode: Int = 0 // 0 = Code, 1 = Live HTML Preview, 2 = Hex/Info
    @State private var showRenameAlert = false
    @State private var renameInput = ""
    @State private var savedToast = false
    @State private var showShareSheet = false
    
    var body: some View {
        VStack(spacing: 0) {
            Picker("Режим", selection: $mode) {
                Text("Редактор кода").tag(0)
                Text("HTML Превью").tag(1)
                Text("Свойства / Hex").tag(2)
            }
            .pickerStyle(SegmentedPickerStyle())
            .padding(8)
            
            if savedToast {
                Text("Сохранено")
                    .font(.caption)
                    .foregroundColor(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 4)
                    .background(Color.green)
                    .cornerRadius(8)
                    .padding(.bottom, 4)
            }
            
            if mode == 0 {
                // Quick HTML/Code Tag Bar
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(["<div>", "</div>", "<h1>", "<script>", "<style>", "{", "}", "()", "=>", "import "], id: \.self) { snippet in
                            Button(snippet) {
                                textContent += snippet
                            }
                            .font(.system(size: 12, design: .monospaced))
                            .padding(.horizontal, 8)
                            .padding(.vertical, 5)
                            .background(Color(UIColor.secondarySystemBackground))
                            .cornerRadius(6)
                        }
                    }
                    .padding(.horizontal, 8)
                    .padding(.bottom, 6)
                }
                
                TextEditor(text: $textContent)
                    .font(.system(size: CGFloat(editorFontSize), design: .monospaced))
                    .autocapitalization(.none)
                    .disableAutocorrection(true)
                    .padding(4)
            } else if mode == 1 {
                HTMLWebView(htmlString: textContent, baseURL: file.url.deletingLastPathComponent(), enableJS: enableJavaScript, userAgent: userAgentCustom)
            } else {
                List {
                    Section(header: Text("Метаданные файла")) {
                        HStack { Text("Имя"); Spacer(); Text(file.name).foregroundColor(.secondary) }
                        HStack { Text("Расширение"); Spacer(); Text(file.fileExtension.isEmpty ? "нет" : ".\(file.fileExtension)").foregroundColor(.secondary) }
                        HStack { Text("Размер"); Spacer(); Text(file.formattedSize).foregroundColor(.secondary) }
                        HStack { Text("Символов"); Spacer(); Text("\(textContent.count)").foregroundColor(.secondary) }
                        HStack { Text("Строк"); Spacer(); Text("\(textContent.components(separatedBy: "\n").count)").foregroundColor(.secondary) }
                    }
                    Section(header: Text("Действия с файлом")) {
                        Button("Переименовать / сменить расширение") {
                            renameInput = file.name
                            showRenameAlert = true
                        }
                        Button("Дублировать файл") {
                            workspace.duplicateFile(file)
                        }
                        Button("Упаковать этот файл в .ZIP") {
                            _ = workspace.createZipArchive(from: [file], archiveName: "\(file.url.deletingPathExtension().lastPathComponent).zip")
                        }
                    }
                }
            }
        }
        .navigationTitle(file.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItemGroup(placement: .navigationBarTrailing) {
                Button(action: saveFile) {
                    Text("Сохранить")
                        .bold()
                }
                Button(action: { showShareSheet = true }) {
                    Image(systemName: "square.and.arrow.up")
                }
            }
        }
        .onAppear {
            if let loaded = try? String(contentsOf: file.url, encoding: .utf8) {
                textContent = loaded
            } else if let data = try? Data(contentsOf: file.url) {
                textContent = data.map { String(format: "%02x", $0) }.joined(separator: " ")
            }
        }
        .alert("Переименовать файл", isPresented: $showRenameAlert) {
            TextField("Новое имя.расширение", text: $renameInput)
            Button("Сохранить") {
                workspace.renameFile(file, to: renameInput)
            }
            Button("Отмена", role: .cancel) {}
        }
        .sheet(isPresented: $showShareSheet) {
            ShareSheet(items: [file.url])
        }
    }
    
    private func saveFile() {
        try? textContent.write(to: file.url, atomically: true, encoding: .utf8)
        workspace.loadFiles()
        savedToast = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            savedToast = false
        }
    }
}

struct HTMLWebView: UIViewRepresentable {
    let htmlString: String
    let baseURL: URL
    let enableJS: Bool
    let userAgent: String
    
    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.defaultWebpagePreferences.allowsContentJavaScript = enableJS
        let webView = WKWebView(frame: .zero, configuration: config)
        if !userAgent.isEmpty {
            webView.customUserAgent = userAgent
        }
        return webView
    }
    
    func updateUIView(_ uiView: WKWebView, context: Context) {
        uiView.loadHTMLString(htmlString, baseURL: baseURL)
    }
}

struct ZipBuilderSheet: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var workspace: WorkspaceManager
    let onCreated: (String) -> Void
    
    @State private var selectedIDs: Set<UUID> = []
    @State private var archiveName: String = "bundle.zip"
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Имя итогового архива (.zip / .ipa)")) {
                    TextField("Например: payload.zip или app.ipa", text: $archiveName)
                        .autocapitalization(.none)
                        .disableAutocorrection(true)
                        .font(.system(.body, design: .monospaced))
                }
                
                Section(header: Text("Выберите файлы для упаковки (\(selectedIDs.count))")) {
                    if workspace.files.isEmpty {
                        Text("Нет файлов в текущей папке")
                            .foregroundColor(.secondary)
                    } else {
                        ForEach(workspace.files) { file in
                            Button(action: {
                                if selectedIDs.contains(file.id) {
                                    selectedIDs.remove(file.id)
                                } else {
                                    selectedIDs.insert(file.id)
                                }
                            }) {
                                HStack {
                                    Image(systemName: selectedIDs.contains(file.id) ? "checkmark.circle.fill" : "circle")
                                        .foregroundColor(selectedIDs.contains(file.id) ? .blue : .gray)
                                    Text(file.name)
                                        .foregroundColor(.primary)
                                    Spacer()
                                    Text(file.formattedSize)
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Упаковка в ZIP")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Отмена") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Создать ZIP") {
                        let chosen = workspace.files.filter { selectedIDs.contains($0.id) }
                        if workspace.createZipArchive(from: chosen, archiveName: archiveName) {
                            onCreated(archiveName)
                        }
                        dismiss()
                    }
                    .disabled(selectedIDs.isEmpty)
                }
            }
        }
    }
}

struct DevSandboxView: View {
    let accentColor: Color
    @State private var rawInput: String = ""
    @State private var encodedOutput: String = ""
    @State private var selectedTool: String = "Base64 Encode"
    
    let tools = ["Base64 Encode", "Base64 Decode", "URL Encode", "JSON Pretty Print", "SHA-like Hex Dump"]
    
    var body: some View {
        Form {
            Section(header: Text("Инструмент преобразования")) {
                Picker("Режим", selection: $selectedTool) {
                    ForEach(tools, id: \.self) { Text($0) }
                }
                TextEditor(text: $rawInput)
                    .font(.system(size: 13, design: .monospaced))
                    .frame(height: 110)
                Button("Выполнить") {
                    runTool()
                }
                .foregroundColor(accentColor)
            }
            
            Section(header: Text("Результат")) {
                TextEditor(text: $encodedOutput)
                    .font(.system(size: 13, design: .monospaced))
                    .frame(height: 110)
                Button("Скопировать результат") {
                    UIPasteboard.general.string = encodedOutput
                }
            }
        }
    }
    
    private func runTool() {
        switch selectedTool {
        case "Base64 Encode":
            encodedOutput = Data(rawInput.utf8).base64EncodedString()
        case "Base64 Decode":
            if let data = Data(base64Encoded: rawInput), let str = String(data: data, encoding: .utf8) {
                encodedOutput = str
            } else {
                encodedOutput = "Ошибка декодирования Base64"
            }
        case "URL Encode":
            encodedOutput = rawInput.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? rawInput
        case "JSON Pretty Print":
            if let data = rawInput.data(using: .utf8),
               let obj = try? JSONSerialization.jsonObject(with: data),
               let pretty = try? JSONSerialization.data(withJSONObject: obj, options: [.prettyPrinted, .sortedKeys]),
               let str = String(data: pretty, encoding: .utf8) {
                encodedOutput = str
            } else {
                encodedOutput = "Невалидный JSON"
            }
        case "SHA-like Hex Dump":
            encodedOutput = Data(rawInput.utf8).map { String(format: "%02X", $0) }.joined(separator: " ")
        default:
            break
        }
    }
}

struct DevSettingsView: View {
    @ObservedObject var workspace: WorkspaceManager
    @Binding var appTitle: String
    @Binding var accentColorName: String
    @Binding var editorFontSize: Double
    @Binding var editorTabSpaces: Int
    @Binding var autoWrapLines: Bool
    @Binding var showHiddenStats: Bool
    @Binding var defaultNewFileExt: String
    @Binding var userAgentCustom: String
    @Binding var enableJavaScript: Bool
    @Binding var autoSaveInterval: Int
    @Binding var confirmBeforeDelete: Bool
    @Binding var stealthModeEnabled: Bool
    @Binding var stealthPreset: String
    @Binding var appTheme: String
    
    @State private var customTitleField: String = ""
    @State private var showClearConfirm = false
    
    let presets = ["Developer Tools", "Калькулятор", "Заметки", "Настройки", "Safari"]
    
    var body: some View {
        Form {
            // 1. Внешний вид и тема
            Section(header: Text("Интерфейс и тема")) {
                Picker("Тема оформления", selection: $appTheme) {
                    Text("Тёмная").tag("dark")
                    Text("Светлая").tag("light")
                    Text("Системная").tag("system")
                }
                
                Picker("Акцентный цвет", selection: $accentColorName) {
                    Text("Синий").tag("blue")
                    Text("Фиолетовый").tag("purple")
                    Text("Зелёный").tag("green")
                    Text("Оранжевый").tag("orange")
                    Text("Красный").tag("red")
                    Text("Бирюзовый").tag("cyan")
                }
                
                Toggle("Показывать статистику директории", isOn: $showHiddenStats)
            }
            
            // 2. Заголовок и маскировка
            Section(header: Text("Заголовок и пресеты меню")) {
                HStack {
                    TextField("Новое имя заголовка...", text: $customTitleField)
                    Button("Применить") {
                        if !customTitleField.isEmpty {
                            appTitle = customTitleField
                            customTitleField = ""
                        }
                    }
                }
                
                Toggle("Быстрая подмена заголовка", isOn: $stealthModeEnabled)
                if stealthModeEnabled {
                    Picker("Пресет названия", selection: $stealthPreset) {
                        ForEach(presets, id: \.self) { Text($0) }
                    }
                    .onChange(of: stealthPreset) { val in
                        appTitle = val
                    }
                }
            }
            
            // 3. Настройки редактора кода
            Section(header: Text("Редактор кода и синтаксис")) {
                VStack(alignment: .leading) {
                    Text("Размер шрифта редактора: \(Int(editorFontSize)) pt")
                    Slider(value: $editorFontSize, in: 10...24, step: 1)
                }
                
                Stepper("Ширина табуляции: \(editorTabSpaces) пробелов", value: $editorTabSpaces, in: 2...8)
                Toggle("Перенос длинных строк", isOn: $autoWrapLines)
                
                Picker("Расширение по умолчанию", selection: $defaultNewFileExt) {
                    Text(".html").tag("html")
                    Text(".txt").tag("txt")
                    Text(".json").tag("json")
                    Text(".js").tag("js")
                    Text(".swift").tag("swift")
                }
                
                Stepper("Автосохранение каждые: \(autoSaveInterval) сек", value: $autoSaveInterval, in: 1...60)
            }
            
            // 4. WebView / HTML Engine
            Section(header: Text("HTML / WebKit движок")) {
                Toggle("Выполнение JavaScript в превью", isOn: $enableJavaScript)
                VStack(alignment: .leading, spacing: 4) {
                    Text("Custom User-Agent")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    TextField("User-Agent", text: $userAgentCustom)
                        .font(.system(size: 12, design: .monospaced))
                }
                Button("Сбросить User-Agent на iPhone") {
                    userAgentCustom = "Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X)"
                }
            }
            
            // 5. Хранилище и диагностика
            Section(header: Text("Хранилище и система")) {
                Toggle("Подтверждать удаление файлов", isOn: $confirmBeforeDelete)
                HStack {
                    Text("Занято в Workspace")
                    Spacer()
                    Text(workspace.totalWorkspaceSize())
                        .foregroundColor(.secondary)
                }
                HStack {
                    Text("iOS версия")
                    Spacer()
                    Text(UIDevice.current.systemVersion)
                        .foregroundColor(.secondary)
                }
                HStack {
                    Text("Модель устройства")
                    Spacer()
                    Text(UIDevice.current.model)
                        .foregroundColor(.secondary)
                }
                
                Button("Очистить всё хранилище Workspace", role: .destructive) {
                    showClearConfirm = true
                }
            }
        }
        .alert("Удалить все файлы?", isPresented: $showClearConfirm) {
            Button("Удалить всё", role: .destructive) {
                workspace.clearAllWorkspace()
            }
            Button("Отмена", role: .cancel) {}
        }
    }
}

struct ShareSheet: UIViewControllerRepresentable {
    let items: [Any]
    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: items, applicationActivities: nil)
    }
    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}
