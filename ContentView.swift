import SwiftUI
import WebKit
import UniformTypeIdentifiers
import AVKit
import AVFoundation
import MediaPlayer
import PDFKit
import CryptoKit
import Compression
import ImageIO

// MARK: - Localization Helper
struct L10n {
    let isRu: Bool
    
    // Tabs
    var tabWorkspace: String { isRu ? "Файлы" : "Workspace" }
    var tabSandbox: String { isRu ? "Утилиты" : "Sandbox" }
    var tabSettings: String { isRu ? "Настройки" : "Settings" }
    var tabCredits: String { isRu ? "О приложении" : "Credits" }
    
    // Workspace
    var emptyFolderTitle: String { isRu ? "Папка пуста" : "Empty Directory" }
    var emptyFolderSubtitle: String { isRu ? "Создайте файл с любым расширением, папку или импортируйте из Файлов" : "Create a file with any extension, a folder, or import from Files" }
    var newFile: String { isRu ? "Новый файл" : "New File" }
    var newFolder: String { isRu ? "Новая папка" : "New Folder" }
    var importFile: String { isRu ? "Импорт из Файлов" : "Import from Files" }
    var packArchive: String { isRu ? "Упаковать в ZIP / IPA" : "Pack to ZIP / IPA" }
    var selectFiles: String { isRu ? "Выбрать файлы" : "Select Files" }
    var cancel: String { isRu ? "Отмена" : "Cancel" }
    var done: String { isRu ? "Готово" : "Done" }
    var create: String { isRu ? "Создать" : "Create" }
    var save: String { isRu ? "Сохранить" : "Save" }
    var rename: String { isRu ? "Переименовать" : "Rename" }
    var delete: String { isRu ? "Удалить" : "Delete" }
    var newNamePrompt: String { isRu ? "Новое имя файла" : "New file name" }
    var folderNamePrompt: String { isRu ? "Имя папки" : "Folder name" }
    var fileNamePrompt: String { isRu ? "Имя файла (напр. index.html)" : "File name (e.g. index.html)" }
    var templateLabel: String { isRu ? "Стартовый шаблон" : "Starter Template" }
    var renderPreview: String { isRu ? "Запустить HTML" : "Run HTML" }
    var infoTitle: String { isRu ? "Инфо" : "Info" }
    var ok: String { "OK" }
    var bytesBlockedMsg: String { isRu ? "Медиафайл открыт в плеере. Просмотр сырых байтов отключён." : "Media file opened in player. Raw byte view is disabled." }
    var archiveCreatedMsg: String { isRu ? "Архив успешно создан: " : "Archive created successfully: " }
    var selectAtLeastOneMsg: String { isRu ? "Выберите хотя бы один файл для упаковки." : "Select at least one file to pack." }
    var archiveNameTitle: String { isRu ? "Создание архива" : "Create Archive" }
    var archiveNamePrompt: String { isRu ? "Имя архива (bundle.zip или app.ipa)" : "Archive name (bundle.zip or app.ipa)" }
    var packBtn: String { isRu ? "Упаковать" : "Pack" }
    
    // Sandbox
    var sandboxTitle: String { isRu ? "Песочница" : "Sandbox" }
    var inputLabel: String { isRu ? "Входные данные" : "Input Data" }
    var outputLabel: String { isRu ? "Результат" : "Output" }
    var copyOutput: String { isRu ? "Копировать результат" : "Copy Output" }
    var clearAll: String { isRu ? "Очистить" : "Clear" }
    
    // Settings
    var settingsTitle: String { isRu ? "Настройки" : "Settings" }
    var secLanguage: String { isRu ? "Язык интерфейса" : "Interface Language" }
    var languageLabel: String { isRu ? "Язык" : "Language" }
    var secAppearance: String { isRu ? "Внешний вид" : "Appearance" }
    var themeLabel: String { isRu ? "Тема" : "Theme" }
    var accentLabel: String { isRu ? "Акцентный цвет" : "Accent Color" }
    var secAppIcon: String { isRu ? "Иконка и имя приложения" : "App Icon & Title" }
    var resetIconBtn: String { isRu ? "Вернуть стандартную иконку" : "Reset to Default Icon" }
    var secEditor: String { isRu ? "Редактор кода" : "Code Editor" }
    var fontSizeLabel: String { isRu ? "Размер шрифта" : "Font Size" }
    var tabSpacesLabel: String { isRu ? "Пробелов в табуляции" : "Tab Spaces" }
    var autoSaveLabel: String { isRu ? "Автосохранение при выходе" : "Auto-Save on Exit" }
    var lineNumbersLabel: String { isRu ? "Показывать счётчик строк" : "Show Line Counter" }
    var defaultExtLabel: String { isRu ? "Расширение по умолчанию" : "Default Extension" }
    var secWebEngine: String { isRu ? "Движок превью (WebKit)" : "Preview Engine (WebKit)" }
    var enableJSLabel: String { isRu ? "Разрешить JavaScript" : "Enable JavaScript" }
    var customUALabel: String { isRu ? "Кастомный User-Agent" : "Custom User-Agent" }
    var secStorage: String { isRu ? "Хранилище" : "Storage" }
    var usedSpaceLabel: String { isRu ? "Занято в Workspace" : "Workspace Used" }
    var wipeWorkspaceBtn: String { isRu ? "Очистить все файлы" : "Wipe All Files" }
    
    // Credits
    var creditsTitle: String { isRu ? "Благодарности" : "Credits" }
    var aboutAppHeader: String { isRu ? "О приложении" : "About Application" }
    var aboutAppDesc: String {
        isRu
        ? "Developer Tools — универсальная мобильная среда для работы с кодом, веб-рендеринга, управления файлами и сборки архивов прямо на iOS."
        : "Developer Tools is an all-in-one mobile workspace for editing code with any extension, live HTML/JS rendering, media playback, and packaging ZIP/IPA archives directly on iOS."
    }
    var featuresHeader: String { isRu ? "Возможности" : "Features" }
    var feature1: String { isRu ? "Создание и редактирование файлов с любым расширением (.html, .js, .json, .plist, .swift и др.)" : "Create and edit files with any extension (.html, .js, .json, .plist, .swift, etc.)" }
    var feature2: String { isRu ? "Мгновенный запуск HTML/CSS/JS в изолированном WebKit-движке" : "Instant live preview of HTML/CSS/JS inside an isolated WebKit engine" }
    var feature3: String { isRu ? "Упаковка выбранных файлов и папок в .zip и .ipa архивы" : "Package selected files and folders into .zip and .ipa archives" }
    var feature4: String { isRu ? "Встроенный аудио- и видеоплеер для медиафайлов" : "Built-in native audio and video player for media files" }
    var feature5: String { isRu ? "Инструменты кодирования Base64, URL, JSON Pretty-Print и Hex Dump" : "Built-in Base64, URL Encode, JSON Pretty-Print, and Hex Dump utilities" }
    var developerHeader: String { isRu ? "Разработчик" : "Developer" }
    var madeByText: String { isRu ? "Сделано разработчиком" : "Created by developer" }
}

// MARK: - Models
struct WorkspaceItem: Identifiable, Hashable {
    let id = UUID()
    let url: URL
    let name: String
    let isDirectory: Bool
    let size: Int64
    let modifiedDate: Date
    
    var fileExtension: String {
        url.pathExtension.lowercased()
    }
    
    var isMediaFile: Bool {
        let mediaExts: Set<String> = ["mp3", "mp4", "mov", "m4a", "wav", "aac", "m4v", "avi", "flac", "ogg"]
        return !isDirectory && mediaExts.contains(fileExtension)
    }
    
    var isHTMLFile: Bool {
        let htmlExts: Set<String> = ["html", "htm", "svg"]
        return !isDirectory && htmlExts.contains(fileExtension)
    }
    
    var formattedSize: String {
        if isDirectory { return "DIR" }
        let formatter = ByteCountFormatter()
        formatter.allowedUnits = [.useBytes, .useKB, .useMB]
        formatter.countStyle = .file
        return formatter.string(fromByteCount: size)
    }
}

struct AppIconPreset: Identifiable {
    let id: String
    let displayTitle: String
    let iconName: String?
    let assetFileName: String?
    let fallbackSymbol: String
    let fallbackColor: Color
}

// MARK: - Main ContentView
struct ContentView: View {
    // Language (Default English: "en")
    @AppStorage("appLanguage") private var appLanguage: String = "en"
    
    // Appearance & Identity
    @AppStorage("appTitle") private var appTitle: String = "Developer Tools"
    @AppStorage("selectedIcon") private var selectedIcon: String = "Default"
    @AppStorage("colorSchemePref") private var colorSchemePref: String = "dark"
    @AppStorage("accentColorName") private var accentColorName: String = "purple"
    @AppStorage("accentHex") private var accentHex: String = "#A855F7"
    @AppStorage("appThemeID") private var appThemeID: String = "default"
    
    // Editor Settings
    @AppStorage("editorFontSize") private var editorFontSize: Double = 14.0
    @AppStorage("editorTabSpaces") private var editorTabSpaces: Int = 4
    @AppStorage("editorAutoSave") private var editorAutoSave: Bool = true
    @AppStorage("editorShowLineCount") private var editorShowLineCount: Bool = true
    @AppStorage("defaultFileExtension") private var defaultFileExtension: String = "html"
    
    // WebKit Settings
    @AppStorage("webEnableJS") private var webEnableJS: Bool = true
    @AppStorage("webCustomUserAgent") private var webCustomUserAgent: String = ""
    
    @State private var selectedTab = 0
    
    private var l10n: L10n {
        L10n(isRu: appLanguage == "ru")
    }
    
    private var currentTheme: AppTheme {
        AppTheme.byID(appThemeID)
    }
    
    private var currentAccentColor: Color {
        switch accentColorName {
        case "blue": return .blue
        case "green": return .green
        case "orange": return .orange
        case "pink": return .pink
        case "cyan": return .cyan
        case "custom": return Color(hex: accentHex) ?? .purple
        default: return .purple
        }
    }
    
    private var preferredScheme: ColorScheme? {
        // A custom interface theme dictates its own light/dark look
        if let forced = currentTheme.scheme { return forced }
        switch colorSchemePref {
        case "light": return .light
        case "dark": return .dark
        default: return nil
        }
    }
    
    var body: some View {
        TabView(selection: $selectedTab) {
            WorkspaceView(l10n: l10n, appTitle: appTitle, accentColor: currentAccentColor)
                .tabItem {
                    Label(l10n.tabWorkspace, systemImage: "folder.fill")
                }
                .tag(0)
            
            SandboxToolsView(l10n: l10n, accentColor: currentAccentColor)
                .tabItem {
                    Label(l10n.tabSandbox, systemImage: "terminal.fill")
                }
                .tag(1)
            
            SettingsView(l10n: l10n, accentColor: currentAccentColor)
                .tabItem {
                    Label(l10n.tabSettings, systemImage: "gearshape.fill")
                }
                .tag(2)
        }
        .id(appThemeID) // rebuild bars when the theme changes
        .accentColor(currentAccentColor)
        .environment(\.appTheme, currentTheme)
        .preferredColorScheme(preferredScheme)
        .onAppear {
            ThemeAppearance.apply(currentTheme)
            AudioSessionHelper.activate()
        }
    }
}

// MARK: - 1. Workspace View
struct OpenedFile: Hashable {
    let url: URL
    let kind: FileKind
    let siblings: [URL]
}

struct WorkspaceView: View {
    let l10n: L10n
    let appTitle: String
    let accentColor: Color
    
    @Environment(\.appTheme) private var theme
    
    @AppStorage("defaultFileExtension") private var defaultFileExtension: String = "html"
    @AppStorage("workspaceViewMode") private var viewMode: String = "list"
    @AppStorage("workspaceSortKey") private var sortKey: String = "name"
    @AppStorage("workspaceSortAscending") private var sortAscending: Bool = true
    @AppStorage("showHiddenFiles") private var showHiddenFiles: Bool = false
    @AppStorage("confirmBeforeDelete") private var confirmBeforeDelete: Bool = true
    @AppStorage("favoritePaths") private var favoritesRaw: String = ""
    
    @State private var currentDirectory: URL = WorkspaceView.rootDirectory()
    @State private var items: [WorkspaceItem] = []
    
    // Creation & Import Sheets/Alerts
    @State private var showNewFileSheet = false
    @State private var newFileName = ""
    @State private var selectedTemplate = "HTML5"
    
    @State private var showNewFolderAlert = false
    @State private var newFolderName = ""
    
    @State private var showImporter = false
    
    // Rename Alert
    @State private var itemToRename: WorkspaceItem?
    @State private var renameInput = ""
    @State private var showRenameAlert = false
    
    // Multi-Select & Archive
    @State private var isSelecting = false
    @State private var selectedItems: Set<URL> = []
    @State private var showArchiveAlert = false
    @State private var archiveNameInput = "Package.zip"
    
    // Navigation target (editor / image / video / audio / pdf / archive)
    @State private var openedFile: OpenedFile?
    
    // Search, favorites, share, info, transfer, delete
    @State private var searchText = ""
    @State private var showFavoritesOnly = false
    @State private var shareItems: ShareItems?
    @State private var infoItem: WorkspaceItem?
    @State private var transferURLs: [URL] = []
    @State private var transferIsMove = true
    @State private var showTransferPicker = false
    @State private var deleteCandidates: [WorkspaceItem] = []
    @State private var showDeleteConfirm = false
    @State private var busyMessage: String?
    
    // Status Alert
    @State private var alertMessage = ""
    @State private var showStatusAlert = false
    
        static func rootDirectory() -> URL {
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let root = docs.appendingPathComponent("Workspace", isDirectory: true)
        if !FileManager.default.fileExists(atPath: root.path) {
            try? FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
            let welcomeHTML = """
            <!DOCTYPE html>
            <html>
            <head>
              <meta name="viewport" content="width=device-width, initial-scale=1.0">
              <style>
                body { background: #0d0d12; color: #f2f2f7; font-family: -apple-system, sans-serif; padding: 24px; text-align: center; }
                .card { background: #1c1c24; border-radius: 16px; padding: 20px; border: 1px solid #2c2c38; }
                h1 { color: #a855f7; }
              </style>
            </head>
            <body>
              <div class="card">
                <h1>Developer Tools</h1>
                <p>Edit this HTML file or create your own files with any extension.</p>
              </div>
            </body>
            </html>
            """
            let sampleFile = root.appendingPathComponent("index.html")
            try? welcomeHTML.write(to: sampleFile, atomically: true, encoding: .utf8)
        }
        return root
    }
    
    
    private var isAtRoot: Bool {
        currentDirectory.standardizedFileURL == WorkspaceView.rootDirectory().standardizedFileURL
    }
    
    private var screenTitle: String {
        if showFavoritesOnly { return l10n.t("Favorites", "Избранное") }
        return isAtRoot ? appTitle : currentDirectory.lastPathComponent
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                theme.background.ignoresSafeArea()
                
                if items.isEmpty {
                    emptyState
                } else if viewMode == "grid" {
                    gridContent
                } else {
                    listContent
                }
                
                // Hidden navigation link for every viewer / editor
                NavigationLink(
                    destination: destinationView,
                    isActive: Binding(
                        get: { openedFile != nil },
                        set: { if !$0 { openedFile = nil; loadItems() } }
                    )
                ) { EmptyView() }
                
                if let busy = busyMessage {
                    ZStack {
                        Color.black.opacity(0.4).ignoresSafeArea()
                        VStack(spacing: 12) {
                            ProgressView()
                            Text(busy).font(.subheadline)
                        }
                        .padding(22)
                        .background(Color(UIColor.secondarySystemBackground))
                        .cornerRadius(14)
                    }
                }
            }
            .safeAreaInset(edge: .bottom) {
                if isSelecting { selectionBar }
            }
            .navigationTitle(screenTitle)
            .searchable(text: $searchText, prompt: l10n.t("Search files", "Поиск файлов"))
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    if !items.isEmpty || isSelecting {
                        Button(isSelecting ? l10n.done : l10n.selectFiles) {
                            isSelecting.toggle()
                            if !isSelecting { selectedItems.removeAll() }
                        }
                        .foregroundColor(accentColor)
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    if isSelecting {
                        Text("\(selectedItems.count)")
                            .font(.headline)
                            .foregroundColor(accentColor)
                    } else {
                        mainMenu
                    }
                }
            }
            .onAppear(perform: loadItems)
            .onChange(of: searchText) { _ in loadItems() }
            .onChange(of: sortKey) { _ in loadItems() }
            .onChange(of: sortAscending) { _ in loadItems() }
            .onChange(of: showHiddenFiles) { _ in loadItems() }
            .onChange(of: showFavoritesOnly) { _ in loadItems() }
            .sheet(isPresented: $showNewFileSheet) {
                NewFileSheetView(
                    l10n: l10n,
                    accentColor: accentColor,
                    fileName: $newFileName,
                    selectedTemplate: $selectedTemplate
                ) {
                    createNewFile()
                }
            }
            .sheet(item: $shareItems) { share in
                ActivityView(items: share.urls)
            }
            .sheet(item: $infoItem) { item in
                ItemInfoView(item: item, l10n: l10n, accentColor: accentColor)
            }
            .sheet(isPresented: $showTransferPicker) {
                FolderPickerSheet(
                    root: WorkspaceView.rootDirectory(),
                    startDirectory: currentDirectory,
                    excluded: transferURLs,
                    title: transferIsMove ? l10n.t("Move to…", "Переместить в…") : l10n.t("Copy to…", "Копировать в…"),
                    l10n: l10n,
                    accentColor: accentColor
                ) { destination in
                    performTransfer(to: destination)
                }
            }
            .alert(l10n.newFolder, isPresented: $showNewFolderAlert) {
                TextField(l10n.folderNamePrompt, text: $newFolderName)
                Button(l10n.create) { createNewFolder() }
                Button(l10n.cancel, role: .cancel) {}
            }
            .alert(l10n.rename, isPresented: $showRenameAlert) {
                TextField(l10n.newNamePrompt, text: $renameInput)
                Button(l10n.save) { performRename() }
                Button(l10n.cancel, role: .cancel) {}
            }
            .alert(l10n.archiveNameTitle, isPresented: $showArchiveAlert) {
                TextField(l10n.archiveNamePrompt, text: $archiveNameInput)
                Button(l10n.packBtn) { createArchiveFromSelection() }
                Button(l10n.cancel, role: .cancel) {}
            }
            .alert(l10n.delete + "?", isPresented: $showDeleteConfirm) {
                Button(l10n.delete, role: .destructive) { performDelete(deleteCandidates) }
                Button(l10n.cancel, role: .cancel) {}
            } message: {
                Text(deleteCandidates.count == 1
                     ? deleteCandidates[0].name
                     : l10n.t("\(deleteCandidates.count) items will be deleted", "Будет удалено элементов: \(deleteCandidates.count)"))
            }
            .alert(l10n.infoTitle, isPresented: $showStatusAlert) {
                Button(l10n.ok, role: .cancel) {}
            } message: {
                Text(alertMessage)
            }
            .fileImporter(isPresented: $showImporter, allowedContentTypes: [.item], allowsMultipleSelection: true) { result in
                handleImport(result: result)
            }
        }
        .navigationViewStyle(.stack)
    }
    
    // MARK: - Sub views
    private var emptyState: some View {
        VStack(spacing: 14) {
            Image(systemName: searchText.isEmpty ? "doc.badge.plus" : "magnifyingglass")
                .font(.system(size: 50))
                .foregroundColor(.secondary)
            Text(searchText.isEmpty ? l10n.emptyFolderTitle : l10n.t("Nothing found", "Ничего не найдено"))
                .font(.headline)
            if searchText.isEmpty {
                Text(l10n.emptyFolderSubtitle)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
            }
            if !isAtRoot && searchText.isEmpty {
                Button(action: goUpDirectory) {
                    Label(l10n.t("Go up", "Наверх"), systemImage: "arrow.up.doc.fill")
                }
                .foregroundColor(accentColor)
            }
        }
    }
    
    private var listContent: some View {
        List {
            if !isAtRoot && searchText.isEmpty && !showFavoritesOnly {
                Button(action: goUpDirectory) {
                    HStack {
                        Image(systemName: "arrow.up.doc.fill")
                            .foregroundColor(accentColor)
                        Text("..")
                            .font(.system(.body, design: .monospaced))
                    }
                }
                .listRowBackground(theme.rowBackground)
            }
            
            ForEach(items) { item in
                listRow(item)
                    .listRowBackground(theme.rowBackground)
            }
        }
        .listStyle(.insetGrouped)
        .themedScroll(theme)
        .refreshable { loadItems() }
    }
    
    private func listRow(_ item: WorkspaceItem) -> some View {
        HStack(spacing: 12) {
            if isSelecting {
                Image(systemName: selectedItems.contains(item.url) ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(selectedItems.contains(item.url) ? accentColor : .secondary)
                    .font(.title3)
            }
            
            ThumbnailView(item: item, side: 36, pixel: 120)
            
            VStack(alignment: .leading, spacing: 3) {
                HStack(spacing: 4) {
                    Text(item.name)
                        .font(.system(.body, design: .monospaced))
                        .lineLimit(1)
                    if isFavorite(item) {
                        Image(systemName: "star.fill")
                            .font(.caption2)
                            .foregroundColor(.yellow)
                    }
                }
                HStack(spacing: 8) {
                    Text(item.formattedSize)
                    Text(item.modifiedDate, style: .date)
                    if let badge = item.kindBadge {
                        Text(badge)
                            .padding(.horizontal, 5)
                            .padding(.vertical, 1)
                            .background(item.iconColor.opacity(0.2))
                            .foregroundColor(item.iconColor)
                            .cornerRadius(4)
                    }
                }
                .font(.caption2)
                .foregroundColor(.secondary)
            }
            
            Spacer()
            
            if !isSelecting {
                Image(systemName: item.trailingIcon)
                    .foregroundColor(item.kind == .audio || item.kind == .video ? .orange : .secondary)
                    .font(item.kind == .audio || item.kind == .video ? .title3 : .caption)
            }
        }
        .contentShape(Rectangle())
        .onTapGesture { handleTap(on: item) }
        .contextMenu { contextActions(for: item) }
    }
    
    private var gridContent: some View {
        ScrollView {
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 98), spacing: 12)], spacing: 14) {
                if !isAtRoot && searchText.isEmpty && !showFavoritesOnly {
                    Button(action: goUpDirectory) {
                        VStack(spacing: 6) {
                            Image(systemName: "arrow.up.doc.fill")
                                .font(.system(size: 34))
                                .foregroundColor(accentColor)
                                .frame(width: 88, height: 88)
                                .background(theme.card)
                                .cornerRadius(16)
                            Text("..").font(.caption)
                        }
                    }
                    .buttonStyle(.plain)
                }
                
                ForEach(items) { item in
                    gridCell(item)
                }
            }
            .padding(14)
        }
        .refreshable { loadItems() }
    }
    
    private func gridCell(_ item: WorkspaceItem) -> some View {
        VStack(spacing: 6) {
            ZStack(alignment: .topTrailing) {
                ThumbnailView(item: item, side: 88, pixel: 300)
                
                if isSelecting {
                    Image(systemName: selectedItems.contains(item.url) ? "checkmark.circle.fill" : "circle")
                        .foregroundColor(selectedItems.contains(item.url) ? accentColor : .white)
                        .background(Circle().fill(Color.black.opacity(0.25)))
                        .font(.title3)
                        .padding(4)
                } else if isFavorite(item) {
                    Image(systemName: "star.fill")
                        .font(.caption)
                        .foregroundColor(.yellow)
                        .padding(5)
                }
            }
            Text(item.name)
                .font(.caption)
                .lineLimit(2)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)
        }
        .contentShape(Rectangle())
        .onTapGesture { handleTap(on: item) }
        .contextMenu { contextActions(for: item) }
    }
    
    private var mainMenu: some View {
        Menu {
            Button {
                newFileName = "untitled.\(defaultFileExtension)"
                showNewFileSheet = true
            } label: {
                Label(l10n.newFile, systemImage: "doc.badge.plus")
            }
            
            Button {
                newFolderName = ""
                showNewFolderAlert = true
            } label: {
                Label(l10n.newFolder, systemImage: "folder.badge.plus")
            }
            
            Button {
                showImporter = true
            } label: {
                Label(l10n.importFile, systemImage: "square.and.arrow.down")
            }
            
            Divider()
            
            Menu {
                Picker(l10n.t("Sort by", "Сортировка"), selection: $sortKey) {
                    Text(l10n.t("Name", "Имя")).tag("name")
                    Text(l10n.t("Size", "Размер")).tag("size")
                    Text(l10n.t("Date", "Дата")).tag("date")
                    Text(l10n.t("Type", "Тип")).tag("type")
                }
                Toggle(l10n.t("Ascending", "По возрастанию"), isOn: $sortAscending)
            } label: {
                Label(l10n.t("Sort by", "Сортировка"), systemImage: "arrow.up.arrow.down")
            }
            
            Button {
                viewMode = (viewMode == "grid") ? "list" : "grid"
            } label: {
                Label(viewMode == "grid" ? l10n.t("Show as list", "Показать списком") : l10n.t("Show as grid", "Показать сеткой"),
                      systemImage: viewMode == "grid" ? "list.bullet" : "square.grid.2x2")
            }
            
            Toggle(l10n.t("Show hidden files", "Показывать скрытые файлы"), isOn: $showHiddenFiles)
            Toggle(l10n.t("Favorites only", "Только избранное"), isOn: $showFavoritesOnly)
        } label: {
            Image(systemName: "plus.circle.fill")
                .font(.title3)
                .foregroundColor(accentColor)
        }
    }
    
    @ViewBuilder
    private func contextActions(for item: WorkspaceItem) -> some View {
        Button {
            itemToRename = item
            renameInput = item.name
            showRenameAlert = true
        } label: {
            Label(l10n.rename, systemImage: "pencil")
        }
        
        Button { duplicate(item) } label: {
            Label(l10n.t("Duplicate", "Дублировать"), systemImage: "plus.square.on.square")
        }
        
        Button { startTransfer([item.url], move: true) } label: {
            Label(l10n.t("Move to…", "Переместить в…"), systemImage: "folder")
        }
        
        Button { startTransfer([item.url], move: false) } label: {
            Label(l10n.t("Copy to…", "Копировать в…"), systemImage: "doc.on.doc")
        }
        
        Button { toggleFavorite(item) } label: {
            Label(isFavorite(item) ? l10n.t("Remove from favorites", "Убрать из избранного") : l10n.t("Add to favorites", "В избранное"),
                  systemImage: isFavorite(item) ? "star.slash" : "star")
        }
        
        if item.kind == .archive {
            Button { extractHere(item) } label: {
                Label(l10n.t("Extract here", "Распаковать здесь"), systemImage: "archivebox")
            }
        }
        
        if !item.isDirectory {
            Button { shareItems = ShareItems(urls: [item.url]) } label: {
                Label(l10n.t("Share", "Поделиться"), systemImage: "square.and.arrow.up")
            }
        }
        
        Button { infoItem = item } label: {
            Label(l10n.infoTitle, systemImage: "info.circle")
        }
        
        Button(role: .destructive) {
            requestDelete([item])
        } label: {
            Label(l10n.delete, systemImage: "trash")
        }
    }
    
    private var selectionBar: some View {
        HStack {
            barButton("checkmark.circle", l10n.t("All", "Все")) {
                selectedItems = Set(items.map { $0.url })
            }
            barButton("square.and.arrow.up", l10n.t("Share", "Поделиться")) {
                let files = items.filter { selectedItems.contains($0.url) && !$0.isDirectory }.map { $0.url }
                if files.isEmpty {
                    alertMessage = l10n.selectAtLeastOneMsg
                    showStatusAlert = true
                } else {
                    shareItems = ShareItems(urls: files)
                }
            }
            barButton("folder", l10n.t("Move", "Переместить")) {
                guard !selectedItems.isEmpty else { return }
                startTransfer(Array(selectedItems), move: true)
            }
            barButton("archivebox.fill", l10n.packBtn) {
                if selectedItems.isEmpty {
                    alertMessage = l10n.selectAtLeastOneMsg
                    showStatusAlert = true
                } else {
                    archiveNameInput = "Archive.zip"
                    showArchiveAlert = true
                }
            }
            barButton("trash", l10n.delete, tint: .red) {
                let picked = items.filter { selectedItems.contains($0.url) }
                guard !picked.isEmpty else { return }
                requestDelete(picked)
            }
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 8)
        .background(.ultraThinMaterial)
    }
    
    private func barButton(_ icon: String, _ title: String, tint: Color? = nil, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            VStack(spacing: 3) {
                Image(systemName: icon).font(.title3)
                Text(title).font(.caption2)
            }
            .frame(maxWidth: .infinity)
            .foregroundColor(tint ?? accentColor)
        }
    }
    
    @ViewBuilder
    private var destinationView: some View {
        if let file = openedFile {
            FileDestinationView(
                file: file,
                extractDirectory: currentDirectory,
                l10n: l10n,
                accentColor: accentColor,
                onExtracted: { loadItems() }
            )
        }
    }
    
    // MARK: - Workspace Actions
    private func makeItem(from url: URL) -> WorkspaceItem? {
        let res = try? url.resourceValues(forKeys: [.isDirectoryKey, .fileSizeKey, .contentModificationDateKey])
        return WorkspaceItem(
            url: url,
            name: url.lastPathComponent,
            isDirectory: res?.isDirectory ?? false,
            size: Int64(res?.fileSize ?? 0),
            modifiedDate: res?.contentModificationDate ?? Date()
        )
    }
    
    private func loadItems() {
        let fm = FileManager.default
        let keys: [URLResourceKey] = [.isDirectoryKey, .fileSizeKey, .contentModificationDateKey]
        let options: FileManager.DirectoryEnumerationOptions = showHiddenFiles ? [] : [.skipsHiddenFiles]
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        var urls: [URL] = []
        
        if showFavoritesOnly {
            urls = favoriteURLs()
            if !query.isEmpty {
                urls = urls.filter { $0.lastPathComponent.localizedCaseInsensitiveContains(query) }
            }
        } else if !query.isEmpty {
            // Recursive search inside the current folder
            if let en = fm.enumerator(at: currentDirectory, includingPropertiesForKeys: keys, options: options) {
                for case let url as URL in en {
                    if url.lastPathComponent.localizedCaseInsensitiveContains(query) {
                        urls.append(url)
                        if urls.count >= 500 { break }
                    }
                }
            }
        } else {
            urls = (try? fm.contentsOfDirectory(at: currentDirectory, includingPropertiesForKeys: keys, options: options)) ?? []
        }
        
        items = sortItems(urls.compactMap { makeItem(from: $0) })
    }
    
    private func sortItems(_ list: [WorkspaceItem]) -> [WorkspaceItem] {
        list.sorted { a, b in
            if a.isDirectory != b.isDirectory { return a.isDirectory }
            let result: ComparisonResult
            switch sortKey {
            case "size":
                result = a.size == b.size ? .orderedSame : (a.size < b.size ? .orderedAscending : .orderedDescending)
            case "date":
                result = a.modifiedDate.compare(b.modifiedDate)
            case "type":
                let c = a.fileExtension.compare(b.fileExtension)
                result = c
            default:
                result = a.name.localizedCaseInsensitiveCompare(b.name)
            }
            if result == .orderedSame {
                return a.name.localizedCaseInsensitiveCompare(b.name) == .orderedAscending
            }
            return sortAscending ? result == .orderedAscending : result == .orderedDescending
        }
    }
    
    private func handleTap(on item: WorkspaceItem) {
        if isSelecting {
            Haptics.select()
            if selectedItems.contains(item.url) {
                selectedItems.remove(item.url)
            } else {
                selectedItems.insert(item.url)
            }
            return
        }
        
        Haptics.tap()
        
        if item.isDirectory {
            currentDirectory = item.url
            searchText = ""
            showFavoritesOnly = false
            loadItems()
        } else {
            // Gallery / playlist neighbours of the same kind, in the order they are shown
            let siblings = items.filter { $0.kind == item.kind && !$0.isDirectory }.map { $0.url }
            openedFile = OpenedFile(url: item.url, kind: item.kind, siblings: siblings)
        }
    }
    
    private func goUpDirectory() {
        guard !isAtRoot else { return }
        currentDirectory = currentDirectory.deletingLastPathComponent()
        loadItems()
    }
    
        private func createNewFile() {
        let trimmed = newFileName.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        let targetURL = currentDirectory.appendingPathComponent(trimmed)
        
        var initialText = ""
        switch selectedTemplate {
        case "HTML5":
            initialText = """
            <!DOCTYPE html>
            <html lang="en">
            <head>
              <meta charset="UTF-8">
              <meta name="viewport" content="width=device-width, initial-scale=1.0">
              <title>Page</title>
              <style>
                body { font-family: -apple-system, sans-serif; background: #111; color: #fff; padding: 20px; }
              </style>
            </head>
            <body>
              <h1>Hello World</h1>
            </body>
            </html>
            """
        case "JSON":
            initialText = "{\n  \"name\": \"DeveloperTools\",\n  \"version\": \"1.0.0\"\n}"
        case "Swift":
            initialText = "import Foundation\n\nprint(\"Hello from Developer Tools\")\n"
        case "Info.plist":
            initialText = """
            <?xml version="1.0" encoding="UTF-8"?>
            <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
            <plist version="1.0">
            <dict>
              <key>CFBundleName</key>
              <string>App</string>
            </dict>
            </plist>
            """
        default:
            initialText = ""
        }
        
        try? initialText.write(to: targetURL, atomically: true, encoding: .utf8)
        loadItems()
    }
    
    private func createNewFolder() {
        let trimmed = newFolderName.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        let folderURL = currentDirectory.appendingPathComponent(trimmed, isDirectory: true)
        try? FileManager.default.createDirectory(at: folderURL, withIntermediateDirectories: true)
        loadItems()
    }
    
    private func performRename() {
        guard let item = itemToRename else { return }
        let trimmed = renameInput.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty, trimmed != item.name else { return }
        let destURL = item.url.deletingLastPathComponent().appendingPathComponent(trimmed)
        try? FileManager.default.moveItem(at: item.url, to: destURL)
        itemToRename = nil
        loadItems()
    }
    
    private func createArchiveFromSelection() {
        let trimmedName = archiveNameInput.trimmingCharacters(in: .whitespacesAndNewlines)
        let finalName = trimmedName.isEmpty ? "Archive.zip" : trimmedName
        let tempStaging = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString, isDirectory: true)
        
        do {
            try FileManager.default.createDirectory(at: tempStaging, withIntermediateDirectories: true)
            for itemURL in selectedItems {
                let target = tempStaging.appendingPathComponent(itemURL.lastPathComponent)
                try FileManager.default.copyItem(at: itemURL, to: target)
            }
            
            var coordinatorError: NSError?
            var copyError: Error?
            let coordinator = NSFileCoordinator()
            coordinator.coordinate(readingItemAt: tempStaging, options: .forUploading, error: &coordinatorError) { zippedURL in
                let destURL = currentDirectory.appendingPathComponent(finalName)
                do {
                    if FileManager.default.fileExists(atPath: destURL.path) {
                        try FileManager.default.removeItem(at: destURL)
                    }
                    try FileManager.default.copyItem(at: zippedURL, to: destURL)
                } catch {
                    copyError = error
                }
            }
            
            try? FileManager.default.removeItem(at: tempStaging)
            
            if copyError == nil && coordinatorError == nil {
                isSelecting = false
                selectedItems.removeAll()
                loadItems()
                alertMessage = l10n.archiveCreatedMsg + finalName
                showStatusAlert = true
            }
        } catch {
            alertMessage = error.localizedDescription
            showStatusAlert = true
        }
    }
    
    
    // MARK: Delete / duplicate / transfer
    private func requestDelete(_ list: [WorkspaceItem]) {
        if confirmBeforeDelete {
            deleteCandidates = list
            showDeleteConfirm = true
        } else {
            performDelete(list)
        }
    }
    
    private func performDelete(_ list: [WorkspaceItem]) {
        for item in list {
            try? FileManager.default.removeItem(at: item.url)
            selectedItems.remove(item.url)
            removeFavorite(path: relPath(item.url))
        }
        Haptics.success()
        loadItems()
    }
    
    private func duplicate(_ item: WorkspaceItem) {
        let dir = item.url.deletingLastPathComponent()
        let copyName = (item.isDirectory || item.fileExtension.isEmpty)
            ? item.name + " copy"
            : (item.name as NSString).deletingPathExtension + " copy." + item.fileExtension
        let dest = FileUtils.uniqueURL(in: dir, name: copyName)
        do {
            try FileManager.default.copyItem(at: item.url, to: dest)
            Haptics.success()
        } catch {
            alertMessage = error.localizedDescription
            showStatusAlert = true
        }
        loadItems()
    }
    
    private func startTransfer(_ urls: [URL], move: Bool) {
        transferURLs = urls
        transferIsMove = move
        showTransferPicker = true
    }
    
    private func performTransfer(to destination: URL) {
        var failed: String?
        for url in transferURLs {
            let target = FileUtils.uniqueURL(in: destination, name: url.lastPathComponent)
            if url.deletingLastPathComponent().standardizedFileURL == destination.standardizedFileURL && transferIsMove { continue }
            do {
                if transferIsMove {
                    try FileManager.default.moveItem(at: url, to: target)
                } else {
                    try FileManager.default.copyItem(at: url, to: target)
                }
            } catch {
                failed = error.localizedDescription
            }
        }
        transferURLs = []
        isSelecting = false
        selectedItems.removeAll()
        loadItems()
        if let failed = failed {
            alertMessage = failed
            showStatusAlert = true
        } else {
            Haptics.success()
        }
    }
    
    private func handleImport(result: Result<[URL], Error>) {
        guard case .success(let urls) = result else { return }
        for url in urls {
            let access = url.startAccessingSecurityScopedResource()
            defer { if access { url.stopAccessingSecurityScopedResource() } }
            let dest = currentDirectory.appendingPathComponent(url.lastPathComponent)
            try? FileManager.default.removeItem(at: dest)
            try? FileManager.default.copyItem(at: url, to: dest)
        }
        loadItems()
    }
    
    // MARK: Archive extraction (ZIP / IPA)
    private func extractHere(_ item: WorkspaceItem) {
        busyMessage = l10n.t("Extracting…", "Распаковка…")
        let parent = item.url.deletingLastPathComponent()
        let folderName = item.url.deletingPathExtension().lastPathComponent
        let source = item.url
        Task { @MainActor in
            do {
                let destination = FileUtils.uniqueURL(in: parent, name: folderName)
                let count = try await Task.detached(priority: .userInitiated) { () throws -> Int in
                    let archive = try ZipArchive(url: source)
                    return try archive.extractAll(to: destination)
                }.value
                busyMessage = nil
                loadItems()
                Haptics.success()
                alertMessage = l10n.t("Extracted \(count) items to “\(destination.lastPathComponent)”",
                                      "Распаковано элементов: \(count) → «\(destination.lastPathComponent)»")
                showStatusAlert = true
            } catch {
                busyMessage = nil
                alertMessage = error.localizedDescription
                showStatusAlert = true
            }
        }
    }
    
    // MARK: Favorites
    private var favorites: Set<String> {
        Set(favoritesRaw.split(separator: "\n").map(String.init))
    }
    
    private func relPath(_ url: URL) -> String {
        let root = WorkspaceView.rootDirectory().standardizedFileURL.path
        let path = url.standardizedFileURL.path
        return path.hasPrefix(root) ? String(path.dropFirst(root.count)) : path
    }
    
    private func isFavorite(_ item: WorkspaceItem) -> Bool {
        favorites.contains(relPath(item.url))
    }
    
    private func toggleFavorite(_ item: WorkspaceItem) {
        var set = favorites
        let key = relPath(item.url)
        if set.contains(key) { set.remove(key) } else { set.insert(key) }
        favoritesRaw = set.sorted().joined(separator: "\n")
        Haptics.tap()
        if showFavoritesOnly { loadItems() }
    }
    
    private func removeFavorite(path: String) {
        var set = favorites
        if set.remove(path) != nil {
            favoritesRaw = set.sorted().joined(separator: "\n")
        }
    }
    
    private func favoriteURLs() -> [URL] {
        let root = WorkspaceView.rootDirectory()
        return favorites
            .map { root.appendingPathComponent(String($0.drop(while: { $0 == "/" }))) }
            .filter { FileManager.default.fileExists(atPath: $0.path) }
    }
}

// MARK: - New File Sheet
struct NewFileSheetView: View {
    let l10n: L10n
    let accentColor: Color
    @Binding var fileName: String
    @Binding var selectedTemplate: String
    let onCreate: () -> Void
    @Environment(\.dismiss) private var dismiss
    
    let templates = ["Empty", "HTML5", "JSON", "Swift", "Info.plist"]
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text(l10n.newFile)) {
                    TextField(l10n.fileNamePrompt, text: $fileName)
                        .autocapitalization(.none)
                        .disableAutocorrection(true)
                        .font(.system(.body, design: .monospaced))
                }
                
                Section(header: Text(l10n.templateLabel)) {
                    Picker(l10n.templateLabel, selection: $selectedTemplate) {
                        ForEach(templates, id: \.self) { tpl in
                            Text(tpl).tag(tpl)
                        }
                    }
                    .pickerStyle(.segmented)
                }
            }
            .navigationTitle(l10n.newFile)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(l10n.cancel) { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(l10n.create) {
                        onCreate()
                        dismiss()
                    }
                    .foregroundColor(accentColor)
                }
            }
        }
    }
}

// MARK: - Code Editor & HTML Live Preview
struct CodeEditorView: View {
    let fileURL: URL
    let l10n: L10n
    let accentColor: Color
    
    @Environment(\.appTheme) private var theme
    
    @AppStorage("editorFontSize") private var editorFontSize: Double = 14.0
    @AppStorage("editorTabSpaces") private var editorTabSpaces: Int = 4
    @AppStorage("editorAutoSave") private var editorAutoSave: Bool = true
    @AppStorage("editorShowLineCount") private var editorShowLineCount: Bool = true
    @AppStorage("webEnableJS") private var webEnableJS: Bool = true
    @AppStorage("webCustomUserAgent") private var webCustomUserAgent: String = ""
    
    @State private var textContent: String = ""
    @State private var savedContent: String = ""
    @State private var showWebPreview = false
    @State private var showFind = false
    @State private var shareItems: ShareItems?
    @State private var tooLarge = false
    @State private var loaded = false
    @State private var errorMessage: String?
    
    private let quickSnippets = ["<div>", "</div>", "<style>", "<script>", "<h1>", "<p>", "{ }", "() => "]
    private let maxEditableBytes = 3_000_000
    
    private var isDirty: Bool { loaded && textContent != savedContent }
    
    var body: some View {
        VStack(spacing: 0) {
            if tooLarge {
                VStack(spacing: 14) {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .font(.system(size: 44))
                        .foregroundColor(.orange)
                    Text(l10n.t("File is too large for the text editor", "Файл слишком большой для текстового редактора"))
                        .font(.headline)
                        .multilineTextAlignment(.center)
                    Button(l10n.t("Open anyway", "Всё равно открыть")) {
                        tooLarge = false
                        loadFile(force: true)
                    }
                    .foregroundColor(accentColor)
                    Button(l10n.t("Share", "Поделиться")) {
                        shareItems = ShareItems(urls: [fileURL])
                    }
                    .foregroundColor(accentColor)
                }
                .padding()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                // Quick Tag Bar
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        Button("TAB") {
                            textContent += String(repeating: " ", count: editorTabSpaces)
                        }
                        .font(.system(size: 12, weight: .bold, design: .monospaced))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(accentColor.opacity(0.2))
                        .foregroundColor(accentColor)
                        .cornerRadius(6)
                        
                        ForEach(quickSnippets, id: \.self) { snippet in
                            Button(snippet) {
                                textContent += snippet
                            }
                            .font(.system(size: 12, design: .monospaced))
                            .padding(.horizontal, 8)
                            .padding(.vertical, 6)
                            .background(Color(UIColor.secondarySystemBackground))
                            .cornerRadius(6)
                        }
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                }
                .background(theme.card)
                
                TextEditor(text: $textContent)
                    .font(.system(size: CGFloat(editorFontSize), design: .monospaced))
                    .autocapitalization(.none)
                    .disableAutocorrection(true)
                    .padding(8)
                    .themedScroll(theme)
                
                if editorShowLineCount {
                    HStack {
                        let lines = textContent.components(separatedBy: "\n").count
                        Text("Lines: \(lines) | Chars: \(textContent.count)")
                            .font(.caption2)
                            .foregroundColor(.secondary)
                        if isDirty {
                            Text("● " + l10n.t("unsaved", "не сохранено"))
                                .font(.caption2)
                                .foregroundColor(.orange)
                        }
                        Spacer()
                        Text(fileURL.pathExtension.uppercased())
                            .font(.caption2)
                            .foregroundColor(accentColor)
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(theme.card)
                }
            }
        }
        .background(theme.background.ignoresSafeArea())
        .navigationTitle(fileURL.lastPathComponent)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItemGroup(placement: .navigationBarTrailing) {
                Button(action: {
                    saveFile()
                    showWebPreview = true
                }) {
                    Image(systemName: "play.fill")
                        .foregroundColor(.green)
                }
                
                Button(l10n.save) {
                    saveFile()
                    Haptics.success()
                }
                .foregroundColor(accentColor)
                
                Menu {
                    Button { showFind = true } label: {
                        Label(l10n.t("Find & Replace", "Найти и заменить"), systemImage: "magnifyingglass")
                    }
                    Button {
                        let stamp = ISO8601DateFormatter().string(from: Date())
                        textContent += stamp
                    } label: {
                        Label(l10n.t("Insert date & time", "Вставить дату и время"), systemImage: "calendar")
                    }
                    if fileURL.pathExtension.lowercased() == "json" {
                        Button { formatJSON() } label: {
                            Label(l10n.t("Format JSON", "Форматировать JSON"), systemImage: "curlybraces")
                        }
                    }
                    Button { loadFile(force: true) } label: {
                        Label(l10n.t("Reload from disk", "Перезагрузить с диска"), systemImage: "arrow.clockwise")
                    }
                    Button {
                        saveFile()
                        shareItems = ShareItems(urls: [fileURL])
                    } label: {
                        Label(l10n.t("Share", "Поделиться"), systemImage: "square.and.arrow.up")
                    }
                } label: {
                    Image(systemName: "ellipsis.circle")
                        .foregroundColor(accentColor)
                }
            }
        }
        .onAppear { loadFile(force: false) }
        .onDisappear {
            if editorAutoSave && loaded && !tooLarge {
                saveFile()
            }
        }
        .sheet(isPresented: $showWebPreview) {
            HTMLPreviewSheet(
                htmlContent: textContent,
                baseURL: fileURL.deletingLastPathComponent(),
                enableJS: webEnableJS,
                customUserAgent: webCustomUserAgent,
                l10n: l10n
            )
        }
        .sheet(isPresented: $showFind) {
            FindReplaceSheet(text: $textContent, l10n: l10n, accentColor: accentColor)
        }
        .sheet(item: $shareItems) { share in
            ActivityView(items: share.urls)
        }
        .alert(l10n.infoTitle, isPresented: Binding(get: { errorMessage != nil }, set: { if !$0 { errorMessage = nil } })) {
            Button(l10n.ok, role: .cancel) {}
        } message: {
            Text(errorMessage ?? "")
        }
    }
    
    private func loadFile(force: Bool) {
        let size = (try? fileURL.resourceValues(forKeys: [.fileSizeKey]).fileSize) ?? 0
        if !force && size > maxEditableBytes {
            tooLarge = true
            return
        }
        if let text = try? String(contentsOf: fileURL, encoding: .utf8) {
            textContent = text
        } else if let data = try? Data(contentsOf: fileURL) {
            textContent = String(decoding: data, as: UTF8.self)
        }
        savedContent = textContent
        loaded = true
    }
    
    private func saveFile() {
        guard loaded else { return }
        try? textContent.write(to: fileURL, atomically: true, encoding: .utf8)
        savedContent = textContent
    }
    
    private func formatJSON() {
        guard let data = textContent.data(using: .utf8),
              let obj = try? JSONSerialization.jsonObject(with: data),
              let pretty = try? JSONSerialization.data(withJSONObject: obj, options: [.prettyPrinted, .sortedKeys]),
              let str = String(data: pretty, encoding: .utf8) else {
            errorMessage = "Invalid JSON"
            return
        }
        textContent = str
    }
}

struct FindReplaceSheet: View {
    @Binding var text: String
    let l10n: L10n
    let accentColor: Color
    @Environment(\.dismiss) private var dismiss
    
    @State private var findText = ""
    @State private var replaceText = ""
    @State private var caseSensitive = false
    
    private var matchCount: Int {
        guard !findText.isEmpty else { return 0 }
        let options: String.CompareOptions = caseSensitive ? [] : [.caseInsensitive]
        var count = 0
        var searchRange = text.startIndex..<text.endIndex
        while let found = text.range(of: findText, options: options, range: searchRange) {
            count += 1
            searchRange = found.upperBound..<text.endIndex
        }
        return count
    }
    
    var body: some View {
        NavigationView {
            Form {
                Section {
                    TextField(l10n.t("Find", "Найти"), text: $findText)
                        .autocapitalization(.none)
                        .disableAutocorrection(true)
                    TextField(l10n.t("Replace with", "Заменить на"), text: $replaceText)
                        .autocapitalization(.none)
                        .disableAutocorrection(true)
                    Toggle(l10n.t("Case sensitive", "Учитывать регистр"), isOn: $caseSensitive)
                }
                
                Section {
                    HStack {
                        Text(l10n.t("Matches", "Совпадений"))
                        Spacer()
                        Text("\(matchCount)").foregroundColor(.secondary)
                    }
                    Button(l10n.t("Replace all", "Заменить всё")) {
                        guard !findText.isEmpty else { return }
                        text = text.replacingOccurrences(
                            of: findText,
                            with: replaceText,
                            options: caseSensitive ? [] : [.caseInsensitive]
                        )
                        Haptics.success()
                    }
                    .foregroundColor(accentColor)
                    .disabled(matchCount == 0)
                }
            }
            .navigationTitle(l10n.t("Find & Replace", "Найти и заменить"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button(l10n.done) { dismiss() }
                }
            }
        }
    }
}

struct HTMLPreviewSheet: View {
    let htmlContent: String
    let baseURL: URL
    let enableJS: Bool
    let customUserAgent: String
    let l10n: L10n
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            WebViewWrapper(
                html: htmlContent,
                baseURL: baseURL,
                enableJS: enableJS,
                customUserAgent: customUserAgent
            )
            .navigationTitle("WebKit Preview")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button(l10n.done) { dismiss() }
                }
            }
        }
    }
}

struct WebViewWrapper: UIViewRepresentable {
    let html: String
    let baseURL: URL
    let enableJS: Bool
    let customUserAgent: String
    
    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.defaultWebpagePreferences.allowsContentJavaScript = enableJS
        let webView = WKWebView(frame: .zero, configuration: config)
        if !customUserAgent.trimmingCharacters(in: .whitespaces).isEmpty {
            webView.customUserAgent = customUserAgent
        }
        return webView
    }
    
    func updateUIView(_ uiView: WKWebView, context: Context) {
        uiView.loadHTMLString(html, baseURL: baseURL)
    }
}

// MARK: - Audio session (needed so MP3 / audio actually plays, even in silent mode)
enum AudioSessionHelper {
    static func activate() {
        let session = AVAudioSession.sharedInstance()
        try? session.setCategory(.playback, mode: .default, options: [])
        try? session.setActive(true)
    }
}

func formatTime(_ seconds: Double) -> String {
    guard seconds.isFinite, seconds >= 0 else { return "0:00" }
    let total = Int(seconds)
    let h = total / 3600
    let m = (total % 3600) / 60
    let s = total % 60
    return h > 0 ? String(format: "%d:%02d:%02d", h, m, s) : String(format: "%d:%02d", m, s)
}

// MARK: - Native Video Player (AVPlayerViewController: controls, speed, PiP, AirPlay)
struct AVPlayerControllerView: UIViewControllerRepresentable {
    let player: AVPlayer
    
    func makeUIViewController(context: Context) -> AVPlayerViewController {
        let vc = AVPlayerViewController()
        vc.player = player
        vc.allowsPictureInPicturePlayback = true
        vc.entersFullScreenWhenPlaybackBegins = false
        return vc
    }
    
    func updateUIViewController(_ vc: AVPlayerViewController, context: Context) {
        if vc.player !== player { vc.player = player }
    }
}

struct VideoPlayerScreen: View {
    let fileURL: URL
    let l10n: L10n
    @AppStorage("mediaAutoplay") private var autoplay: Bool = true
    @State private var player: AVPlayer?
    @State private var unsupported = false
    @State private var shareItems: ShareItems?
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            if unsupported {
                VStack(spacing: 12) {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .font(.system(size: 44))
                        .foregroundColor(.orange)
                    Text(l10n.t("This video format can't be played by iOS natively (.\(fileURL.pathExtension.lowercased()))",
                                "Этот формат видео iOS не воспроизводит нативно (.\(fileURL.pathExtension.lowercased()))"))
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 30)
                    Button(l10n.t("Share", "Поделиться")) { shareItems = ShareItems(urls: [fileURL]) }
                }
            } else if let player = player {
                AVPlayerControllerView(player: player)
                    .ignoresSafeArea(edges: .bottom)
            } else {
                ProgressView().tint(.white)
            }
        }
        .navigationTitle(fileURL.lastPathComponent)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button { shareItems = ShareItems(urls: [fileURL]) } label: {
                    Image(systemName: "square.and.arrow.up")
                }
            }
        }
        .sheet(item: $shareItems) { share in
            ActivityView(items: share.urls)
        }
        .task { await prepare() }
        .onDisappear {
            player?.pause()
            player = nil
        }
    }
    
    private func prepare() async {
        AudioSessionHelper.activate()
        let asset = AVURLAsset(url: fileURL)
        let playable = (try? await asset.load(.isPlayable)) ?? false
        guard playable else {
            unsupported = true
            return
        }
        let avPlayer = AVPlayer(playerItem: AVPlayerItem(asset: asset))
        player = avPlayer
        if autoplay { avPlayer.play() }
    }
}

// MARK: - Audio engine (MP3, M4A, WAV, AAC, FLAC, CAF, AIFF …)
final class AudioController: ObservableObject {
    @Published private(set) var playlist: [URL] = []
    @Published private(set) var index = 0
    @Published private(set) var isPlaying = false
    @Published private(set) var currentTime: Double = 0
    @Published private(set) var duration: Double = 0
    @Published private(set) var failed = false
    @Published private(set) var title = ""
    @Published private(set) var artist = ""
    @Published private(set) var artwork: UIImage?
    @Published var rate: Float = 1.0 {
        didSet { if isPlaying { player?.rate = rate } }
    }
    @Published var shuffle = false
    @Published var repeatMode = 0 // 0 = off, 1 = all, 2 = one
    
    private var player: AVPlayer?
    private var timeObserver: Any?
    private var endObserver: NSObjectProtocol?
    private var statusObservation: NSKeyValueObservation?
    
    func setup(urls: [URL], start: URL, autoplay: Bool) {
        guard playlist.isEmpty else { return }
        AudioSessionHelper.activate()
        playlist = urls.isEmpty ? [start] : urls
        configureRemoteCommands()
        load(at: playlist.firstIndex(of: start) ?? 0, autoplay: autoplay)
    }
    
    func load(at newIndex: Int, autoplay: Bool) {
        teardownPlayer()
        guard playlist.indices.contains(newIndex) else { return }
        index = newIndex
        failed = false
        currentTime = 0
        duration = 0
        artwork = nil
        artist = ""
        let url = playlist[newIndex]
        title = url.deletingPathExtension().lastPathComponent
        
        let asset = AVURLAsset(url: url)
        let item = AVPlayerItem(asset: asset)
        let avPlayer = AVPlayer(playerItem: item)
        player = avPlayer
        
        statusObservation = item.observe(\.status, options: [.new]) { [weak self] observed, _ in
            DispatchQueue.main.async {
                guard let self = self else { return }
                switch observed.status {
                case .failed:
                    self.failed = true
                    self.isPlaying = false
                case .readyToPlay:
                    let d = observed.duration.seconds
                    self.duration = d.isFinite ? d : 0
                    self.updateNowPlaying()
                default:
                    break
                }
            }
        }
        
        timeObserver = avPlayer.addPeriodicTimeObserver(forInterval: CMTime(seconds: 0.25, preferredTimescale: 600), queue: .main) { [weak self] time in
            guard let self = self else { return }
            let s = time.seconds
            self.currentTime = s.isFinite ? s : 0
        }
        
        endObserver = NotificationCenter.default.addObserver(forName: .AVPlayerItemDidPlayToEndTime, object: item, queue: .main) { [weak self] _ in
            self?.trackEnded()
        }
        
        loadMetadata(asset)
        if autoplay { play() } else { isPlaying = false }
    }
    
    func play() {
        guard let player = player else { return }
        player.play()
        player.rate = rate
        isPlaying = true
        updateNowPlaying()
    }
    
    func pause() {
        player?.pause()
        isPlaying = false
        updateNowPlaying()
    }
    
    func toggle() {
        isPlaying ? pause() : play()
    }
    
    func seek(to seconds: Double) {
        let t = max(0, min(seconds, duration > 0 ? duration : seconds))
        player?.seek(to: CMTime(seconds: t, preferredTimescale: 600), toleranceBefore: .zero, toleranceAfter: .zero)
        currentTime = t
        updateNowPlaying()
    }
    
    func skip(by delta: Double) {
        seek(to: currentTime + delta)
    }
    
    func next() {
        guard !playlist.isEmpty else { return }
        if shuffle && playlist.count > 1 {
            var candidate = index
            while candidate == index { candidate = Int.random(in: 0..<playlist.count) }
            load(at: candidate, autoplay: true)
        } else if index + 1 < playlist.count {
            load(at: index + 1, autoplay: true)
        } else if repeatMode == 1 {
            load(at: 0, autoplay: true)
        } else {
            pause()
            seek(to: 0)
        }
    }
    
    func previous() {
        if currentTime > 3 || index == 0 {
            seek(to: 0)
        } else {
            load(at: index - 1, autoplay: true)
        }
    }
    
    private func trackEnded() {
        if repeatMode == 2 {
            seek(to: 0)
            play()
            return
        }
        let hasNext = shuffle ? playlist.count > 1 : (index + 1 < playlist.count || repeatMode == 1)
        if hasNext {
            next()
        } else {
            isPlaying = false
            seek(to: 0)
            player?.pause()
        }
    }
    
    private func loadMetadata(_ asset: AVURLAsset) {
        Task { [weak self] in
            guard let metadata = try? await asset.load(.commonMetadata) else { return }
            var newTitle: String?
            var newArtist: String?
            var newArtwork: UIImage?
            for item in metadata {
                if item.commonKey == .commonKeyTitle {
                    newTitle = try? await item.load(.stringValue)
                } else if item.commonKey == .commonKeyArtist {
                    newArtist = try? await item.load(.stringValue)
                } else if item.commonKey == .commonKeyArtwork, let data = try? await item.load(.dataValue) {
                    newArtwork = UIImage(data: data)
                }
            }
            await MainActor.run {
                guard let self = self,
                      self.playlist.indices.contains(self.index),
                      self.playlist[self.index] == asset.url else { return }
                if let t = newTitle, !t.isEmpty { self.title = t }
                if let a = newArtist { self.artist = a }
                self.artwork = newArtwork
                self.updateNowPlaying()
            }
        }
    }
    
    // Lock-screen / Control Center integration
    private func configureRemoteCommands() {
        let center = MPRemoteCommandCenter.shared()
        center.playCommand.addTarget { [weak self] _ in self?.play(); return .success }
        center.pauseCommand.addTarget { [weak self] _ in self?.pause(); return .success }
        center.togglePlayPauseCommand.addTarget { [weak self] _ in self?.toggle(); return .success }
        center.nextTrackCommand.addTarget { [weak self] _ in self?.next(); return .success }
        center.previousTrackCommand.addTarget { [weak self] _ in self?.previous(); return .success }
        center.changePlaybackPositionCommand.addTarget { [weak self] event in
            if let e = event as? MPChangePlaybackPositionCommandEvent { self?.seek(to: e.positionTime) }
            return .success
        }
    }
    
    private func updateNowPlaying() {
        var info: [String: Any] = [
            MPMediaItemPropertyTitle: title,
            MPMediaItemPropertyArtist: artist,
            MPNowPlayingInfoPropertyElapsedPlaybackTime: currentTime,
            MPMediaItemPropertyPlaybackDuration: duration,
            MPNowPlayingInfoPropertyPlaybackRate: isPlaying ? Double(rate) : 0.0
        ]
        if let art = artwork {
            info[MPMediaItemPropertyArtwork] = MPMediaItemArtwork(boundsSize: art.size) { _ in art }
        }
        MPNowPlayingInfoCenter.default().nowPlayingInfo = info
    }
    
    private func teardownPlayer() {
        if let obs = timeObserver { player?.removeTimeObserver(obs) }
        timeObserver = nil
        if let end = endObserver { NotificationCenter.default.removeObserver(end) }
        endObserver = nil
        statusObservation?.invalidate()
        statusObservation = nil
        player?.pause()
        player = nil
    }
    
    func stop() {
        teardownPlayer()
        isPlaying = false
        let center = MPRemoteCommandCenter.shared()
        [center.playCommand, center.pauseCommand, center.togglePlayPauseCommand,
         center.nextTrackCommand, center.previousTrackCommand].forEach { $0.removeTarget(nil) }
        center.changePlaybackPositionCommand.removeTarget(nil)
        MPNowPlayingInfoCenter.default().nowPlayingInfo = nil
    }
}

struct AudioPlayerView: View {
    let urls: [URL]
    let start: URL
    let l10n: L10n
    let accentColor: Color
    
    @Environment(\.appTheme) private var theme
    @AppStorage("mediaAutoplay") private var autoplay: Bool = true
    @StateObject private var controller = AudioController()
    @State private var isScrubbing = false
    @State private var scrubValue: Double = 0
    @State private var shareItems: ShareItems?
    
    var body: some View {
        ScrollView {
            VStack(spacing: 22) {
                // Artwork
                ZStack {
                    if let art = controller.artwork {
                        Image(uiImage: art)
                            .resizable()
                            .scaledToFill()
                    } else {
                        LinearGradient(colors: [accentColor.opacity(0.9), accentColor.opacity(0.35)], startPoint: .topLeading, endPoint: .bottomTrailing)
                        Image(systemName: "music.note")
                            .font(.system(size: 84))
                            .foregroundColor(.white.opacity(0.9))
                    }
                }
                .frame(width: 260, height: 260)
                .clipShape(RoundedRectangle(cornerRadius: 24))
                .shadow(color: .black.opacity(0.25), radius: 14, y: 8)
                .scaleEffect(controller.isPlaying ? 1.0 : 0.92)
                .animation(.spring(response: 0.4, dampingFraction: 0.7), value: controller.isPlaying)
                .padding(.top, 24)
                
                VStack(spacing: 4) {
                    Text(controller.title)
                        .font(.title3.bold())
                        .multilineTextAlignment(.center)
                    if !controller.artist.isEmpty {
                        Text(controller.artist).foregroundColor(.secondary)
                    }
                    if controller.failed {
                        Text(l10n.t("This audio format can't be played by iOS natively",
                                    "Этот аудиоформат iOS не воспроизводит нативно"))
                            .font(.footnote)
                            .foregroundColor(.red)
                            .multilineTextAlignment(.center)
                    }
                }
                .padding(.horizontal)
                
                // Progress
                VStack(spacing: 4) {
                    Slider(
                        value: Binding(
                            get: { isScrubbing ? scrubValue : controller.currentTime },
                            set: { scrubValue = $0 }
                        ),
                        in: 0...max(controller.duration, 1),
                        onEditingChanged: { editing in
                            isScrubbing = editing
                            if !editing { controller.seek(to: scrubValue) }
                        }
                    )
                    HStack {
                        Text(formatTime(isScrubbing ? scrubValue : controller.currentTime))
                        Spacer()
                        Text("-" + formatTime(max(controller.duration - (isScrubbing ? scrubValue : controller.currentTime), 0)))
                    }
                    .font(.caption2.monospacedDigit())
                    .foregroundColor(.secondary)
                }
                .padding(.horizontal, 28)
                
                // Transport controls
                HStack(spacing: 26) {
                    Button { controller.shuffle.toggle(); Haptics.select() } label: {
                        Image(systemName: "shuffle")
                            .foregroundColor(controller.shuffle ? accentColor : .secondary)
                    }
                    Button { controller.skip(by: -15) } label: {
                        Image(systemName: "gobackward.15").font(.title2)
                    }
                    Button { controller.previous() } label: {
                        Image(systemName: "backward.fill").font(.title)
                    }
                    Button { controller.toggle(); Haptics.tap() } label: {
                        Image(systemName: controller.isPlaying ? "pause.circle.fill" : "play.circle.fill")
                            .font(.system(size: 66))
                    }
                    Button { controller.next() } label: {
                        Image(systemName: "forward.fill").font(.title)
                    }
                    Button { controller.skip(by: 15) } label: {
                        Image(systemName: "goforward.15").font(.title2)
                    }
                    Button { controller.repeatMode = (controller.repeatMode + 1) % 3; Haptics.select() } label: {
                        Image(systemName: controller.repeatMode == 2 ? "repeat.1" : "repeat")
                            .foregroundColor(controller.repeatMode == 0 ? .secondary : accentColor)
                    }
                }
                .foregroundColor(accentColor)
                .buttonStyle(.plain)
                
                // Speed
                Menu {
                    ForEach([0.5, 0.75, 1.0, 1.25, 1.5, 2.0], id: \.self) { r in
                        Button {
                            controller.rate = Float(r)
                        } label: {
                            Text(String(format: "%gx", r))
                        }
                    }
                } label: {
                    Label(String(format: "%gx", Double(controller.rate)), systemImage: "speedometer")
                        .font(.subheadline)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 7)
                        .background(accentColor.opacity(0.15))
                        .cornerRadius(10)
                }
                .foregroundColor(accentColor)
                
                // Playlist (all audio files of the folder)
                if controller.playlist.count > 1 {
                    VStack(alignment: .leading, spacing: 0) {
                        Text(l10n.t("Playlist", "Плейлист"))
                            .font(.headline)
                            .padding(.bottom, 8)
                        ForEach(Array(controller.playlist.enumerated()), id: \.offset) { i, url in
                            Button {
                                controller.load(at: i, autoplay: true)
                            } label: {
                                HStack(spacing: 10) {
                                    Image(systemName: i == controller.index ? "speaker.wave.2.fill" : "music.note")
                                        .foregroundColor(i == controller.index ? accentColor : .secondary)
                                        .frame(width: 22)
                                    Text(url.deletingPathExtension().lastPathComponent)
                                        .lineLimit(1)
                                        .foregroundColor(i == controller.index ? accentColor : .primary)
                                    Spacer()
                                }
                                .padding(.vertical, 9)
                            }
                            .buttonStyle(.plain)
                            Divider()
                        }
                    }
                    .padding()
                    .background(theme.card)
                    .cornerRadius(16)
                    .padding(.horizontal)
                }
            }
            .padding(.bottom, 30)
        }
        .background(theme.background.ignoresSafeArea())
        .navigationTitle(l10n.t("Now Playing", "Сейчас играет"))
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    shareItems = ShareItems(urls: [controller.playlist.indices.contains(controller.index) ? controller.playlist[controller.index] : start])
                } label: {
                    Image(systemName: "square.and.arrow.up")
                }
            }
        }
        .sheet(item: $shareItems) { share in
            ActivityView(items: share.urls)
        }
        .onAppear { controller.setup(urls: urls, start: start, autoplay: autoplay) }
        .onDisappear { controller.stop() }
    }
}

// MARK: - Photo viewer (zoom, swipe between photos, GIF, HEIC, WebP, slideshow)
struct ZoomableImage: UIViewRepresentable {
    let url: URL
    
    func makeCoordinator() -> Coordinator { Coordinator() }
    
    func makeUIView(context: Context) -> UIScrollView {
        let scroll = UIScrollView()
        scroll.delegate = context.coordinator
        scroll.minimumZoomScale = 1
        scroll.maximumZoomScale = 6
        scroll.showsHorizontalScrollIndicator = false
        scroll.showsVerticalScrollIndicator = false
        scroll.bouncesZoom = true
        scroll.backgroundColor = .clear
        
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.isUserInteractionEnabled = true
        imageView.frame = scroll.bounds
        imageView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        scroll.addSubview(imageView)
        
        let doubleTap = UITapGestureRecognizer(target: context.coordinator, action: #selector(Coordinator.doubleTapped(_:)))
        doubleTap.numberOfTapsRequired = 2
        imageView.addGestureRecognizer(doubleTap)
        
        context.coordinator.imageView = imageView
        context.coordinator.scrollView = scroll
        
        let fileURL = url
        DispatchQueue.global(qos: .userInitiated).async {
            let image = ImageLoader.load(url: fileURL)
            DispatchQueue.main.async { imageView.image = image }
        }
        return scroll
    }
    
    func updateUIView(_ uiView: UIScrollView, context: Context) {}
    
    final class Coordinator: NSObject, UIScrollViewDelegate {
        weak var imageView: UIImageView?
        weak var scrollView: UIScrollView?
        
        func viewForZooming(in scrollView: UIScrollView) -> UIView? { imageView }
        
        @objc func doubleTapped(_ gesture: UITapGestureRecognizer) {
            guard let scroll = scrollView, let view = imageView else { return }
            if scroll.zoomScale > 1.01 {
                scroll.setZoomScale(1, animated: true)
            } else {
                let point = gesture.location(in: view)
                let scale: CGFloat = 3
                let size = CGSize(width: scroll.bounds.width / scale, height: scroll.bounds.height / scale)
                let rect = CGRect(x: point.x - size.width / 2, y: point.y - size.height / 2, width: size.width, height: size.height)
                scroll.zoom(to: rect, animated: true)
            }
        }
    }
}

struct ImageGalleryView: View {
    let urls: [URL]
    let l10n: L10n
    let accentColor: Color
    
    @AppStorage("slideshowInterval") private var slideshowInterval: Double = 3.0
    @State private var selection: Int
    @State private var slideshow = false
    @State private var shareItems: ShareItems?
    
    init(urls: [URL], start: URL, l10n: L10n, accentColor: Color) {
        let list = urls.isEmpty ? [start] : urls
        self.urls = list
        self.l10n = l10n
        self.accentColor = accentColor
        _selection = State(initialValue: list.firstIndex(of: start) ?? 0)
    }
    
    var body: some View {
        ZStack(alignment: .bottom) {
            Color.black.ignoresSafeArea()
            
            TabView(selection: $selection) {
                ForEach(urls.indices, id: \.self) { i in
                    Group {
                        // Only the current photo and its neighbours are kept in memory
                        if abs(i - selection) <= 1 {
                            ZoomableImage(url: urls[i])
                        } else {
                            Color.clear
                        }
                    }
                    .tag(i)
                    .ignoresSafeArea()
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .ignoresSafeArea()
            
            Text(urls[min(selection, urls.count - 1)].lastPathComponent)
                .font(.caption)
                .lineLimit(1)
                .foregroundColor(.white)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(Color.black.opacity(0.5))
                .cornerRadius(10)
                .padding(.bottom, 14)
        }
        .navigationTitle("\(selection + 1) / \(urls.count)")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItemGroup(placement: .navigationBarTrailing) {
                if urls.count > 1 {
                    Button {
                        slideshow.toggle()
                        Haptics.tap()
                    } label: {
                        Image(systemName: slideshow ? "pause.fill" : "play.rectangle.fill")
                    }
                }
                Button {
                    shareItems = ShareItems(urls: [urls[min(selection, urls.count - 1)]])
                } label: {
                    Image(systemName: "square.and.arrow.up")
                }
            }
        }
        .sheet(item: $shareItems) { share in
            ActivityView(items: share.urls)
        }
        .task(id: slideshow) {
            guard slideshow else { return }
            while !Task.isCancelled {
                try? await Task.sleep(nanoseconds: UInt64(max(slideshowInterval, 1) * 1_000_000_000))
                if Task.isCancelled { break }
                withAnimation { selection = (selection + 1) % urls.count }
            }
        }
    }
}

// MARK: - PDF viewer
struct PDFKitView: UIViewRepresentable {
    let url: URL
    
    func makeUIView(context: Context) -> PDFView {
        let view = PDFView()
        view.autoScales = true
        view.displayMode = .singlePageContinuous
        view.document = PDFDocument(url: url)
        return view
    }
    
    func updateUIView(_ uiView: PDFView, context: Context) {}
}

struct PDFViewerScreen: View {
    let fileURL: URL
    let l10n: L10n
    @State private var shareItems: ShareItems?
    
    var body: some View {
        PDFKitView(url: fileURL)
            .ignoresSafeArea(edges: .bottom)
            .navigationTitle(fileURL.lastPathComponent)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button { shareItems = ShareItems(urls: [fileURL]) } label: {
                        Image(systemName: "square.and.arrow.up")
                    }
                }
            }
            .sheet(item: $shareItems) { share in
                ActivityView(items: share.urls)
            }
    }
}

// MARK: - 3. Settings View (with Language Switcher & Icon Presets)
struct SettingsView: View {
    let l10n: L10n
    let accentColor: Color
    
    @AppStorage("appLanguage") private var appLanguage: String = "en"
    @AppStorage("appTitle") private var appTitle: String = "Developer Tools"
    @AppStorage("selectedIcon") private var selectedIcon: String = "Default"
    @AppStorage("colorSchemePref") private var colorSchemePref: String = "dark"
    @AppStorage("accentColorName") private var accentColorName: String = "purple"
    
    @AppStorage("editorFontSize") private var editorFontSize: Double = 14.0
    @AppStorage("editorTabSpaces") private var editorTabSpaces: Int = 4
    @AppStorage("editorAutoSave") private var editorAutoSave: Bool = true
    @AppStorage("editorShowLineCount") private var editorShowLineCount: Bool = true
    @AppStorage("defaultFileExtension") private var defaultFileExtension: String = "html"
    
    @AppStorage("webEnableJS") private var webEnableJS: Bool = true
    @AppStorage("webCustomUserAgent") private var webCustomUserAgent: String = ""
    
    @Environment(\.appTheme) private var theme
    @AppStorage("accentHex") private var accentHex: String = "#A855F7"
    @AppStorage("appThemeID") private var appThemeID: String = "default"
    @AppStorage("workspaceViewMode") private var viewMode: String = "list"
    @AppStorage("workspaceSortKey") private var sortKey: String = "name"
    @AppStorage("workspaceSortAscending") private var sortAscending: Bool = true
    @AppStorage("showHiddenFiles") private var showHiddenFiles: Bool = false
    @AppStorage("confirmBeforeDelete") private var confirmBeforeDelete: Bool = true
    @AppStorage("hapticsEnabled") private var hapticsEnabled: Bool = true
    @AppStorage("mediaAutoplay") private var mediaAutoplay: Bool = true
    @AppStorage("slideshowInterval") private var slideshowInterval: Double = 3.0
    
    @State private var statusAlert = ""
    @State private var showAlert = false
    
    let iconPresets: [AppIconPreset] = [
        AppIconPreset(id: "Default", displayTitle: "Developer Tools", iconName: nil, assetFileName: nil, fallbackSymbol: "hammer.fill", fallbackColor: .purple),
        AppIconPreset(id: "sideloadly", displayTitle: "White", iconName: "sideloadly", assetFileName: "sideloadly.png", fallbackSymbol: "arrow.down.app.fill", fallbackColor: .teal)
    ]
    
    let accentOptions = ["purple", "blue", "green", "orange", "pink", "cyan", "custom"]
    
    var body: some View {
        NavigationView {
            Form {
                // 1. Language Switcher (English Default)
                themedSection(l10n.secLanguage) {
                    Picker(l10n.languageLabel, selection: $appLanguage) {
                        Text("English").tag("en")
                        Text("Русский").tag("ru")
                    }
                    .pickerStyle(.segmented)
                }
                
                // 2. App Icon & Title Presets
                themedSection(l10n.secAppIcon) {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 76))], spacing: 12) {
                        ForEach(iconPresets) { preset in
                            Button(action: {
                                applyIconPreset(preset)
                            }) {
                                VStack(spacing: 6) {
                                    ZStack {
                                        if let img = loadAssetThumbnail(preset.assetFileName) {
                                            Image(uiImage: img)
                                                .resizable()
                                                .scaledToFill()
                                                .frame(width: 54, height: 54)
                                                .clipShape(RoundedRectangle(cornerRadius: 12))
                                        } else {
                                            RoundedRectangle(cornerRadius: 12)
                                                .fill(preset.fallbackColor.opacity(0.25))
                                                .frame(width: 54, height: 54)
                                                .overlay(
                                                    Image(systemName: preset.fallbackSymbol)
                                                        .font(.title2)
                                                        .foregroundColor(preset.fallbackColor)
                                                )
                                        }
                                    }
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(selectedIcon == preset.id ? accentColor : Color.clear, lineWidth: 2.5)
                                    )
                                    
                                    Text(preset.displayTitle)
                                        .font(.caption2)
                                        .lineLimit(1)
                                        .foregroundColor(.primary)
                                }
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.vertical, 6)
                    
                    Button(l10n.resetIconBtn, role: .destructive) {
                        applyIconPreset(iconPresets[0])
                    }
                }
                
                // 3. Appearance (theme presets + custom accent)
                themedSection(l10n.secAppearance) {
                    Picker(l10n.themeLabel, selection: $colorSchemePref) {
                        Text("Dark").tag("dark")
                        Text("Light").tag("light")
                        Text("System").tag("system")
                    }
                    .disabled(theme.isCustom)
                    
                    Picker(l10n.accentLabel, selection: $accentColorName) {
                        ForEach(accentOptions, id: \.self) { name in
                            Text(name.capitalized).tag(name)
                        }
                    }
                    
                    if accentColorName == "custom" {
                        ColorPicker(l10n.t("Custom accent color", "Свой акцентный цвет"), selection: customAccentBinding, supportsOpacity: false)
                    }
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text(l10n.t("Interface theme", "Тема интерфейса"))
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        
                        LazyVGrid(columns: [GridItem(.adaptive(minimum: 78), spacing: 12)], spacing: 14) {
                            ForEach(AppTheme.all) { th in
                                Button {
                                    ThemeAppearance.apply(th)
                                    appThemeID = th.id
                                    Haptics.select()
                                } label: {
                                    VStack(spacing: 6) {
                                        ZStack {
                                            RoundedRectangle(cornerRadius: 12).fill(th.background)
                                            VStack(spacing: 4) {
                                                RoundedRectangle(cornerRadius: 4).fill(th.card).frame(width: 46, height: 11)
                                                RoundedRectangle(cornerRadius: 4).fill(th.card).frame(width: 46, height: 11)
                                                RoundedRectangle(cornerRadius: 4).fill(accentColor).frame(width: 22, height: 6)
                                            }
                                        }
                                        .frame(width: 62, height: 54)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 12)
                                                .stroke(appThemeID == th.id ? accentColor : Color.gray.opacity(0.35), lineWidth: appThemeID == th.id ? 3 : 1)
                                        )
                                        Text(th.title(l10n))
                                            .font(.caption2)
                                            .lineLimit(1)
                                            .foregroundColor(.primary)
                                    }
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                    .padding(.vertical, 4)
                }
                
                // 4. Code Editor Settings
                themedSection(l10n.secEditor) {
                    HStack {
                        Text("\(l10n.fontSizeLabel): \(Int(editorFontSize)) pt")
                        Slider(value: $editorFontSize, in: 10...24, step: 1)
                    }
                    
                    Stepper("\(l10n.tabSpacesLabel): \(editorTabSpaces)", value: $editorTabSpaces, in: 2...8, step: 2)
                    
                    Toggle(l10n.autoSaveLabel, isOn: $editorAutoSave)
                    Toggle(l10n.lineNumbersLabel, isOn: $editorShowLineCount)
                    
                    HStack {
                        Text(l10n.defaultExtLabel)
                        Spacer()
                        TextField("html", text: $defaultFileExtension)
                            .multilineTextAlignment(.trailing)
                            .autocapitalization(.none)
                            .frame(width: 80)
                    }
                }
                
                // 5. WebKit Engine
                themedSection(l10n.secWebEngine) {
                    Toggle(l10n.enableJSLabel, isOn: $webEnableJS)
                    TextField(l10n.customUALabel, text: $webCustomUserAgent)
                        .autocapitalization(.none)
                }
                
                // 6. Workspace behaviour
                themedSection(l10n.t("Workspace", "Файлы")) {
                    Picker(l10n.t("View", "Вид"), selection: $viewMode) {
                        Text(l10n.t("List", "Список")).tag("list")
                        Text(l10n.t("Grid", "Сетка")).tag("grid")
                    }
                    .pickerStyle(.segmented)
                    
                    Picker(l10n.t("Sort by", "Сортировка"), selection: $sortKey) {
                        Text(l10n.t("Name", "Имя")).tag("name")
                        Text(l10n.t("Size", "Размер")).tag("size")
                        Text(l10n.t("Date", "Дата")).tag("date")
                        Text(l10n.t("Type", "Тип")).tag("type")
                    }
                    
                    Toggle(l10n.t("Ascending order", "По возрастанию"), isOn: $sortAscending)
                    Toggle(l10n.t("Show hidden files", "Показывать скрытые файлы"), isOn: $showHiddenFiles)
                    Toggle(l10n.t("Confirm before deleting", "Спрашивать перед удалением"), isOn: $confirmBeforeDelete)
                }
                
                // 7. Media
                themedSection(l10n.t("Media", "Медиа")) {
                    Toggle(l10n.t("Autoplay audio & video", "Автовоспроизведение аудио и видео"), isOn: $mediaAutoplay)
                    Stepper(l10n.t("Slideshow: \(Int(slideshowInterval)) s per photo", "Слайдшоу: \(Int(slideshowInterval)) с на фото"),
                            value: $slideshowInterval, in: 1...15, step: 1)
                }
                
                // 8. Feedback
                themedSection(l10n.t("Feedback", "Отклик")) {
                    Toggle(l10n.t("Haptic feedback", "Вибро-отклик"), isOn: $hapticsEnabled)
                }
                
                // 9. Storage Management
                themedSection(l10n.secStorage) {
                    HStack {
                        Text(l10n.usedSpaceLabel)
                        Spacer()
                        Text(calculateWorkspaceSize())
                            .foregroundColor(.secondary)
                    }
                    
                    HStack {
                        Text(l10n.t("Free on device", "Свободно на устройстве"))
                        Spacer()
                        Text(FileUtils.freeDiskSpace())
                            .foregroundColor(.secondary)
                    }
                    
                    Button(l10n.t("Clear thumbnail & preview cache", "Очистить кэш миниатюр и превью")) {
                        FileUtils.clearCaches()
                        statusAlert = l10n.t("Cache cleared", "Кэш очищен")
                        showAlert = true
                    }
                    
                    Button(l10n.wipeWorkspaceBtn, role: .destructive) {
                        let root = WorkspaceView.rootDirectory()
                        try? FileManager.default.removeItem(at: root)
                        _ = WorkspaceView.rootDirectory()
                        statusAlert = l10n.isRu ? "Все файлы удалены" : "Workspace wiped"
                        showAlert = true
                    }
                }
                
                // 10. Credits (moved here from separate tab)
                Section {
                    CreditsContent(l10n: l10n, accentColor: accentColor)
                        .listRowInsets(EdgeInsets(top: 8, leading: 8, bottom: 8, trailing: 8))
                        .listRowBackground(Color.clear)
                }
                .listRowBackground(theme.rowBackground)
            }
            .themedScroll(theme)
            .navigationTitle(l10n.settingsTitle)
            .alert(l10n.infoTitle, isPresented: $showAlert) {
                Button(l10n.ok, role: .cancel) {}
            } message: {
                Text(statusAlert)
            }
        }
        .navigationViewStyle(.stack)
    }
    
    private var customAccentBinding: Binding<Color> {
        Binding(
            get: { Color(hex: accentHex) ?? .purple },
            set: { accentHex = $0.hexString }
        )
    }
    
    @ViewBuilder
    private func themedSection<Content: View>(_ title: String, @ViewBuilder content: () -> Content) -> some View {
        Section(header: Text(title)) {
            content()
        }
        .listRowBackground(theme.rowBackground)
    }
    
    private func applyIconPreset(_ preset: AppIconPreset) {
        selectedIcon = preset.id
        appTitle = preset.displayTitle
        
        guard UIApplication.shared.supportsAlternateIcons else { return }
        UIApplication.shared.setAlternateIconName(preset.iconName) { error in
            if let error = error {
                statusAlert = error.localizedDescription
                showAlert = true
            }
        }
    }
    
    private func loadAssetThumbnail(_ fileName: String?) -> UIImage? {
        guard let fileName = fileName else { return nil }
        let base = (fileName as NSString).deletingPathExtension
        let ext = (fileName as NSString).pathExtension
        if let path = Bundle.main.path(forResource: base, ofType: ext, inDirectory: "assets") ??
                      Bundle.main.path(forResource: base, ofType: ext) {
            return UIImage(contentsOfFile: path)
        }
        return UIImage(named: base)
    }
    
    private func calculateWorkspaceSize() -> String {
        let root = WorkspaceView.rootDirectory()
        guard let enumerator = FileManager.default.enumerator(at: root, includingPropertiesForKeys: [.fileSizeKey]) else {
            return "0 KB"
        }
        var total: Int64 = 0
        for case let fileURL as URL in enumerator {
            if let size = try? fileURL.resourceValues(forKeys: [.fileSizeKey]).fileSize {
                total += Int64(size)
            }
        }
        let formatter = ByteCountFormatter()
        formatter.countStyle = .file
        return formatter.string(fromByteCount: total)
    }
}

// MARK: - 4. Credits Content (embeddable, no NavigationView)
struct CreditsContent: View {
    let l10n: L10n
    let accentColor: Color
    
    var body: some View {
        VStack(spacing: 20) {
            // Header Banner
            VStack(spacing: 12) {
                ZStack {
                    RoundedRectangle(cornerRadius: 22)
                        .fill(accentColor.opacity(0.2))
                        .frame(width: 84, height: 84)
                    Image(systemName: "chevron.left.forwardslash.chevron.right")
                        .font(.system(size: 36, weight: .bold))
                        .foregroundColor(accentColor)
                }
                
                Text("Developer Tools")
                    .font(.title.bold())
                
                Text("v2.0 • iOS Utility Suite")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .padding(.top, 20)
            
            // About Section
            VStack(alignment: .leading, spacing: 10) {
                Text(l10n.aboutAppHeader)
                    .font(.headline)
                    .foregroundColor(accentColor)
                
                Text(l10n.aboutAppDesc)
                    .font(.subheadline)
                    .foregroundColor(.primary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(Color(UIColor.secondarySystemGroupedBackground))
            .cornerRadius(16)
            
            // Features Section
            VStack(alignment: .leading, spacing: 12) {
                Text(l10n.featuresHeader)
                    .font(.headline)
                    .foregroundColor(accentColor)
                
                FeatureRow(icon: "doc.text.fill", text: l10n.feature1, color: accentColor)
                FeatureRow(icon: "globe", text: l10n.feature2, color: accentColor)
                FeatureRow(icon: "archivebox.fill", text: l10n.feature3, color: accentColor)
                FeatureRow(icon: "play.rectangle.fill", text: l10n.feature4, color: accentColor)
                FeatureRow(icon: "terminal.fill", text: l10n.feature5, color: accentColor)
                FeatureRow(icon: "photo.on.rectangle.angled", text: l10n.t("Photo viewer: zoom, swipe, GIF, HEIC, WebP, slideshow", "Просмотр фото: зум, свайп, GIF, HEIC, WebP, слайдшоу"), color: accentColor)
                FeatureRow(icon: "music.note.list", text: l10n.t("Audio player with playlist, shuffle, repeat, speed and lock-screen controls", "Аудиоплеер: плейлист, перемешивание, повтор, скорость, управление с экрана блокировки"), color: accentColor)
                FeatureRow(icon: "shippingbox.fill", text: l10n.t("Open ZIP / IPA as archives, browse inside, preview and extract", "ZIP / IPA открываются как архивы: просмотр внутри, превью и распаковка"), color: accentColor)
                FeatureRow(icon: "paintpalette.fill", text: l10n.t("10 interface themes and a custom accent color", "10 тем интерфейса и свой акцентный цвет"), color: accentColor)
                FeatureRow(icon: "square.grid.2x2.fill", text: l10n.t("Grid with thumbnails, sorting, recursive search, favorites, move / copy / share", "Сетка с миниатюрами, сортировка, поиск, избранное, перемещение / копирование / отправка"), color: accentColor)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(Color(UIColor.secondarySystemGroupedBackground))
            .cornerRadius(16)
            
            // Developer Card
            VStack(spacing: 8) {
                Text(l10n.developerHeader.uppercased())
                    .font(.caption.bold())
                    .foregroundColor(.secondary)
                
                HStack(spacing: 8) {
                    Image(systemName: "person.crop.circle.badge.checkmark")
                        .font(.title2)
                        .foregroundColor(accentColor)
                    Text("\(l10n.madeByText) Featured")
                        .font(.headline)
                }
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color(UIColor.secondarySystemGroupedBackground))
            .cornerRadius(16)
        }
        .padding(.horizontal)
        .padding(.bottom, 24)
    }
}

struct FeatureRow: View {
    let icon: String
    let text: String
    let color: Color
    
    var body: some View {
        HStack(alignment:struct FeatureRow: View {
    let icon: String
    let text: String
    let color: Color
    
    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: icon)
                .font(.system(size: 14))
                .foregroundColor(color)
                .frame(width: 20)
            Text(text)
                .font(.subheadline)
                .foregroundColor(.primary)
                .fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: 0)
        }
    }
}

// MARK: - Item Info View
struct ItemInfoView: View {
    let item: WorkspaceItem
    let l10n: L10n
    let accentColor: Color
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            List {
                Section {
                    HStack {
                        Spacer()
                        ThumbnailView(item: item, side: 80, pixel: 300)
                        Spacer()
                    }
                    .listRowBackground(Color.clear)
                }
                
                Section(header: Text(l10n.infoTitle)) {
                    infoRow(l10n.t("Name", "Имя"), item.name)
                    infoRow(l10n.t("Type", "Тип"), item.isDirectory ? l10n.t("Folder", "Папка") : (item.fileExtension.isEmpty ? "—" : item.fileExtension.uppercased()))
                    infoRow(l10n.t("Size", "Размер"), item.formattedSize)
                    infoRow(l10n.t("Modified", "Изменён"), item.modifiedDate.formatted(date: .abbreviated, time: .shortened))
                    infoRow(l10n.t("Path", "Путь"), item.url.path)
                }
            }
            .navigationTitle(item.name)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button(l10n.done) { dismiss() }
                        .foregroundColor(accentColor)
                }
            }
        }
    }
    
    private func infoRow(_ title: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title).font(.caption).foregroundColor(.secondary)
            Text(value).font(.system(.footnote, design: .monospaced)).textSelection(.enabled)
        }
        .padding(.vertical, 2)
    }
}

// MARK: - File destination router (editor / media / image / pdf / archive)
enum FileKind: String {
    case text, image, video, audio, pdf, archive, unknown
    
    var iconColor: Color {
        switch self {
        case .text: return .blue
        case .image: return .green
        case .video: return .purple
        case .audio: return .orange
        case .pdf: return .red
        case .archive: return .brown
        case .unknown: return .gray
        }
    }
    
    var badge: String? {
        switch self {
        case .text: return "TXT"
        case .image: return "IMG"
        case .video: return "VID"
        case .audio: return "AUD"
        case .pdf: return "PDF"
        case .archive: return "ZIP"
        case .unknown: return nil
        }
    }
    
    var trailingSymbol: String {
        switch self {
        case .text: return "pencil"
        case .image: return "photo"
        case .video: return "play.rectangle.fill"
        case .audio: return "play.circle.fill"
        case .pdf: return "doc.richtext"
        case .archive: return "archivebox.fill"
        case .unknown: return "doc"
        }
    }
}

extension WorkspaceItem {
    var kind: FileKind {
        if isDirectory { return .unknown }
        let ext = fileExtension
        let images: Set<String> = ["png", "jpg", "jpeg", "gif", "heic", "webp", "bmp", "tiff", "svg"]
        let videos: Set<String> = ["mp4", "mov", "m4v", "avi", "mkv", "webm"]
        let audios: Set<String> = ["mp3", "m4a", "wav", "aac", "flac", "ogg", "caf", "aiff"]
        let archives: Set<String> = ["zip", "ipa", "jar", "cbz"]
        let texts: Set<String> = [
            "html", "htm", "css", "js", "mjs", "ts", "json", "xml", "plist", "swift",
            "py", "rb", "go", "rs", "c", "h", "cpp", "hpp", "java", "kt", "md", "txt",
            "yml", "yaml", "toml", "ini", "sh", "conf", "log", "csv", "sql", "env", "gitignore"
        ]
        if images.contains(ext) { return .image }
        if videos.contains(ext) { return .video }
        if audios.contains(ext) { return .audio }
        if ext == "pdf" { return .pdf }
        if archives.contains(ext) { return .archive }
        if texts.contains(ext) { return .text }
        return .text // fall back to text editor for any extension
    }
    
    var iconColor: Color { kind.iconColor }
    var kindBadge: String? { kind.badge }
    var trailingIcon: String {
        if isDirectory { return "chevron.right" }
        return kind.trailingSymbol
    }
}

struct FileDestinationView: View {
    let file: OpenedFile
    let extractDirectory: URL
    let l10n: L10n
    let accentColor: Color
    let onExtracted: () -> Void
    
    var body: some View {
        Group {
            switch file.kind {
            case .image:
                ImageGalleryView(urls: file.siblings, start: file.url, l10n: l10n, accentColor: accentColor)
            case .video:
                VideoPlayerScreen(fileURL: file.url, l10n: l10n)
            case .audio:
                AudioPlayerView(urls: file.siblings, start: file.url, l10n: l10n, accentColor: accentColor)
            case .pdf:
                PDFViewerScreen(fileURL: file.url, l10n: l10n)
            case .archive:
                CodeEditorView(fileURL: file.url, l10n: l10n, accentColor: accentColor)
            default:
                CodeEditorView(fileURL: file.url, l10n: l10n, accentColor: accentColor)
            }
        }
    }
}

// MARK: - Folder Picker (move / copy destination)
struct FolderPickerSheet: View {
    let root: URL
    let startDirectory: URL
    let excluded: [URL]
    let title: String
    let l10n: L10n
    let accentColor: Color
    let onPick: (URL) -> Void
    
    @Environment(\.dismiss) private var dismiss
    @State private var currentDirectory: URL
    
    init(root: URL, startDirectory: URL, excluded: [URL], title: String, l10n: L10n, accentColor: Color, onPick: @escaping (URL) -> Void) {
        self.root = root
        self.startDirectory = startDirectory
        self.excluded = excluded
        self.title = title
        self.l10n = l10n
        self.accentColor = accentColor
        self.onPick = onPick
        _currentDirectory = State(initialValue: startDirectory)
    }
    
    private var folders: [URL] {
        let fm = FileManager.default
        let keys: [URLResourceKey] = [.isDirectoryKey]
        let contents = (try? fm.contentsOfDirectory(at: currentDirectory, includingPropertiesForKeys: keys, options: [.skipsHiddenFiles])) ?? []
        return contents.filter { url in
            let isDir = (try? url.resourceValues(forKeys: [.isDirectoryKey]).isDirectory) ?? false
            return isDir && !excluded.contains(url)
        }.sorted { $0.lastPathComponent.localizedCaseInsensitiveCompare($1.lastPathComponent) == .orderedAscending }
    }
    
    private var isAtRoot: Bool {
        currentDirectory.standardizedFileURL == root.standardizedFileURL
    }
    
    var body: some View {
        NavigationView {
            List {
                Section {
                    Button {
                        onPick(currentDirectory)
                        dismiss()
                    } label: {
                        Label(l10n.t("Move / copy here", "Переместить / копировать сюда"), systemImage: "checkmark.circle.fill")
                            .foregroundColor(accentColor)
                    }
                }
                
                if !isAtRoot {
                    Button {
                        currentDirectory = currentDirectory.deletingLastPathComponent()
                    } label: {
                        Label("..", systemImage: "arrow.up.doc.fill")
                            .font(.system(.body, design: .monospaced))
                    }
                }
                
                Section {
                    ForEach(folders, id: \.self) { url in
                        Button {
                            currentDirectory = url
                        } label: {
                            HStack {
                                Image(systemName: "folder.fill")
                                    .foregroundColor(accentColor)
                                Text(url.lastPathComponent)
                                    .lineLimit(1)
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                }
            }
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(l10n.cancel) { dismiss() }
                }
            }
        }
    }
}

// MARK: - Thumbnail (cached, file-aware)
enum ThumbnailCache {
    private static let cache: NSCache<NSString, UIImage> = {
        let c = NSCache<NSString, UIImage>()
        c.countLimit = 200
        return c
    }()
    
    static func image(for url: URL, side: CGFloat, pixel: CGFloat) -> UIImage? {
        let key = "\(url.path)#\(Int(pixel))" as NSString
        if let hit = cache.object(forKey: key) { return hit }
        guard let img = render(url: url, pixel: pixel) else { return nil }
        cache.setObject(img, forKey: key)
        return img
    }
    
    static func clear() { cache.removeAllObjects() }
    
    private static func render(url: URL, pixel: CGFloat) -> UIImage? {
        let ext = url.pathExtension.lowercased()
        let size = CGSize(width: pixel, height: pixel)
        let renderer = UIGraphicsImageRenderer(size: size)
        let isDir = (try? url.resourceValues(forKeys: [.isDirectoryKey]).isDirectory) ?? false
        
        if isDir {
            return renderer.image { ctx in
                let rect = CGRect(origin: .zero, size: size)
                UIColor.systemBlue.withAlphaComponent(0.15).setFill()
                ctx.fill(rect)
                let config = UIImage.SymbolConfiguration(pointSize: pixel * 0.5)
                if let symbol = UIImage(systemName: "folder.fill", withConfiguration: config)?
                    .withTintColor(.systemBlue, renderingMode: .alwaysOriginal) {
                    let origin = CGPoint(x: (pixel - symbol.size.width) / 2, y: (pixel - symbol.size.height) / 2)
                    symbol.draw(at: origin)
                }
            }
        }
        
        let images: Set<String> = ["png", "jpg", "jpeg", "gif", "heic", "webp", "bmp", "tiff"]
        if images.contains(ext) {
            if let src = CGImageSourceCreateWithURL(url as CFURL, nil),
               let cg = CGImageSourceCreateThumbnailAtIndex(src, 0, [
                   kCGImageSourceCreateThumbnailFromImageAlways: true,
                   kCGImageSourceThumbnailMaxPixelSize: pixel,
                   kCGImageSourceCreateThumbnailWithTransform: true
               ] as CFDictionary) {
                return UIImage(cgImage: cg)
            }
        }
        
        // Generic file icon
        let symbolName: String
        let tint: UIColor
        switch ext {
        case "pdf": symbolName = "doc.richtext"; tint = .systemRed
        case "zip", "ipa", "jar": symbolName = "archivebox.fill"; tint = .brown
        case "mp3", "m4a", "wav", "aac", "flac", "ogg": symbolName = "music.note"; tint = .systemOrange
        case "mp4", "mov", "m4v", "avi": symbolName = "play.rectangle.fill"; tint = .systemPurple
        case "html", "htm": symbolName = "chevron.left.forwardslash.chevron.right"; tint = .systemBlue
        case "swift": symbolName = "swift"; tint = .systemOrange
        case "json", "plist", "xml", "yml", "yaml": symbolName = "curlybraces"; tint = .systemTeal
        case "md", "txt": symbolName = "doc.text.fill"; tint = .systemGray
        case "js", "ts", "css": symbolName = "curlybraces.square.fill"; tint = .systemYellow
        default: symbolName = "doc.fill"; tint = .systemGray
        }
        
        return renderer.image { ctx in
            let rect = CGRect(origin: .zero, size: size)
            tint.withAlphaComponent(0.15).setFill()
            ctx.fill(rect)
            let config = UIImage.SymbolConfiguration(pointSize: pixel * 0.48)
            if let symbol = UIImage(systemName: symbolName, withConfiguration: config)?
                .withTintColor(tint, renderingMode: .alwaysOriginal) {
                let origin = CGPoint(x: (pixel - symbol.size.width) / 2, y: (pixel - symbol.size.height) / 2)
                symbol.draw(at: origin)
            }
        }
    }
}

struct ThumbnailView: View {
    let item: WorkspaceItem
    let side: CGFloat
    let pixel: CGFloat
    
    @State private var image: UIImage?
    
    var body: some View {
        Group {
            if let img = image {
                Image(uiImage: img)
                    .resizable()
                    .scaledToFill()
            } else {
                RoundedRectangle(cornerRadius: 8)
                    .fill(item.iconColor.opacity(0.15))
                    .overlay(
                        Image(systemName: item.isDirectory ? "folder.fill" : item.trailingIcon)
                            .foregroundColor(item.iconColor)
                    )
            }
        }
        .frame(width: side, height: side)
        .clipShape(RoundedRectangle(cornerRadius: side >= 80 ? 16 : 8))
        .task(id: item.url) {
            let url = item.url
            let p = pixel
            let img = await Task.detached(priority: .utility) {
                ThumbnailCache.image(for: url, side: side, pixel: p)
            }.value
            await MainActor.run { self.image = img }
        }
    }
}

// MARK: - Share sheet wrapper
struct ShareItems: Identifiable {
    let id = UUID()
    let urls: [URL]
}

struct ActivityView: UIViewControllerRepresentable {
    let items: [URL]
    
    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: items, applicationActivities: nil)
    }
    
    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

// MARK: - Haptics helper
enum Haptics {
    static func tap() {
        guard UserDefaults.standard.object(forKey: "hapticsEnabled") as? Bool ?? true else { return }
        let gen = UIImpactFeedbackGenerator(style: .light)
        gen.impactOccurred()
    }
    
    static func select() {
        guard UserDefaults.standard.object(forKey: "hapticsEnabled") as? Bool ?? true else { return }
        UISelectionFeedbackGenerator().selectionChanged()
    }
    
    static func success() {
        guard UserDefaults.standard.object(forKey: "hapticsEnabled") as? Bool ?? true else { return }
        UINotificationFeedbackGenerator().notificationOccurred(.success)
    }
}

// MARK: - File utilities
enum FileUtils {
    static func uniqueURL(in directory: URL, name: String) -> URL {
        let fm = FileManager.default
        let base = (name as NSString).deletingPathExtension
        let ext = (name as NSString).pathExtension
        var candidate = directory.appendingPathComponent(name)
        var counter = 2
        while fm.fileExists(atPath: candidate.path) {
            let newName = ext.isEmpty ? "\(base) \(counter)" : "\(base) \(counter).\(ext)"
            candidate = directory.appendingPathComponent(newName)
            counter += 1
        }
        return candidate
    }
    
    static func freeDiskSpace() -> String {
        let url = URL(fileURLWithPath: NSHomeDirectory())
        if let values = try? url.resourceValues(forKeys: [.volumeAvailableCapacityForImportantUsageKey]),
           let free = values.volumeAvailableCapacityForImportantUsage {
            let formatter = ByteCountFormatter()
            formatter.countStyle = .file
            return formatter.string(fromByteCount: free)
        }
        return "—"
    }
    
    static func clearCaches() {
        ThumbnailCache.clear()
        let tmp = FileManager.default.temporaryDirectory
        if let contents = try? FileManager.default.contentsOfDirectory(at: tmp, includingPropertiesForKeys: nil) {
            for url in contents { try? FileManager.default.removeItem(at: url) }
        }
    }
}

// MARK: - Image loader (HEIC / WebP / GIF aware)
enum ImageLoader {
    static func load(url: URL) -> UIImage? {
        if let src = CGImageSourceCreateWithURL(url as CFURL, nil),
           let cg = CGImageSourceCreateImageAtIndex(src, 0, nil) {
            return UIImage(cgImage: cg)
        }
        return UIImage(contentsOfFile: url.path)
    }
}

// MARK: - Color helpers
extension Color {
    init?(hex: String) {
        var s = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        if s.hasPrefix("#") { s.removeFirst() }
        guard s.count == 6, let value = UInt64(s, radix: 16) else { return nil }
        let r = Double((value >> 16) & 0xFF) / 255
        let g = Double((value >> 8) & 0xFF) / 255
        let b = Double(value & 0xFF) / 255
        self.init(red: r, green: g, blue: b)
    }
    
    var hexString: String {
        let ui = UIColor(self)
        var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        ui.getRed(&r, green: &g, blue: &b, alpha: &a)
        return String(format: "#%02X%02X%02X", Int(r * 255), Int(g * 255), Int(b * 255))
    }
}

// MARK: - L10n shorthand helper
extension L10n {
    func t(_ en: String, _ ru: String) -> String { isRu ? ru : en }
}

// MARK: - AppTheme
struct AppTheme: Identifiable, Equatable {
    let id: String
    let nameEn: String
    let nameRu: String
    let scheme: ColorScheme?
    let background: Color
    let card: Color
    let rowBackground: Color
    
    var isCustom: Bool { scheme != nil }
    
    func title(_ l10n: L10n) -> String { l10n.isRu ? nameRu : nameEn }
    
    static func byID(_ id: String) -> AppTheme {
        all.first { $0.id == id } ?? all[0]
    }
    
    static let all: [AppTheme] = [
        AppTheme(id: "default", nameEn: "Default", nameRu: "Стандарт", scheme: nil,
                 background: Color(UIColor.systemBackground),
                 card: Color(UIColor.secondarySystemBackground),
                 rowBackground: Color(UIColor.secondarySystemGroupedBackground)),
        AppTheme(id: "midnight", nameEn: "Midnight", nameRu: "Полночь", scheme: .dark,
                 background: Color(hex: "#0B0B14") ?? .black,
                 card: Color(hex: "#161624") ?? .black,
                 rowBackground: Color(hex: "#12121E") ?? .black),
        AppTheme(id: "nord", nameEn: "Nord", nameRu: "Норд", scheme: .dark,
                 background: Color(hex: "#2E3440") ?? .black,
                 card: Color(hex: "#3B4252") ?? .black,
                 rowBackground: Color(hex: "#353C4A") ?? .black),
        AppTheme(id: "solarized", nameEn: "Solarized", nameRu: "Соляризация", scheme: .dark,
                 background: Color(hex: "#002B36") ?? .black,
                 card: Color(hex: "#073642") ?? .black,
                 rowBackground: Color(hex: "#073642") ?? .black),
        AppTheme(id: "dracula", nameEn: "Dracula", nameRu: "Дракула", scheme: .dark,
                 background: Color(hex: "#282A36") ?? .black,
                 card: Color(hex: "#44475A") ?? .black,
                 rowBackground: Color(hex: "#343746") ?? .black),
        AppTheme(id: "paper", nameEn: "Paper", nameRu: "Бумага", scheme: .light,
                 background: Color(hex: "#F7F4EC") ?? .white,
                 card: Color(hex: "#FFFFFF") ?? .white,
                 rowBackground: Color(hex: "#FFFFFF") ?? .white),
        AppTheme(id: "rose", nameEn: "Rosé", nameRu: "Розе", scheme: .light,
                 background: Color(hex: "#FFF1F3") ?? .white,
                 card: Color(hex: "#FFFFFF") ?? .white,
                 rowBackground: Color(hex: "#FFE9EE") ?? .white),
        AppTheme(id: "forest", nameEn: "Forest", nameRu: "Лес", scheme: .dark,
                 background: Color(hex: "#0F1A14") ?? .black,
                 card: Color(hex: "#1A2A20") ?? .black,
                 rowBackground: Color(hex: "#16241C") ?? .black),
        AppTheme(id: "ocean", nameEn: "Ocean", nameRu: "Океан", scheme: .dark,
                 background: Color(hex: "#0A1929") ?? .black,
                 card: Color(hex: "#132F4C") ?? .black,
                 rowBackground: Color(hex: "#102A43") ?? .black),
        AppTheme(id: "mono", nameEn: "Mono", nameRu: "Моно", scheme: .light,
                 background: Color(hex: "#FFFFFF") ?? .white,
                 card: Color(hex: "#F2F2F2") ?? .white,
                 rowBackground: Color(hex: "#FAFAFA") ?? .white)
    ]
}

// MARK: - Theme environment
private struct AppThemeKey: EnvironmentKey {
    static let defaultValue = AppTheme.all[0]
}

extension EnvironmentValues {
    var appTheme: AppTheme {
        get { self[AppThemeKey.self] }
        set { self[AppThemeKey.self] = newValue }
    }
}

// MARK: - Themed scroll helper
extension View {
    func themedScroll(_ theme: AppTheme) -> some View {
        self.scrollContentBackground(.hidden).background(theme.background)
    }
}

// MARK: - Theme appearance (window tinting for tab bars / nav bars)
enum ThemeAppearance {
    static func apply(_ theme: AppTheme) {
        let bg = UIColor(theme.background)
        let card = UIColor(theme.card)
        
        let navAppearance = UINavigationBarAppearance()
        navAppearance.configureWithOpaqueBackground()
        navAppearance.backgroundColor = bg
        navAppearance.titleTextAttributes = [.foregroundColor: UIColor.label]
        navAppearance.largeTitleTextAttributes = [.foregroundColor: UIColor.label]
        UINavigationBar.appearance().standardAppearance = navAppearance
        UINavigationBar.appearance().scrollEdgeAppearance = navAppearance
        UINavigationBar.appearance().compactAppearance = navAppearance
        
        let tabAppearance = UITabBarAppearance()
        tabAppearance.configureWithOpaqueBackground()
        tabAppearance.backgroundColor = card
        UITabBar.appearance().standardAppearance = tabAppearance
        UITabBar.appearance().scrollEdgeAppearance = tabAppearance
        
        UITableView.appearance().backgroundColor = bg
    }
}
