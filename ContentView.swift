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
import UserNotifications
import Photos
import LocalAuthentication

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
    
    // First launch, security, trash
    @AppStorage("onboardingDone") private var onboardingDone: Bool = false
    @AppStorage("appLockEnabled") private var appLockEnabled: Bool = false
    @AppStorage("trashRetentionDays") private var trashRetentionDays: Int = 30
    
    @Environment(\.scenePhase) private var scenePhase
    @State private var selectedTab = 0
    @State private var isLocked: Bool = UserDefaults.standard.bool(forKey: "appLockEnabled")
    @State private var showOnboarding = false
    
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
        ZStack {
            TabView(selection: $selectedTab) {
                WorkspaceView(l10n: l10n, appTitle: appTitle, accentColor: currentAccentColor)
                    .tabItem {
                        Label(l10n.tabWorkspace, systemImage: "folder.fill")
                    }
                    .tag(0)
                
                SettingsView(l10n: l10n, accentColor: currentAccentColor)
                    .tabItem {
                        Label(l10n.tabSettings, systemImage: "gearshape.fill")
                    }
                    .tag(1)
            }
            .id(appThemeID) // rebuild bars when the theme changes
            
            if isLocked {
                LockView(l10n: l10n, accentColor: currentAccentColor) {
                    isLocked = false
                }
                .transition(.opacity)
                .zIndex(1)
            }
        }
        .accentColor(currentAccentColor)
        .environment(\.appTheme, currentTheme)
        .preferredColorScheme(preferredScheme)
        .onAppear {
            ThemeAppearance.apply(currentTheme)
            AudioSessionHelper.activate()
            TrashStore.purgeOld(days: trashRetentionDays)
            if !onboardingDone { showOnboarding = true }
        }
        .onChange(of: scenePhase) { phase in
            if phase == .background && appLockEnabled { isLocked = true }
        }
        .sheet(isPresented: $showOnboarding, onDismiss: { onboardingDone = true }) {
            PermissionsView(l10n: l10n, accentColor: currentAccentColor, isOnboarding: true)
                .accentColor(currentAccentColor)
                .preferredColorScheme(preferredScheme)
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
    @State private var showTrash = false
    @State private var showRecents = false
    @AppStorage("useTrash") private var useTrash: Bool = true
    @AppStorage("recentPaths") private var recentRaw: String = ""
    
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
        if showRecents { return l10n.t("Recent", "Недавние") }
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
            .onChange(of: showRecents) { _ in loadItems() }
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
            .sheet(isPresented: $showTrash, onDismiss: { loadItems() }) {
                NavigationView {
                    TrashView(l10n: l10n, accentColor: accentColor, showsDone: true)
                }
                .navigationViewStyle(.stack)
                .accentColor(accentColor)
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
            if !isAtRoot && searchText.isEmpty && !showFavoritesOnly && !showRecents {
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
                if !isAtRoot && searchText.isEmpty && !showFavoritesOnly && !showRecents {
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
            Toggle(l10n.t("Recent files", "Недавние файлы"), isOn: $showRecents)
            
            Divider()
            
            Button { pasteAsFile() } label: {
                Label(l10n.t("New file from clipboard", "Файл из буфера обмена"), systemImage: "doc.on.clipboard")
            }
            
            Button { showTrash = true } label: {
                Label(l10n.t("Trash", "Корзина"), systemImage: "trash")
            }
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
        
        if showRecents {
            urls = recentURLs()
            if !query.isEmpty {
                urls = urls.filter { $0.lastPathComponent.localizedCaseInsensitiveContains(query) }
            }
        } else if showFavoritesOnly {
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
        
        let built = urls.compactMap { makeItem(from: $0) }
        items = showRecents ? built : sortItems(built)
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
            showRecents = false
            loadItems()
        } else {
            // Gallery / playlist neighbours of the same kind, in the order they are shown
            let siblings = items.filter { $0.kind == item.kind && !$0.isDirectory }.map { $0.url }
            addRecent(item.url)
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
            if useTrash {
                do { try TrashStore.moveToTrash(item.url) } catch {
                    alertMessage = error.localizedDescription
                    showStatusAlert = true
                }
            } else {
                try? FileManager.default.removeItem(at: item.url)
            }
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
                NotificationHelper.notify(title: l10n.t("Extraction finished", "Распаковка завершена"),
                                          body: "\(source.lastPathComponent) → \(destination.lastPathComponent) (\(count))")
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
    
    // MARK: Recent files / paste
    private func addRecent(_ url: URL) {
        var list = recentRaw.split(separator: "\n").map(String.init)
        let key = relPath(url)
        list.removeAll { $0 == key }
        list.insert(key, at: 0)
        recentRaw = list.prefix(30).joined(separator: "\n")
    }
    
    private func recentURLs() -> [URL] {
        let root = WorkspaceView.rootDirectory()
        return recentRaw.split(separator: "\n")
            .map { root.appendingPathComponent(String($0.drop(while: { $0 == "/" }))) }
            .filter { FileManager.default.fileExists(atPath: $0.path) }
    }
    
    private func pasteAsFile() {
        guard let text = UIPasteboard.general.string, !text.isEmpty else {
            alertMessage = l10n.t("The clipboard has no text", "В буфере обмена нет текста")
            showStatusAlert = true
            return
        }
        let url = FileUtils.uniqueURL(in: currentDirectory, name: "clipboard.txt")
        try? text.write(to: url, atomically: true, encoding: .utf8)
        Haptics.success()
        loadItems()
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
    @State private var saveMessage: String?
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
            ToolbarItemGroup(placement: .navigationBarTrailing) {
                Button {
                    Task {
                        let ok = await PhotosSaver.save(url: fileURL, isVideo: true)
                        saveMessage = ok ? l10n.t("Saved to Photos", "Сохранено в Фото")
                                         : l10n.t("Allow Photos access in Settings → Permissions", "Разреши доступ к Фото: Настройки → Разрешения")
                    }
                } label: {
                    Image(systemName: "square.and.arrow.down")
                }
                Button { shareItems = ShareItems(urls: [fileURL]) } label: {
                    Image(systemName: "square.and.arrow.up")
                }
            }
        }
        .sheet(item: $shareItems) { share in
            ActivityView(items: share.urls)
        }
        .alert(l10n.infoTitle, isPresented: Binding(get: { saveMessage != nil }, set: { if !$0 { saveMessage = nil } })) {
            Button(l10n.ok, role: .cancel) {}
        } message: {
            Text(saveMessage ?? "")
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
    @State private var saveMessage: String?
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
                    let url = urls[min(selection, urls.count - 1)]
                    Task {
                        let ok = await PhotosSaver.save(url: url, isVideo: false)
                        saveMessage = ok ? l10n.t("Saved to Photos", "Сохранено в Фото")
                                         : l10n.t("Allow Photos access in Settings → Permissions", "Разреши доступ к Фото: Настройки → Разрешения")
                    }
                } label: {
                    Image(systemName: "square.and.arrow.down")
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
        .alert(l10n.infoTitle, isPresented: Binding(get: { saveMessage != nil }, set: { if !$0 { saveMessage = nil } })) {
            Button(l10n.ok, role: .cancel) {}
        } message: {
            Text(saveMessage ?? "")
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
    
    @AppStorage("appLockEnabled") private var appLockEnabled: Bool = false
    @AppStorage("useTrash") private var useTrash: Bool = true
    @AppStorage("trashRetentionDays") private var trashRetentionDays: Int = 30
    @AppStorage("notifyOnExtract") private var notifyOnExtract: Bool = true
    @State private var showPermissions = false
    
    @State private var statusAlert = ""
    @State private var showAlert = false
    
    let iconPresets: [AppIconPreset] = [
        AppIconPreset(id: "Default", displayTitle: "Developer Tools", iconName: nil, assetFileName: nil, fallbackSymbol: "hammer.fill", fallbackColor: .purple),
        AppIconPreset(id: "settings", displayTitle: "Settings", iconName: "settings", assetFileName: "settings.webp", fallbackSymbol: "gearshape.fill", fallbackColor: .gray),
        AppIconPreset(id: "safari", displayTitle: "Safari", iconName: "safari", assetFileName: "safari.jpg", fallbackSymbol: "safari.fill", fallbackColor: .blue),
        AppIconPreset(id: "applemusic", displayTitle: "Music", iconName: "applemusic", assetFileName: "applemusic.webp", fallbackSymbol: "music.note", fallbackColor: .pink),
        AppIconPreset(id: "spotify", displayTitle: "Spotify", iconName: "spotify", assetFileName: "spotify.jpg", fallbackSymbol: "waveform", fallbackColor: .green),
        AppIconPreset(id: "ayugram", displayTitle: "AyuGram", iconName: "ayugram", assetFileName: "ayugram.png", fallbackSymbol: "paperplane.fill", fallbackColor: .cyan),
        AppIconPreset(id: "TrollStore", displayTitle: "TrollStore", iconName: "TrollStore", assetFileName: "TrollStore.webp", fallbackSymbol: "shippingbox.fill", fallbackColor: .indigo),
        AppIconPreset(id: "dopamine", displayTitle: "Dopamine", iconName: "dopamine", assetFileName: "dopamine.jpg", fallbackSymbol: "bolt.fill", fallbackColor: .orange),
        AppIconPreset(id: "scarlet", displayTitle: "Scarlet", iconName: "scarlet", assetFileName: "scarlet.jpg", fallbackSymbol: "flame.fill", fallbackColor: .red),
        AppIconPreset(id: "sideloadly", displayTitle: "Sideloadly", iconName: "sideloadly", assetFileName: "sideloadly.png", fallbackSymbol: "arrow.down.app.fill", fallbackColor: .teal)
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
                
                // 8b. Security & permissions
                themedSection(l10n.t("Security & permissions", "Безопасность и разрешения")) {
                    Toggle(l10n.t("Lock app with Face ID / passcode", "Блокировка Face ID / паролем"), isOn: appLockBinding)
                    Toggle(l10n.t("Notify when extraction finishes", "Уведомлять о завершении распаковки"), isOn: $notifyOnExtract)
                    Button(l10n.t("Manage permissions", "Управление разрешениями")) { showPermissions = true }
                }
                
                // 8c. Trash
                themedSection(l10n.t("Trash", "Корзина")) {
                    Toggle(l10n.t("Move deleted files to Trash", "Удалять файлы в корзину"), isOn: $useTrash)
                    Picker(l10n.t("Empty automatically", "Очищать автоматически"), selection: $trashRetentionDays) {
                        Text(l10n.t("Never", "Никогда")).tag(0)
                        Text(l10n.t("After 7 days", "Через 7 дней")).tag(7)
                        Text(l10n.t("After 14 days", "Через 14 дней")).tag(14)
                        Text(l10n.t("After 30 days", "Через 30 дней")).tag(30)
                    }
                    NavigationLink(destination: TrashView(l10n: l10n, accentColor: accentColor)) {
                        HStack {
                            Label(l10n.t("Open Trash", "Открыть корзину"), systemImage: "trash")
                            Spacer()
                            Text(ByteCountFormatter.string(fromByteCount: TrashStore.totalSize(), countStyle: .file))
                                .foregroundColor(.secondary)
                        }
                    }
                }
                
                // 8d. Tools
                themedSection(l10n.t("Tools", "Инструменты")) {
                    NavigationLink(destination: StorageAnalyticsView(l10n: l10n, accentColor: accentColor)) {
                        Label(l10n.t("Storage analytics", "Анализ хранилища"), systemImage: "chart.pie.fill")
                    }
                    NavigationLink(destination: DuplicateFinderView(l10n: l10n, accentColor: accentColor)) {
                        Label(l10n.t("Find duplicate files", "Поиск дубликатов"), systemImage: "square.on.square")
                    }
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
                
                // 10. About / Credits (moved here from its own tab)
                themedSection(l10n.t("About", "О приложении")) {
                    NavigationLink(destination: CreditsView(l10n: l10n, accentColor: accentColor)) {
                        Label(l10n.creditsTitle, systemImage: "sparkles")
                    }
                }
            }
            .themedScroll(theme)
            .navigationTitle(l10n.settingsTitle)
            .sheet(isPresented: $showPermissions) {
                PermissionsView(l10n: l10n, accentColor: accentColor)
                    .accentColor(accentColor)
            }
            .alert(l10n.infoTitle, isPresented: $showAlert) {
                Button(l10n.ok, role: .cancel) {}
            } message: {
                Text(statusAlert)
            }
        }
        .navigationViewStyle(.stack)
    }
    
    private var appLockBinding: Binding<Bool> {
        Binding(
            get: { appLockEnabled },
            set: { newValue in
                if newValue {
                    Task {
                        let ok = await AppLock.authenticate(
                            reason: l10n.t("Enable app lock", "Включить блокировку приложения"),
                            allowIfUnavailable: false
                        )
                        if ok {
                            appLockEnabled = true
                        } else {
                            statusAlert = l10n.t("Set up Face ID or a device passcode first.", "Сначала настрой Face ID или пароль устройства.")
                            showAlert = true
                        }
                    }
                } else {
                    appLockEnabled = false
                }
            }
        )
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

// MARK: - 4. Credits Tab
struct CreditsView: View {
    let l10n: L10n
    let accentColor: Color
    
    var body: some View {
        Group {
            ScrollView {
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
                        FeatureRow(icon: "photo.on.rectangle.angled", text: l10n.t("Photo viewer: zoom, swipe, GIF, HEIC, WebP, slideshow", "Просмотр фото: зум, свайп, GIF, HEIC, WebP, слайдшоу"), color: accentColor)
                        FeatureRow(icon: "music.note.list", text: l10n.t("Audio player with playlist, shuffle, repeat, speed and lock-screen controls", "Аудиоплеер: плейлист, перемешивание, повтор, скорость, управление с экрана блокировки"), color: accentColor)
                        FeatureRow(icon: "shippingbox.fill", text: l10n.t("Open ZIP / IPA as archives, browse inside, preview and extract", "ZIP / IPA открываются как архивы: просмотр внутри, превью и распаковка"), color: accentColor)
                        FeatureRow(icon: "trash.fill", text: l10n.t("Trash with restore, auto-empty and duplicate finder", "Корзина с восстановлением, автоочисткой и поиском дубликатов"), color: accentColor)
                        FeatureRow(icon: "faceid", text: l10n.t("App lock with Face ID and storage analytics", "Блокировка Face ID и анализ хранилища"), color: accentColor)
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
            .background(Color(UIColor.systemGroupedBackground).ignoresSafeArea())
            .navigationTitle(l10n.creditsTitle)
        }
    }
}

struct FeatureRow: View {
    let icon: String
    let text: String
    let color: Color
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(color)
                .frame(width: 22)
            Text(text)
                .font(.subheadline)
                .foregroundColor(.primary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

// MARK: - ======================= EXTENSIONS (v2) =======================

// MARK: - Localization shortcut
extension L10n {
    func t(_ en: String, _ ru: String) -> String { isRu ? ru : en }
}

// MARK: - File kinds & item helpers
enum FileKind: Hashable {
    case folder, image, video, audio, archive, pdf, html, text
}

enum FileTypes {
    static let image: Set<String> = ["jpg", "jpeg", "png", "gif", "heic", "heif", "webp", "bmp", "tiff", "tif", "ico", "dng", "jp2", "avif"]
    static let video: Set<String> = ["mp4", "mov", "m4v", "3gp", "3g2", "avi", "mkv", "webm", "mpg", "mpeg"]
    static let audio: Set<String> = ["mp3", "m4a", "wav", "aac", "flac", "caf", "aif", "aiff", "m4b", "amr", "ogg", "opus", "mp2"]
    static let archive: Set<String> = ["zip", "ipa", "jar", "apk"]
    
    static func kind(forExtension ext: String, isDirectory: Bool = false) -> FileKind {
        if isDirectory { return .folder }
        let e = ext.lowercased()
        if image.contains(e) { return .image }
        if video.contains(e) { return .video }
        if audio.contains(e) { return .audio }
        if archive.contains(e) { return .archive }
        if e == "pdf" { return .pdf }
        if ["html", "htm", "svg"].contains(e) { return .html }
        return .text
    }
}

extension WorkspaceItem {
    var kind: FileKind { FileTypes.kind(forExtension: fileExtension, isDirectory: isDirectory) }
    
    var iconName: String {
        switch kind {
        case .folder: return "folder.fill"
        case .image: return "photo.fill"
        case .video: return "film.fill"
        case .audio: return "music.note"
        case .archive: return "archivebox.fill"
        case .pdf: return "doc.richtext.fill"
        case .html: return "globe"
        case .text:
            switch fileExtension {
            case "swift": return "swift"
            case "json", "plist", "xml": return "curlybraces"
            default: return "doc.text.fill"
            }
        }
    }
    
    var iconColor: Color {
        switch kind {
        case .folder: return .blue
        case .image: return .teal
        case .video, .audio: return .orange
        case .archive: return .yellow
        case .pdf: return .red
        case .html: return .purple
        case .text:
            switch fileExtension {
            case "swift": return .red
            case "json", "plist": return .green
            default: return .secondary
            }
        }
    }
    
    var kindBadge: String? {
        switch kind {
        case .image: return "IMAGE"
        case .video: return "VIDEO"
        case .audio: return "AUDIO"
        case .archive: return "ARCHIVE"
        case .pdf: return "PDF"
        default: return nil
        }
    }
    
    var trailingIcon: String {
        switch kind {
        case .audio, .video: return "play.circle.fill"
        case .image: return "eye"
        case .archive: return "archivebox"
        default: return "chevron.right"
        }
    }
}

// MARK: - Interface themes
struct AppTheme: Identifiable, Equatable {
    let id: String
    let nameEn: String
    let nameRu: String
    let background: Color
    let card: Color
    let scheme: ColorScheme?
    let isCustom: Bool
    
    var rowBackground: Color? { isCustom ? card : nil }
    
    func title(_ l10n: L10n) -> String { l10n.isRu ? nameRu : nameEn }
    
    static let standard = AppTheme(
        id: "default", nameEn: "Default", nameRu: "Стандарт",
        background: Color(UIColor.systemGroupedBackground),
        card: Color(UIColor.secondarySystemGroupedBackground),
        scheme: nil, isCustom: false
    )
    
    static let all: [AppTheme] = [
        standard,
        AppTheme(id: "graphite", nameEn: "Graphite", nameRu: "Графит", background: Color(hexValue: 0x1C1C1E), card: Color(hexValue: 0x2C2C2E), scheme: .dark, isCustom: true),
        AppTheme(id: "midnight", nameEn: "Midnight", nameRu: "Полночь", background: Color(hexValue: 0x0B1020), card: Color(hexValue: 0x151B33), scheme: .dark, isCustom: true),
        AppTheme(id: "amoled", nameEn: "AMOLED", nameRu: "AMOLED", background: Color(hexValue: 0x000000), card: Color(hexValue: 0x101010), scheme: .dark, isCustom: true),
        AppTheme(id: "ocean", nameEn: "Ocean", nameRu: "Океан", background: Color(hexValue: 0x06202B), card: Color(hexValue: 0x0B3445), scheme: .dark, isCustom: true),
        AppTheme(id: "forest", nameEn: "Forest", nameRu: "Лес", background: Color(hexValue: 0x0D1F17), card: Color(hexValue: 0x16322A), scheme: .dark, isCustom: true),
        AppTheme(id: "sunset", nameEn: "Sunset", nameRu: "Закат", background: Color(hexValue: 0x2A1020), card: Color(hexValue: 0x3D1A2E), scheme: .dark, isCustom: true),
        AppTheme(id: "paper", nameEn: "Paper", nameRu: "Бумага", background: Color(hexValue: 0xF6F1E7), card: Color(hexValue: 0xFFFFFF), scheme: .light, isCustom: true),
        AppTheme(id: "mint", nameEn: "Mint", nameRu: "Мята", background: Color(hexValue: 0xE8F5EE), card: Color(hexValue: 0xFFFFFF), scheme: .light, isCustom: true),
        AppTheme(id: "lavender", nameEn: "Lavender", nameRu: "Лаванда", background: Color(hexValue: 0xEFEAF8), card: Color(hexValue: 0xFFFFFF), scheme: .light, isCustom: true)
    ]
    
    static func byID(_ id: String) -> AppTheme {
        all.first(where: { $0.id == id }) ?? standard
    }
}

private struct AppThemeKey: EnvironmentKey {
    static let defaultValue: AppTheme = .standard
}

extension EnvironmentValues {
    var appTheme: AppTheme {
        get { self[AppThemeKey.self] }
        set { self[AppThemeKey.self] = newValue }
    }
}

struct ThemedScrollBackground: ViewModifier {
    let theme: AppTheme
    
    @ViewBuilder
    func body(content: Content) -> some View {
        if theme.isCustom {
            if #available(iOS 16.0, *) {
                content
                    .scrollContentBackground(.hidden)
                    .background(theme.background.ignoresSafeArea())
            } else {
                content.background(theme.background.ignoresSafeArea())
            }
        } else {
            content
        }
    }
}

extension View {
    func themedScroll(_ theme: AppTheme) -> some View {
        modifier(ThemedScrollBackground(theme: theme))
    }
}

enum ThemeAppearance {
    static func apply(_ theme: AppTheme) {
        let nav = UINavigationBarAppearance()
        let tab = UITabBarAppearance()
        if theme.isCustom {
            nav.configureWithOpaqueBackground()
            nav.backgroundColor = UIColor(theme.background)
            tab.configureWithOpaqueBackground()
            tab.backgroundColor = UIColor(theme.card)
            UITableView.appearance().backgroundColor = .clear
        } else {
            nav.configureWithDefaultBackground()
            tab.configureWithDefaultBackground()
            UITableView.appearance().backgroundColor = nil
        }
        UINavigationBar.appearance().standardAppearance = nav
        UINavigationBar.appearance().compactAppearance = nav
        UINavigationBar.appearance().scrollEdgeAppearance = nav
        UITabBar.appearance().standardAppearance = tab
        UITabBar.appearance().scrollEdgeAppearance = tab
    }
}

extension Color {
    init(hexValue: UInt32) {
        self.init(
            .sRGB,
            red: Double((hexValue >> 16) & 0xFF) / 255,
            green: Double((hexValue >> 8) & 0xFF) / 255,
            blue: Double(hexValue & 0xFF) / 255,
            opacity: 1
        )
    }
    
    init?(hex: String) {
        var s = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        if s.hasPrefix("#") { s.removeFirst() }
        guard s.count == 6, let v = UInt32(s, radix: 16) else { return nil }
        self.init(hexValue: v)
    }
    
    var hexString: String {
        var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        UIColor(self).getRed(&r, green: &g, blue: &b, alpha: &a)
        return String(format: "#%02X%02X%02X", Int(r * 255), Int(g * 255), Int(b * 255))
    }
}

// MARK: - Haptics
enum Haptics {
    static var enabled: Bool {
        UserDefaults.standard.object(forKey: "hapticsEnabled") as? Bool ?? true
    }
    static func tap() {
        guard enabled else { return }
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
    }
    static func select() {
        guard enabled else { return }
        UISelectionFeedbackGenerator().selectionChanged()
    }
    static func success() {
        guard enabled else { return }
        UINotificationFeedbackGenerator().notificationOccurred(.success)
    }
}

// MARK: - File utils
enum FileUtils {
    static func uniqueURL(in dir: URL, name: String) -> URL {
        let fm = FileManager.default
        var candidate = dir.appendingPathComponent(name)
        if !fm.fileExists(atPath: candidate.path) { return candidate }
        let base = (name as NSString).deletingPathExtension
        let ext = (name as NSString).pathExtension
        var n = 2
        while true {
            let newName = ext.isEmpty ? "\(base) \(n)" : "\(base) \(n).\(ext)"
            candidate = dir.appendingPathComponent(newName)
            if !fm.fileExists(atPath: candidate.path) { return candidate }
            n += 1
        }
    }
    
    static func previewsDirectory() -> URL {
        let dir = FileManager.default.temporaryDirectory.appendingPathComponent("Previews", isDirectory: true)
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir
    }
    
    static func clearCaches() {
        try? FileManager.default.removeItem(at: FileManager.default.temporaryDirectory.appendingPathComponent("Previews"))
        ThumbnailCache.shared.clear()
    }
    
    static func freeDiskSpace() -> String {
        let url = URL(fileURLWithPath: NSHomeDirectory())
        if let bytes = try? url.resourceValues(forKeys: [.volumeAvailableCapacityForImportantUsageKey]).volumeAvailableCapacityForImportantUsage {
            return ByteCountFormatter.string(fromByteCount: bytes, countStyle: .file)
        }
        return "—"
    }
    
    static func folderStats(_ url: URL) -> (count: Int, bytes: Int64) {
        guard let en = FileManager.default.enumerator(at: url, includingPropertiesForKeys: [.fileSizeKey, .isDirectoryKey]) else { return (0, 0) }
        var count = 0
        var total: Int64 = 0
        for case let u as URL in en {
            let v = try? u.resourceValues(forKeys: [.fileSizeKey, .isDirectoryKey])
            if v?.isDirectory != true {
                count += 1
                total += Int64(v?.fileSize ?? 0)
            }
        }
        return (count, total)
    }
}

// MARK: - Image loading & thumbnails
enum ImageLoader {
    static func downsample(url: URL, maxPixel: CGFloat) -> UIImage? {
        let srcOpts = [kCGImageSourceShouldCache: false] as CFDictionary
        guard let src = CGImageSourceCreateWithURL(url as CFURL, srcOpts) else { return nil }
        let opts: [CFString: Any] = [
            kCGImageSourceCreateThumbnailFromImageAlways: true,
            kCGImageSourceShouldCacheImmediately: true,
            kCGImageSourceCreateThumbnailWithTransform: true,
            kCGImageSourceThumbnailMaxPixelSize: maxPixel
        ]
        guard let cg = CGImageSourceCreateThumbnailAtIndex(src, 0, opts as CFDictionary) else { return nil }
        return UIImage(cgImage: cg)
    }
    
    static func animatedGIF(url: URL) -> UIImage? {
        guard let src = CGImageSourceCreateWithURL(url as CFURL, nil) else { return nil }
        let count = CGImageSourceGetCount(src)
        guard count > 1 else { return nil }
        var frames: [UIImage] = []
        var duration = 0.0
        for i in 0..<min(count, 200) {
            guard let cg = CGImageSourceCreateImageAtIndex(src, i, nil) else { continue }
            frames.append(UIImage(cgImage: cg))
            let props = CGImageSourceCopyPropertiesAtIndex(src, i, nil) as? [CFString: Any]
            let gif = props?[kCGImagePropertyGIFDictionary] as? [CFString: Any]
            var delay = (gif?[kCGImagePropertyGIFUnclampedDelayTime] as? Double) ?? (gif?[kCGImagePropertyGIFDelayTime] as? Double) ?? 0.1
            if delay < 0.02 { delay = 0.1 }
            duration += delay
        }
        return UIImage.animatedImage(with: frames, duration: duration)
    }
    
    static func load(url: URL) -> UIImage? {
        if url.pathExtension.lowercased() == "gif", let animated = animatedGIF(url: url) { return animated }
        return downsample(url: url, maxPixel: 4096) ?? UIImage(contentsOfFile: url.path)
    }
}

final class ThumbnailCache {
    static let shared = ThumbnailCache()
    private let cache = NSCache<NSString, UIImage>()
    
    func clear() { cache.removeAllObjects() }
    
    func thumbnail(for item: WorkspaceItem, pixel: CGFloat) async -> UIImage? {
        guard item.kind == .image || item.kind == .video else { return nil }
        let key = "\(item.url.path)|\(item.modifiedDate.timeIntervalSince1970)|\(Int(pixel))" as NSString
        if let hit = cache.object(forKey: key) { return hit }
        let url = item.url
        let isVideo = item.kind == .video
        let image: UIImage? = await Task.detached(priority: .utility) { () -> UIImage? in
            if isVideo {
                let asset = AVURLAsset(url: url)
                let gen = AVAssetImageGenerator(asset: asset)
                gen.appliesPreferredTrackTransform = true
                gen.maximumSize = CGSize(width: pixel, height: pixel)
                for seconds in [1.0, 0.0] {
                    if let cg = try? gen.copyCGImage(at: CMTime(seconds: seconds, preferredTimescale: 600), actualTime: nil) {
                        return UIImage(cgImage: cg)
                    }
                }
                return nil
            }
            return ImageLoader.downsample(url: url, maxPixel: pixel)
        }.value
        if let image = image { cache.setObject(image, forKey: key) }
        return image
    }
}

struct ThumbnailView: View {
    let item: WorkspaceItem
    let side: CGFloat
    let pixel: CGFloat
    @State private var image: UIImage?
    
    var body: some View {
        ZStack {
            if let image = image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
                    .frame(width: side, height: side)
                    .clipped()
                if item.kind == .video {
                    Image(systemName: "play.fill")
                        .font(.system(size: side * 0.28))
                        .foregroundColor(.white)
                        .shadow(radius: 2)
                }
            } else {
                RoundedRectangle(cornerRadius: side * 0.2)
                    .fill(item.iconColor.opacity(0.14))
                Image(systemName: item.iconName)
                    .font(.system(size: side * 0.45))
                    .foregroundColor(item.iconColor)
            }
        }
        .frame(width: side, height: side)
        .clipShape(RoundedRectangle(cornerRadius: side * 0.2))
        .task(id: item.url) {
            image = await ThumbnailCache.shared.thumbnail(for: item, pixel: pixel)
        }
    }
}

// MARK: - Share sheet
struct ShareItems: Identifiable {
    let id = UUID()
    let urls: [URL]
}

struct ActivityView: UIViewControllerRepresentable {
    let items: [Any]
    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: items, applicationActivities: nil)
    }
    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

// MARK: - Item info (with checksums)
struct ItemInfoView: View {
    let item: WorkspaceItem
    let l10n: L10n
    let accentColor: Color
    @Environment(\.dismiss) private var dismiss
    
    @State private var md5 = ""
    @State private var sha256 = ""
    @State private var computing = false
    @State private var folderSummary = ""
    
    var body: some View {
        NavigationView {
            Form {
                Section {
                    row(l10n.t("Name", "Имя"), item.name)
                    row(l10n.t("Type", "Тип"), item.isDirectory ? l10n.t("Folder", "Папка") : (item.fileExtension.isEmpty ? "—" : item.fileExtension.uppercased()))
                    if item.isDirectory {
                        row(l10n.t("Contents", "Содержимое"), folderSummary.isEmpty ? "…" : folderSummary)
                    } else {
                        row(l10n.t("Size", "Размер"), "\(item.formattedSize) (\(item.size) B)")
                    }
                    row(l10n.t("Modified", "Изменён"), item.modifiedDate.formatted(date: .abbreviated, time: .standard))
                    row(l10n.t("Path", "Путь"), item.url.path)
                }
                
                if !item.isDirectory {
                    Section(header: Text(l10n.t("Checksums", "Контрольные суммы"))) {
                        if computing {
                            ProgressView()
                        } else if sha256.isEmpty {
                            Button(l10n.t("Calculate MD5 / SHA-256", "Посчитать MD5 / SHA-256")) { computeHashes() }
                                .foregroundColor(accentColor)
                        } else {
                            row("MD5", md5)
                            row("SHA-256", sha256)
                            Button(l10n.t("Copy SHA-256", "Копировать SHA-256")) { UIPasteboard.general.string = sha256 }
                                .foregroundColor(accentColor)
                        }
                    }
                }
            }
            .navigationTitle(l10n.infoTitle)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button(l10n.done) { dismiss() }
                }
            }
            .task {
                if item.isDirectory {
                    let url = item.url
                    let stats = await Task.detached { FileUtils.folderStats(url) }.value
                    folderSummary = l10n.t("\(stats.count) files, ", "файлов: \(stats.count), ")
                        + ByteCountFormatter.string(fromByteCount: stats.bytes, countStyle: .file)
                }
            }
        }
    }
    
    private func row(_ title: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title).font(.caption).foregroundColor(.secondary)
            Text(value).font(.system(.footnote, design: .monospaced)).textSelection(.enabled)
        }
    }
    
    private func computeHashes() {
        computing = true
        let url = item.url
        Task {
            let result = await Task.detached(priority: .userInitiated) { () -> (String, String) in
                var m = Insecure.MD5()
                var s = SHA256()
                if let fh = try? FileHandle(forReadingFrom: url) {
                    defer { try? fh.close() }
                    while let chunk = try? fh.read(upToCount: 1 << 20), !chunk.isEmpty {
                        m.update(data: chunk)
                        s.update(data: chunk)
                    }
                }
                let md = m.finalize().map { String(format: "%02x", $0) }.joined()
                let sh = s.finalize().map { String(format: "%02x", $0) }.joined()
                return (md, sh)
            }.value
            await MainActor.run {
                md5 = result.0
                sha256 = result.1
                computing = false
            }
        }
    }
}

// MARK: - Folder picker (move / copy)
struct FolderPickerSheet: View {
    let root: URL
    let startDirectory: URL
    let excluded: [URL]
    let title: String
    let l10n: L10n
    let accentColor: Color
    let onPick: (URL) -> Void
    
    @Environment(\.dismiss) private var dismiss
    @State private var current: URL
    @State private var folders: [URL] = []
    
    init(root: URL, startDirectory: URL, excluded: [URL], title: String, l10n: L10n, accentColor: Color, onPick: @escaping (URL) -> Void) {
        self.root = root
        self.startDirectory = startDirectory
        self.excluded = excluded
        self.title = title
        self.l10n = l10n
        self.accentColor = accentColor
        self.onPick = onPick
        _current = State(initialValue: startDirectory)
    }
    
    private var isAtRoot: Bool { current.standardizedFileURL == root.standardizedFileURL }
    
    private var isInsideExcluded: Bool {
        let path = current.standardizedFileURL.path
        return excluded.contains { ex in
            let e = ex.standardizedFileURL.path
            return path == e || path.hasPrefix(e + "/")
        }
    }
    
    var body: some View {
        NavigationView {
            List {
                if !isAtRoot {
                    Button {
                        current = current.deletingLastPathComponent()
                    } label: {
                        Label("..", systemImage: "arrow.up.doc.fill")
                    }
                }
                ForEach(folders, id: \.self) { folder in
                    Button {
                        current = folder
                    } label: {
                        Label(folder.lastPathComponent, systemImage: "folder.fill")
                    }
                }
            }
            .navigationTitle(isAtRoot ? title : current.lastPathComponent)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(l10n.cancel) { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(l10n.t("Choose", "Выбрать")) {
                        onPick(current)
                        dismiss()
                    }
                    .disabled(isInsideExcluded)
                }
            }
            .onAppear(perform: loadFolders)
            .onChange(of: current) { _ in loadFolders() }
        }
        .accentColor(accentColor)
    }
    
    private func loadFolders() {
        let urls = (try? FileManager.default.contentsOfDirectory(at: current, includingPropertiesForKeys: [.isDirectoryKey], options: [.skipsHiddenFiles])) ?? []
        folders = urls
            .filter { (try? $0.resourceValues(forKeys: [.isDirectoryKey]).isDirectory) == true }
            .filter { url in !excluded.contains { $0.standardizedFileURL == url.standardizedFileURL } }
            .sorted { $0.lastPathComponent.localizedCaseInsensitiveCompare($1.lastPathComponent) == .orderedAscending }
    }
}

// MARK: - Routing for every kind of file
struct FileDestinationView: View {
    let file: OpenedFile
    let extractDirectory: URL
    let l10n: L10n
    let accentColor: Color
    var onExtracted: () -> Void = {}
    
    var body: some View {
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
            ArchiveBrowserView(zipURL: file.url, extractDirectory: extractDirectory, l10n: l10n, accentColor: accentColor, onExtracted: onExtracted)
        default:
            CodeEditorView(fileURL: file.url, l10n: l10n, accentColor: accentColor)
        }
    }
}

// MARK: - ZIP / IPA archive engine (no third-party libraries)
enum ZipError: LocalizedError {
    case notZip, corrupt, encrypted, unsupportedMethod(Int), unsafePath
    
    var errorDescription: String? {
        switch self {
        case .notZip: return "Not a valid ZIP archive."
        case .corrupt: return "The archive is corrupted."
        case .encrypted: return "Password-protected archives are not supported."
        case .unsupportedMethod(let m): return "Unsupported compression method (\(m))."
        case .unsafePath: return "The archive contains an unsafe path and was blocked."
        }
    }
}

struct ZipEntry: Hashable {
    let path: String
    let isDirectory: Bool
    let compressedSize: UInt64
    let uncompressedSize: UInt64
    let method: UInt16
    let localHeaderOffset: UInt64
    let isEncrypted: Bool
}

private extension Data {
    func le16(_ o: Int) -> UInt16 {
        UInt16(self[startIndex + o]) | (UInt16(self[startIndex + o + 1]) << 8)
    }
    func le32(_ o: Int) -> UInt32 {
        UInt32(le16(o)) | (UInt32(le16(o + 2)) << 16)
    }
    func le64(_ o: Int) -> UInt64 {
        UInt64(le32(o)) | (UInt64(le32(o + 4)) << 32)
    }
}

final class ZipArchive {
    let url: URL
    private(set) var entries: [ZipEntry] = []
    
    init(url: URL) throws {
        self.url = url
        let fh = try FileHandle(forReadingFrom: url)
        defer { try? fh.close() }
        
        let fileSize = try fh.seekToEnd()
        guard fileSize >= 22 else { throw ZipError.notZip }
        let tailSize = min(fileSize, 65_557)
        try fh.seek(toOffset: fileSize - tailSize)
        guard let tail = try fh.read(upToCount: Int(tailSize)), tail.count >= 22 else { throw ZipError.notZip }
        
        // Locate "End of central directory"
        var eocd = -1
        var i = tail.count - 22
        while i >= 0 {
            if tail.le32(i) == 0x06054b50 { eocd = i; break }
            i -= 1
        }
        guard eocd >= 0 else { throw ZipError.notZip }
        
        var total = UInt64(tail.le16(eocd + 10))
        var cdSize = UInt64(tail.le32(eocd + 12))
        var cdOffset = UInt64(tail.le32(eocd + 16))
        
        // ZIP64
        if total == 0xFFFF || cdSize == 0xFFFF_FFFF || cdOffset == 0xFFFF_FFFF {
            let loc = eocd - 20
            if loc >= 0, tail.le32(loc) == 0x07064b50 {
                try fh.seek(toOffset: tail.le64(loc + 8))
                guard let z = try fh.read(upToCount: 56), z.count >= 56, z.le32(0) == 0x06064b50 else { throw ZipError.corrupt }
                total = z.le64(32)
                cdSize = z.le64(40)
                cdOffset = z.le64(48)
            }
        }
        
        guard total > 0, cdSize > 0 else { return }
        try fh.seek(toOffset: cdOffset)
        guard let cd = try fh.read(upToCount: Int(cdSize)), cd.count == Int(cdSize) else { throw ZipError.corrupt }
        
        var pos = 0
        var list: [ZipEntry] = []
        while pos + 46 <= cd.count, cd.le32(pos) == 0x02014b50 {
            let flags = cd.le16(pos + 8)
            let method = cd.le16(pos + 10)
            var comp = UInt64(cd.le32(pos + 20))
            var uncomp = UInt64(cd.le32(pos + 24))
            let nameLen = Int(cd.le16(pos + 28))
            let extraLen = Int(cd.le16(pos + 30))
            let commentLen = Int(cd.le16(pos + 32))
            var offset = UInt64(cd.le32(pos + 42))
            guard pos + 46 + nameLen + extraLen + commentLen <= cd.count else { throw ZipError.corrupt }
            
            let nameStart = cd.startIndex + pos + 46
            let nameData = cd.subdata(in: nameStart..<(nameStart + nameLen))
            var name = String(data: nameData, encoding: .utf8) ?? String(data: nameData, encoding: .isoLatin1) ?? ""
            name = name.replacingOccurrences(of: "\\", with: "/")
            
            // ZIP64 extra field
            if comp == 0xFFFF_FFFF || uncomp == 0xFFFF_FFFF || offset == 0xFFFF_FFFF {
                var e = pos + 46 + nameLen
                let end = e + extraLen
                while e + 4 <= end {
                    let id = cd.le16(e)
                    let size = Int(cd.le16(e + 2))
                    if id == 1 {
                        var p = e + 4
                        if uncomp == 0xFFFF_FFFF, p + 8 <= end { uncomp = cd.le64(p); p += 8 }
                        if comp == 0xFFFF_FFFF, p + 8 <= end { comp = cd.le64(p); p += 8 }
                        if offset == 0xFFFF_FFFF, p + 8 <= end { offset = cd.le64(p); p += 8 }
                    }
                    e += 4 + size
                }
            }
            
            if !name.isEmpty {
                list.append(ZipEntry(
                    path: name,
                    isDirectory: name.hasSuffix("/"),
                    compressedSize: comp,
                    uncompressedSize: uncomp,
                    method: method,
                    localHeaderOffset: offset,
                    isEncrypted: (flags & 0x1) != 0
                ))
            }
            pos += 46 + nameLen + extraLen + commentLen
        }
        // Hide macOS resource-fork junk
        entries = list.filter { !$0.path.hasPrefix("__MACOSX/") }
    }
    
    var totalUncompressedSize: UInt64 { entries.reduce(0) { $0 + $1.uncompressedSize } }
    var totalCompressedSize: UInt64 { entries.reduce(0) { $0 + $1.compressedSize } }
    var fileCount: Int { entries.filter { !$0.isDirectory }.count }
    
    /// Extracts the given entries (or everything) into `directory`, keeping the folder structure.
    @discardableResult
    func extractAll(to directory: URL, entries subset: [ZipEntry]? = nil, progress: ((Int, Int) -> Void)? = nil) throws -> Int {
        let list = subset ?? entries
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        var done = 0
        for entry in list {
            let target = try safeURL(for: entry.path, in: directory)
            if entry.isDirectory {
                try FileManager.default.createDirectory(at: target, withIntermediateDirectories: true)
            } else {
                try extract(entry, to: target)
            }
            done += 1
            progress?(done, list.count)
        }
        return done
    }
    
    func extract(_ entry: ZipEntry, to destination: URL) throws {
        if entry.isEncrypted { throw ZipError.encrypted }
        let fm = FileManager.default
        try fm.createDirectory(at: destination.deletingLastPathComponent(), withIntermediateDirectories: true)
        if fm.fileExists(atPath: destination.path) { try fm.removeItem(at: destination) }
        fm.createFile(atPath: destination.path, contents: nil)
        
        let input = try FileHandle(forReadingFrom: url)
        defer { try? input.close() }
        let output = try FileHandle(forWritingTo: destination)
        defer { try? output.close() }
        
        try input.seek(toOffset: entry.localHeaderOffset)
        guard let header = try input.read(upToCount: 30), header.count == 30, header.le32(0) == 0x04034b50 else {
            throw ZipError.corrupt
        }
        let skip = UInt64(header.le16(26)) + UInt64(header.le16(28))
        try input.seek(toOffset: entry.localHeaderOffset + 30 + skip)
        
        switch entry.method {
        case 0:
            try copyStored(entry, from: input, to: output)
        case 8:
            try inflate(entry, from: input, to: output)
        default:
            throw ZipError.unsupportedMethod(Int(entry.method))
        }
    }
    
    private func copyStored(_ entry: ZipEntry, from input: FileHandle, to output: FileHandle) throws {
        var remaining = entry.compressedSize
        while remaining > 0 {
            let want = Int(min(UInt64(262_144), remaining))
            guard let chunk = try input.read(upToCount: want), !chunk.isEmpty else { throw ZipError.corrupt }
            try output.write(contentsOf: chunk)
            remaining -= UInt64(chunk.count)
        }
    }
    
    /// Streaming raw-DEFLATE decoder (Apple's COMPRESSION_ZLIB decodes raw deflate, exactly what ZIP stores).
    private func inflate(_ entry: ZipEntry, from input: FileHandle, to output: FileHandle) throws {
        let bufSize = 64 * 1024
        let src = UnsafeMutablePointer<UInt8>.allocate(capacity: bufSize)
        let dst = UnsafeMutablePointer<UInt8>.allocate(capacity: bufSize)
        defer {
            src.deallocate()
            dst.deallocate()
        }
        
        var stream = compression_stream(dst_ptr: dst, dst_size: 0, src_ptr: UnsafePointer(src), src_size: 0, state: nil)
        guard compression_stream_init(&stream, COMPRESSION_STREAM_DECODE, COMPRESSION_ZLIB) == COMPRESSION_STATUS_OK else {
            throw ZipError.corrupt
        }
        defer { compression_stream_destroy(&stream) }
        
        stream.dst_ptr = dst
        stream.dst_size = bufSize
        var remaining = entry.compressedSize
        var finished = false
        var guardCounter = 0
        
        while !finished {
            if stream.src_size == 0 && remaining > 0 {
                let want = Int(min(UInt64(bufSize), remaining))
                guard let chunk = try input.read(upToCount: want), !chunk.isEmpty else { throw ZipError.corrupt }
                chunk.copyBytes(to: src, count: chunk.count)
                stream.src_ptr = UnsafePointer(src)
                stream.src_size = chunk.count
                remaining -= UInt64(chunk.count)
            }
            
            let flags: Int32 = (remaining == 0) ? Int32(COMPRESSION_STREAM_FINALIZE.rawValue) : 0
            let status = compression_stream_process(&stream, flags)
            
            switch status {
            case COMPRESSION_STATUS_OK, COMPRESSION_STATUS_END:
                let produced = bufSize - stream.dst_size
                if produced > 0 {
                    try output.write(contentsOf: Data(bytes: dst, count: produced))
                    guardCounter = 0
                } else {
                    guardCounter += 1
                    if guardCounter > 1000 { throw ZipError.corrupt }
                }
                stream.dst_ptr = dst
                stream.dst_size = bufSize
                if status == COMPRESSION_STATUS_END { finished = true }
            default:
                throw ZipError.corrupt
            }
        }
    }
    
    /// Blocks "zip-slip" attacks (../ paths escaping the destination folder).
    private func safeURL(for path: String, in base: URL) throws -> URL {
        let parts = path.split(separator: "/").map(String.init)
        if parts.contains("..") { throw ZipError.unsafePath }
        var result = base
        for part in parts where part != "." {
            result.appendPathComponent(part)
        }
        guard result.standardizedFileURL.path.hasPrefix(base.standardizedFileURL.path) else { throw ZipError.unsafePath }
        return result
    }
}

// MARK: - Archive browser (open ZIP / IPA as an archive and extract)
struct ZipNode: Identifiable, Hashable {
    var id: String { fullPath }
    let name: String
    let fullPath: String
    let isDirectory: Bool
    let size: UInt64
    let entry: ZipEntry?
}

struct PreviewURL: Identifiable {
    let id = UUID()
    let url: URL
}

struct ArchiveBrowserView: View {
    let zipURL: URL
    let extractDirectory: URL
    let l10n: L10n
    let accentColor: Color
    var onExtracted: () -> Void = {}
    
    @Environment(\.appTheme) private var theme
    @Environment(\.dismiss) private var dismiss
    
    @State private var archive: ZipArchive?
    @State private var errorText: String?
    @State private var prefix = ""
    @State private var nodes: [ZipNode] = []
    @State private var isSelecting = false
    @State private var selected: Set<String> = []
    @State private var busy: String?
    @State private var actionNode: ZipNode?
    @State private var showActions = false
    @State private var previewURL: PreviewURL?
    @State private var message: String?
    
    private var title: String {
        prefix.isEmpty ? zipURL.lastPathComponent : String(prefix.dropLast()).components(separatedBy: "/").last ?? zipURL.lastPathComponent
    }
    
    var body: some View {
        ZStack {
            theme.background.ignoresSafeArea()
            
            if let errorText = errorText {
                VStack(spacing: 12) {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .font(.system(size: 44))
                        .foregroundColor(.orange)
                    Text(errorText)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 30)
                }
            } else if archive == nil {
                ProgressView()
            } else {
                List {
                    Section(footer: Text(summaryText)) {
                        if !prefix.isEmpty {
                            Button {
                                goUp()
                            } label: {
                                Label("..", systemImage: "arrow.up.doc.fill")
                            }
                            .listRowBackground(theme.rowBackground)
                        }
                        
                        ForEach(nodes) { node in
                            HStack(spacing: 12) {
                                if isSelecting {
                                    Image(systemName: selected.contains(node.fullPath) ? "checkmark.circle.fill" : "circle")
                                        .foregroundColor(selected.contains(node.fullPath) ? accentColor : .secondary)
                                }
                                Image(systemName: icon(for: node))
                                    .foregroundColor(node.isDirectory ? .blue : .secondary)
                                    .frame(width: 26)
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(node.name)
                                        .font(.system(.body, design: .monospaced))
                                        .lineLimit(1)
                                    if !node.isDirectory {
                                        Text(ByteCountFormatter.string(fromByteCount: Int64(node.size), countStyle: .file))
                                            .font(.caption2)
                                            .foregroundColor(.secondary)
                                    }
                                }
                                Spacer()
                                if !isSelecting {
                                    Image(systemName: node.isDirectory ? "chevron.right" : "ellipsis")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                            }
                            .contentShape(Rectangle())
                            .onTapGesture { tap(node) }
                            .listRowBackground(theme.rowBackground)
                        }
                    }
                }
                .listStyle(.insetGrouped)
                .themedScroll(theme)
            }
            
            if let busy = busy {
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
            if isSelecting {
                Button {
                    extractSelected()
                } label: {
                    Label(l10n.t("Extract selected (\(selected.count))", "Распаковать выбранное (\(selected.count))"), systemImage: "archivebox")
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(accentColor)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                        .padding(.horizontal)
                        .padding(.vertical, 8)
                }
                .disabled(selected.isEmpty)
                .background(.ultraThinMaterial)
            }
        }
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Menu {
                    Button { extractAll() } label: {
                        Label(l10n.t("Extract all", "Распаковать всё"), systemImage: "archivebox")
                    }
                    Button {
                        isSelecting.toggle()
                        selected.removeAll()
                    } label: {
                        Label(isSelecting ? l10n.done : l10n.selectFiles, systemImage: "checkmark.circle")
                    }
                } label: {
                    Image(systemName: "ellipsis.circle")
                        .foregroundColor(accentColor)
                }
                .disabled(archive == nil)
            }
        }
        .confirmationDialog(actionNode?.name ?? "", isPresented: $showActions, titleVisibility: .visible) {
            Button(l10n.t("Preview", "Просмотр")) {
                if let node = actionNode { preview(node) }
            }
            Button(l10n.t("Extract this file", "Распаковать файл")) {
                if let node = actionNode { extract(nodes: [node]) }
            }
            Button(l10n.cancel, role: .cancel) {}
        }
        .alert(l10n.infoTitle, isPresented: Binding(get: { message != nil }, set: { if !$0 { message = nil } })) {
            Button(l10n.ok, role: .cancel) {}
        } message: {
            Text(message ?? "")
        }
        .sheet(item: $previewURL) { preview in
            NavigationView {
                FileDestinationView(
                    file: OpenedFile(url: preview.url, kind: FileTypes.kind(forExtension: preview.url.pathExtension), siblings: [preview.url]),
                    extractDirectory: FileUtils.previewsDirectory(),
                    l10n: l10n,
                    accentColor: accentColor
                )
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button(l10n.done) { previewURL = nil }
                    }
                }
            }
            .navigationViewStyle(.stack)
            .accentColor(accentColor)
        }
        .task { await openArchive() }
        .onChange(of: prefix) { _ in refreshNodes() }
    }
    
    private var summaryText: String {
        guard let archive = archive else { return "" }
        let total = ByteCountFormatter.string(fromByteCount: Int64(archive.totalUncompressedSize), countStyle: .file)
        let packed = ByteCountFormatter.string(fromByteCount: Int64(archive.totalCompressedSize), countStyle: .file)
        return l10n.t("\(archive.fileCount) files • \(total) unpacked • \(packed) packed",
                      "Файлов: \(archive.fileCount) • \(total) распаковано • \(packed) в архиве")
    }
    
    private func icon(for node: ZipNode) -> String {
        if node.isDirectory { return "folder.fill" }
        switch FileTypes.kind(forExtension: (node.name as NSString).pathExtension) {
        case .image: return "photo"
        case .video: return "film"
        case .audio: return "music.note"
        case .archive: return "archivebox"
        case .pdf: return "doc.richtext"
        case .html: return "globe"
        default: return "doc.text"
        }
    }
    
    private func openArchive() async {
        let url = zipURL
        do {
            let opened = try await Task.detached(priority: .userInitiated) { try ZipArchive(url: url) }.value
            archive = opened
            refreshNodes()
        } catch {
            errorText = error.localizedDescription
        }
    }
    
    private func refreshNodes() {
        guard let archive = archive else { return }
        var folders: [String: ZipNode] = [:]
        var files: [ZipNode] = []
        for entry in archive.entries {
            let path = entry.path
            guard path.hasPrefix(prefix), path != prefix else { continue }
            let rest = String(path.dropFirst(prefix.count))
            if let slash = rest.firstIndex(of: "/") {
                let name = String(rest[..<slash])
                if !name.isEmpty, folders[name] == nil {
                    folders[name] = ZipNode(name: name, fullPath: prefix + name + "/", isDirectory: true, size: 0, entry: nil)
                }
            } else if !entry.isDirectory {
                files.append(ZipNode(name: rest, fullPath: path, isDirectory: false, size: entry.uncompressedSize, entry: entry))
            }
        }
        let sortedFolders = folders.values.sorted { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending }
        let sortedFiles = files.sorted { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending }
        nodes = sortedFolders + sortedFiles
    }
    
    private func goUp() {
        var parts = prefix.split(separator: "/").map(String.init)
        _ = parts.popLast()
        prefix = parts.isEmpty ? "" : parts.joined(separator: "/") + "/"
    }
    
    private func tap(_ node: ZipNode) {
        Haptics.tap()
        if isSelecting {
            if selected.contains(node.fullPath) { selected.remove(node.fullPath) } else { selected.insert(node.fullPath) }
            return
        }
        if node.isDirectory {
            prefix = node.fullPath
        } else {
            actionNode = node
            showActions = true
        }
    }
    
    private func extractAll() {
        guard let archive = archive else { return }
        runExtraction(entries: archive.entries)
    }
    
    private func extractSelected() {
        extract(nodes: nodes.filter { selected.contains($0.fullPath) })
    }
    
    private func extract(nodes picked: [ZipNode]) {
        guard let archive = archive else { return }
        var list: [ZipEntry] = []
        for node in picked {
            if node.isDirectory {
                list.append(contentsOf: archive.entries.filter { $0.path.hasPrefix(node.fullPath) })
            } else if let entry = node.entry {
                list.append(entry)
            }
        }
        runExtraction(entries: list)
    }
    
    private func runExtraction(entries: [ZipEntry]) {
        guard let archive = archive, !entries.isEmpty else { return }
        busy = l10n.t("Extracting…", "Распаковка…")
        let destination = FileUtils.uniqueURL(in: extractDirectory, name: zipURL.deletingPathExtension().lastPathComponent)
        Task { @MainActor in
            do {
                let count = try await Task.detached(priority: .userInitiated) { () throws -> Int in
                    try archive.extractAll(to: destination, entries: entries) { done, total in
                        DispatchQueue.main.async {
                            busy = l10n.t("Extracting… \(done)/\(total)", "Распаковка… \(done)/\(total)")
                        }
                    }
                }.value
                busy = nil
                isSelecting = false
                selected.removeAll()
                onExtracted()
                Haptics.success()
                NotificationHelper.notify(title: l10n.t("Extraction finished", "Распаковка завершена"),
                                          body: "\(zipURL.lastPathComponent) → \(destination.lastPathComponent) (\(count))")
                message = l10n.t("Extracted \(count) items to “\(destination.lastPathComponent)”",
                                 "Распаковано элементов: \(count) → «\(destination.lastPathComponent)»")
            } catch {
                busy = nil
                message = error.localizedDescription
            }
        }
    }
    
    private func preview(_ node: ZipNode) {
        guard let archive = archive, let entry = node.entry else { return }
        busy = l10n.t("Opening…", "Открытие…")
        let target = FileUtils.previewsDirectory()
            .appendingPathComponent(UUID().uuidString, isDirectory: true)
            .appendingPathComponent(node.name)
        Task { @MainActor in
            do {
                try await Task.detached(priority: .userInitiated) { () throws -> Void in
                    try archive.extract(entry, to: target)
                }.value
                busy = nil
                previewURL = PreviewURL(url: target)
            } catch {
                busy = nil
                message = error.localizedDescription
            }
        }
    }
}


// MARK: - ======================= EXTENSIONS (v3) =======================

// MARK: - Notifications
enum NotificationHelper {
    /// Local notification (only shown when the app is in the background, if the user allowed notifications).
    static func notify(title: String, body: String) {
        guard UserDefaults.standard.object(forKey: "notifyOnExtract") as? Bool ?? true else { return }
        let center = UNUserNotificationCenter.current()
        center.getNotificationSettings { settings in
            guard settings.authorizationStatus == .authorized || settings.authorizationStatus == .provisional else { return }
            let content = UNMutableNotificationContent()
            content.title = title
            content.body = body
            content.sound = .default
            let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1, repeats: false)
            center.add(UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger))
        }
    }
}

// MARK: - Save to Photos
enum PhotosSaver {
    static func save(url: URL, isVideo: Bool) async -> Bool {
        let status = await PHPhotoLibrary.requestAuthorization(for: .addOnly)
        guard status == .authorized || status == .limited else { return false }
        return await withCheckedContinuation { continuation in
            PHPhotoLibrary.shared().performChanges({
                if isVideo {
                    _ = PHAssetChangeRequest.creationRequestForAssetFromVideo(atFileURL: url)
                } else {
                    _ = PHAssetChangeRequest.creationRequestForAssetFromImage(atFileURL: url)
                }
            }) { success, _ in
                continuation.resume(returning: success)
            }
        }
    }
}

// MARK: - App lock (Face ID / Touch ID / passcode)
enum AppLock {
    static func authenticate(reason: String, allowIfUnavailable: Bool) async -> Bool {
        let context = LAContext()
        var error: NSError?
        guard context.canEvaluatePolicy(.deviceOwnerAuthentication, error: &error) else {
            return allowIfUnavailable
        }
        do {
            return try await context.evaluatePolicy(.deviceOwnerAuthentication, localizedReason: reason)
        } catch {
            return false
        }
    }
}

struct LockView: View {
    let l10n: L10n
    let accentColor: Color
    let onUnlock: () -> Void
    @State private var attempting = false
    
    var body: some View {
        ZStack {
            Color(UIColor.systemBackground).ignoresSafeArea()
            VStack(spacing: 18) {
                Image(systemName: "lock.fill")
                    .font(.system(size: 54))
                    .foregroundColor(accentColor)
                Text(l10n.t("Locked", "Приложение заблокировано"))
                    .font(.title2.bold())
                Button {
                    Task { await unlock() }
                } label: {
                    Label(l10n.t("Unlock", "Разблокировать"), systemImage: "faceid")
                        .padding(.horizontal, 22)
                        .padding(.vertical, 12)
                        .background(accentColor)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
            }
        }
        .task { await unlock() }
    }
    
    private func unlock() async {
        guard !attempting else { return }
        attempting = true
        let ok = await AppLock.authenticate(reason: l10n.t("Unlock Developer Tools", "Разблокировать приложение"), allowIfUnavailable: true)
        attempting = false
        if ok { onUnlock() }
    }
}

// MARK: - Permissions screen (shown on first launch, also available in Settings)
struct PermissionsView: View {
    let l10n: L10n
    let accentColor: Color
    var isOnboarding = false
    
    @Environment(\.dismiss) private var dismiss
    @State private var notif: UNAuthorizationStatus = .notDetermined
    @State private var photos: PHAuthorizationStatus = .notDetermined
    @State private var faceIDTested = false
    
    private enum PermState { case unknown, granted, denied }
    
    private var notifState: PermState {
        switch notif {
        case .authorized, .provisional, .ephemeral: return .granted
        case .denied: return .denied
        default: return .unknown
        }
    }
    
    private var photosState: PermState {
        switch photos {
        case .authorized, .limited: return .granted
        case .denied, .restricted: return .denied
        default: return .unknown
        }
    }
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 14) {
                    Image(systemName: "hand.raised.fill")
                        .font(.system(size: 46))
                        .foregroundColor(accentColor)
                        .padding(.top, 20)
                    Text(l10n.t("Permissions", "Разрешения"))
                        .font(.title.bold())
                    Text(l10n.t("Allow what you need. Everything is optional and can be changed later.",
                                "Разреши то, что нужно. Всё необязательно, потом можно изменить."))
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                    
                    row(icon: "bell.badge.fill", color: .red,
                        title: l10n.t("Notifications", "Уведомления"),
                        text: l10n.t("Tell you when a big archive finishes extracting.", "Сообщать, когда большой архив распакован."),
                        state: notifState) {
                        await requestNotifications()
                    }
                    
                    row(icon: "photo.fill.on.rectangle.fill", color: .teal,
                        title: l10n.t("Photos (add only)", "Фото (только добавление)"),
                        text: l10n.t("Save pictures and videos from the viewer to your library.", "Сохранять фото и видео из просмотрщика в галерею."),
                        state: photosState) {
                        await requestPhotos()
                    }
                    
                    row(icon: "faceid", color: .green,
                        title: l10n.t("Face ID / passcode", "Face ID / пароль"),
                        text: l10n.t("Needed only if you turn on the app lock.", "Нужно, только если включишь блокировку приложения."),
                        state: faceIDTested ? .granted : .unknown) {
                        faceIDTested = await AppLock.authenticate(reason: l10n.t("Test Face ID", "Проверка Face ID"), allowIfUnavailable: false)
                    }
                    
                    Button {
                        Task {
                            await requestNotifications()
                            await requestPhotos()
                        }
                    } label: {
                        Text(l10n.t("Allow all", "Разрешить всё"))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 13)
                            .background(accentColor.opacity(0.15))
                            .foregroundColor(accentColor)
                            .cornerRadius(12)
                    }
                    .padding(.top, 6)
                    
                    Button {
                        dismiss()
                    } label: {
                        Text(isOnboarding ? l10n.t("Continue", "Продолжить") : l10n.done)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 13)
                            .background(accentColor)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 24)
            }
            .navigationBarHidden(true)
            .task { await refresh() }
        }
        .navigationViewStyle(.stack)
    }
    
    private func row(icon: String, color: Color, title: String, text: String, state: PermState, action: @escaping () async -> Void) -> some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.white)
                .frame(width: 44, height: 44)
                .background(color)
                .cornerRadius(11)
            VStack(alignment: .leading, spacing: 3) {
                Text(title).font(.headline)
                Text(text).font(.caption).foregroundColor(.secondary)
            }
            Spacer(minLength: 6)
            switch state {
            case .granted:
                Image(systemName: "checkmark.circle.fill").foregroundColor(.green).font(.title3)
            case .denied:
                Button(l10n.t("Settings", "Настройки")) {
                    if let url = URL(string: UIApplication.openSettingsURLString) { UIApplication.shared.open(url) }
                }
                .font(.footnote.bold())
            case .unknown:
                Button(l10n.t("Allow", "Разрешить")) {
                    Task {
                        await action()
                        await refresh()
                    }
                }
                .font(.footnote.bold())
                .padding(.horizontal, 12)
                .padding(.vertical, 7)
                .background(accentColor.opacity(0.15))
                .cornerRadius(9)
            }
        }
        .padding(14)
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .cornerRadius(16)
    }
    
    private func requestNotifications() async {
        _ = try? await UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge])
        await refresh()
    }
    
    private func requestPhotos() async {
        _ = await PHPhotoLibrary.requestAuthorization(for: .addOnly)
        await refresh()
    }
    
    private func refresh() async {
        notif = await UNUserNotificationCenter.current().notificationSettings().authorizationStatus
        photos = PHPhotoLibrary.authorizationStatus(for: .addOnly)
    }
}

// MARK: - Trash (recycle bin)
struct TrashRecord: Codable, Identifiable, Hashable {
    let id: String
    let name: String
    let originalPath: String
    let deletedAt: Date
    let size: Int64
    let isDirectory: Bool
}

enum TrashStore {
    static var directory: URL {
        let base = FileManager.default.urls(for: .libraryDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("Trash", isDirectory: true)
        try? FileManager.default.createDirectory(at: base, withIntermediateDirectories: true)
        return base
    }
    
    private static var indexURL: URL { directory.appendingPathComponent("index.json") }
    
    static func payloadURL(_ rec: TrashRecord) -> URL {
        directory.appendingPathComponent(rec.id, isDirectory: true).appendingPathComponent(rec.name)
    }
    
    static func records() -> [TrashRecord] {
        guard let data = try? Data(contentsOf: indexURL),
              let list = try? JSONDecoder().decode([TrashRecord].self, from: data) else { return [] }
        return list
            .filter { FileManager.default.fileExists(atPath: payloadURL($0).path) }
            .sorted { $0.deletedAt > $1.deletedAt }
    }
    
    private static func save(_ list: [TrashRecord]) {
        if let data = try? JSONEncoder().encode(list) {
            try? data.write(to: indexURL, options: .atomic)
        }
    }
    
    static func moveToTrash(_ url: URL) throws {
        let fm = FileManager.default
        let id = UUID().uuidString
        let folder = directory.appendingPathComponent(id, isDirectory: true)
        try fm.createDirectory(at: folder, withIntermediateDirectories: true)
        
        let values = try? url.resourceValues(forKeys: [.isDirectoryKey, .fileSizeKey])
        let isDir = values?.isDirectory ?? false
        let size = isDir ? FileUtils.folderStats(url).bytes : Int64(values?.fileSize ?? 0)
        let root = WorkspaceView.rootDirectory().standardizedFileURL.path
        let path = url.standardizedFileURL.path
        let relative = path.hasPrefix(root) ? String(path.dropFirst(root.count)) : "/" + url.lastPathComponent
        
        try fm.moveItem(at: url, to: folder.appendingPathComponent(url.lastPathComponent))
        var list = records()
        list.append(TrashRecord(id: id, name: url.lastPathComponent, originalPath: relative, deletedAt: Date(), size: size, isDirectory: isDir))
        save(list)
    }
    
    @discardableResult
    static func restore(_ rec: TrashRecord) throws -> URL {
        let fm = FileManager.default
        let root = WorkspaceView.rootDirectory()
        let relParent = (rec.originalPath as NSString).deletingLastPathComponent
        let trimmed = String(relParent.drop(while: { $0 == "/" }))
        let parent = trimmed.isEmpty ? root : root.appendingPathComponent(trimmed, isDirectory: true)
        try fm.createDirectory(at: parent, withIntermediateDirectories: true)
        let destination = FileUtils.uniqueURL(in: parent, name: rec.name)
        try fm.moveItem(at: payloadURL(rec), to: destination)
        remove(rec)
        return destination
    }
    
    static func delete(_ rec: TrashRecord) {
        try? FileManager.default.removeItem(at: directory.appendingPathComponent(rec.id, isDirectory: true))
        remove(rec)
    }
    
    private static func remove(_ rec: TrashRecord) {
        try? FileManager.default.removeItem(at: directory.appendingPathComponent(rec.id, isDirectory: true))
        save(records().filter { $0.id != rec.id })
    }
    
    static func empty() {
        for rec in records() {
            try? FileManager.default.removeItem(at: directory.appendingPathComponent(rec.id, isDirectory: true))
        }
        save([])
    }
    
    static func purgeOld(days: Int) {
        guard days > 0 else { return }
        let limit = Date().addingTimeInterval(-Double(days) * 86_400)
        records().filter { $0.deletedAt < limit }.forEach { delete($0) }
    }
    
    static func totalSize() -> Int64 {
        records().reduce(0) { $0 + $1.size }
    }
}

struct TrashView: View {
    let l10n: L10n
    let accentColor: Color
    var showsDone = false
    
    @Environment(\.dismiss) private var dismiss
    @Environment(\.appTheme) private var theme
    @AppStorage("trashRetentionDays") private var retentionDays: Int = 30
    
    @State private var records: [TrashRecord] = []
    @State private var selected: TrashRecord?
    @State private var showActions = false
    @State private var showEmptyConfirm = false
    @State private var message: String?
    
    var body: some View {
        ZStack {
            theme.background.ignoresSafeArea()
            
            if records.isEmpty {
                VStack(spacing: 12) {
                    Image(systemName: "trash.slash")
                        .font(.system(size: 50))
                        .foregroundColor(.secondary)
                    Text(l10n.t("Trash is empty", "Корзина пуста"))
                        .font(.headline)
                    Text(l10n.t("Deleted files wait here until you restore or remove them.", "Удалённые файлы лежат здесь, пока ты их не восстановишь или не удалишь."))
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 32)
                }
            } else {
                List {
                    Section(footer: Text(footerText)) {
                        ForEach(records) { rec in
                            HStack(spacing: 12) {
                                Image(systemName: rec.isDirectory ? "folder.fill" : "doc.fill")
                                    .foregroundColor(rec.isDirectory ? .blue : .secondary)
                                    .frame(width: 26)
                                VStack(alignment: .leading, spacing: 3) {
                                    Text(rec.name)
                                        .font(.system(.body, design: .monospaced))
                                        .lineLimit(1)
                                    Text(rec.originalPath)
                                        .font(.caption2)
                                        .foregroundColor(.secondary)
                                        .lineLimit(1)
                                    HStack(spacing: 8) {
                                        Text(ByteCountFormatter.string(fromByteCount: rec.size, countStyle: .file))
                                        Text(rec.deletedAt, style: .relative)
                                    }
                                    .font(.caption2)
                                    .foregroundColor(.secondary)
                                }
                                Spacer()
                                Image(systemName: "ellipsis").font(.caption).foregroundColor(.secondary)
                            }
                            .contentShape(Rectangle())
                            .onTapGesture {
                                selected = rec
                                showActions = true
                            }
                            .listRowBackground(theme.rowBackground)
                        }
                    }
                }
                .listStyle(.insetGrouped)
                .themedScroll(theme)
            }
        }
        .navigationTitle(l10n.t("Trash", "Корзина"))
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            if showsDone {
                ToolbarItem(placement: .cancellationAction) {
                    Button(l10n.done) { dismiss() }
                }
            }
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(l10n.t("Empty", "Очистить"), role: .destructive) {
                    showEmptyConfirm = true
                }
                .disabled(records.isEmpty)
            }
        }
        .confirmationDialog(selected?.name ?? "", isPresented: $showActions, titleVisibility: .visible) {
            Button(l10n.t("Restore", "Восстановить")) {
                if let rec = selected {
                    do {
                        let url = try TrashStore.restore(rec)
                        message = l10n.t("Restored to “\(url.lastPathComponent)”", "Восстановлено: «\(url.lastPathComponent)»")
                        Haptics.success()
                    } catch {
                        message = error.localizedDescription
                    }
                    reload()
                }
            }
            Button(l10n.t("Delete forever", "Удалить навсегда"), role: .destructive) {
                if let rec = selected {
                    TrashStore.delete(rec)
                    reload()
                }
            }
            Button(l10n.cancel, role: .cancel) {}
        }
        .alert(l10n.t("Empty Trash?", "Очистить корзину?"), isPresented: $showEmptyConfirm) {
            Button(l10n.t("Empty", "Очистить"), role: .destructive) {
                TrashStore.empty()
                Haptics.success()
                reload()
            }
            Button(l10n.cancel, role: .cancel) {}
        } message: {
            Text(l10n.t("This can't be undone.", "Это действие нельзя отменить."))
        }
        .alert(l10n.infoTitle, isPresented: Binding(get: { message != nil }, set: { if !$0 { message = nil } })) {
            Button(l10n.ok, role: .cancel) {}
        } message: {
            Text(message ?? "")
        }
        .onAppear(perform: reload)
    }
    
    private var footerText: String {
        let total = ByteCountFormatter.string(fromByteCount: records.reduce(0) { $0 + $1.size }, countStyle: .file)
        let auto = retentionDays > 0
            ? l10n.t("Auto-empty after \(retentionDays) days.", "Автоочистка через \(retentionDays) дн.")
            : l10n.t("Auto-empty is off.", "Автоочистка выключена.")
        return "\(records.count) • \(total). \(auto)"
    }
    
    private func reload() {
        records = TrashStore.records()
    }
}

// MARK: - Storage analytics
struct StorageRow: Identifiable {
    let id: String
    let title: String
    let icon: String
    let color: Color
    let count: Int
    let bytes: Int64
}

struct StorageStats {
    var rows: [StorageRow]
    var total: Int64
    var largest: [(url: URL, size: Int64)]
}

struct StorageAnalyticsView: View {
    let l10n: L10n
    let accentColor: Color
    @Environment(\.appTheme) private var theme
    @State private var stats: StorageStats?
    
    var body: some View {
        List {
            if let stats = stats {
                Section(header: Text(l10n.t("By type", "По типам"))) {
                    ForEach(stats.rows) { row in
                        VStack(alignment: .leading, spacing: 6) {
                            HStack {
                                Image(systemName: row.icon).foregroundColor(row.color).frame(width: 24)
                                Text(row.title)
                                Spacer()
                                Text("\(row.count) • " + ByteCountFormatter.string(fromByteCount: row.bytes, countStyle: .file))
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            ProgressView(value: stats.total > 0 ? Double(row.bytes) / Double(stats.total) : 0)
                                .tint(row.color)
                        }
                        .padding(.vertical, 2)
                    }
                    HStack {
                        Text(l10n.t("Total", "Всего")).bold()
                        Spacer()
                        Text(ByteCountFormatter.string(fromByteCount: stats.total, countStyle: .file)).bold()
                    }
                }
                .listRowBackground(theme.rowBackground)
                
                if !stats.largest.isEmpty {
                    Section(header: Text(l10n.t("Largest files", "Самые большие файлы"))) {
                        ForEach(stats.largest, id: \.url) { entry in
                            HStack {
                                Text(entry.url.lastPathComponent)
                                    .font(.system(.footnote, design: .monospaced))
                                    .lineLimit(1)
                                Spacer()
                                Text(ByteCountFormatter.string(fromByteCount: entry.size, countStyle: .file))
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                    .listRowBackground(theme.rowBackground)
                }
                
                Section {
                    HStack {
                        Label(l10n.t("Trash", "Корзина"), systemImage: "trash")
                        Spacer()
                        Text(ByteCountFormatter.string(fromByteCount: TrashStore.totalSize(), countStyle: .file))
                            .foregroundColor(.secondary)
                    }
                    HStack {
                        Label(l10n.t("Free on device", "Свободно на устройстве"), systemImage: "internaldrive")
                        Spacer()
                        Text(FileUtils.freeDiskSpace()).foregroundColor(.secondary)
                    }
                }
                .listRowBackground(theme.rowBackground)
            } else {
                HStack {
                    Spacer()
                    ProgressView()
                    Spacer()
                }
                .listRowBackground(Color.clear)
            }
        }
        .themedScroll(theme)
        .navigationTitle(l10n.t("Storage analytics", "Анализ хранилища"))
        .navigationBarTitleDisplayMode(.inline)
        .task { await compute() }
    }
    
    private func compute() async {
        let result = await Task.detached(priority: .userInitiated) { () -> StorageStats in
            let root = WorkspaceView.rootDirectory()
            var counts: [FileKind: Int] = [:]
            var bytes: [FileKind: Int64] = [:]
            var files: [(url: URL, size: Int64)] = []
            var total: Int64 = 0
            if let en = FileManager.default.enumerator(at: root, includingPropertiesForKeys: [.isDirectoryKey, .fileSizeKey]) {
                for case let url as URL in en {
                    let v = try? url.resourceValues(forKeys: [.isDirectoryKey, .fileSizeKey])
                    if v?.isDirectory == true { continue }
                    let size = Int64(v?.fileSize ?? 0)
                    let kind = FileTypes.kind(forExtension: url.pathExtension)
                    counts[kind, default: 0] += 1
                    bytes[kind, default: 0] += size
                    total += size
                    files.append((url, size))
                }
            }
            let meta: [(FileKind, String, String, Color)] = [
                (.image, "Photos|Фото", "photo.fill", .teal),
                (.video, "Videos|Видео", "film.fill", .orange),
                (.audio, "Audio|Аудио", "music.note", .pink),
                (.archive, "Archives|Архивы", "archivebox.fill", .yellow),
                (.pdf, "PDF|PDF", "doc.richtext.fill", .red),
                (.html, "Web|Веб", "globe", .purple),
                (.text, "Text & code|Текст и код", "doc.text.fill", .blue)
            ]
            let rows = meta.compactMap { entry -> StorageRow? in
                let c = counts[entry.0] ?? 0
                guard c > 0 else { return nil }
                return StorageRow(id: "\(entry.0)", title: entry.1, icon: entry.2, color: entry.3, count: c, bytes: bytes[entry.0] ?? 0)
            }
            let top = files.sorted { $0.size > $1.size }.prefix(10).map { $0 }
            return StorageStats(rows: rows, total: total, largest: top)
        }.value
        
        // Pick the right language for the row titles
        let localized = result.rows.map { row -> StorageRow in
            let parts = row.title.components(separatedBy: "|")
            let title = parts.count == 2 ? (l10n.isRu ? parts[1] : parts[0]) : row.title
            return StorageRow(id: row.id, title: title, icon: row.icon, color: row.color, count: row.count, bytes: row.bytes)
        }
        stats = StorageStats(rows: localized, total: result.total, largest: result.largest)
    }
}

// MARK: - Duplicate finder
struct DuplicateFinderView: View {
    let l10n: L10n
    let accentColor: Color
    @Environment(\.appTheme) private var theme
    
    @State private var groups: [[URL]] = []
    @State private var selected: Set<URL> = []
    @State private var scanning = false
    @State private var scanned = false
    @State private var message: String?
    
    var body: some View {
        List {
            if scanning {
                HStack {
                    Spacer()
                    ProgressView()
                    Text(l10n.t("Scanning…", "Сканирование…")).foregroundColor(.secondary)
                    Spacer()
                }
                .listRowBackground(Color.clear)
            } else if scanned && groups.isEmpty {
                Text(l10n.t("No duplicate files found 🎉", "Дубликатов не найдено 🎉"))
                    .foregroundColor(.secondary)
                    .listRowBackground(theme.rowBackground)
            } else if !scanned {
                Text(l10n.t("Finds identical files (same content) in your Workspace. Selected copies are moved to the Trash.",
                            "Ищет одинаковые файлы (по содержимому) в Workspace. Выбранные копии уходят в корзину."))
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .listRowBackground(theme.rowBackground)
            }
            
            ForEach(groups.indices, id: \.self) { index in
                Section(header: Text(header(for: groups[index]))) {
                    ForEach(groups[index], id: \.self) { url in
                        Button {
                            if selected.contains(url) { selected.remove(url) } else { selected.insert(url) }
                            Haptics.select()
                        } label: {
                            HStack {
                                Image(systemName: selected.contains(url) ? "checkmark.circle.fill" : "circle")
                                    .foregroundColor(selected.contains(url) ? .red : .secondary)
                                Text(relative(url))
                                    .font(.system(.footnote, design: .monospaced))
                                    .foregroundColor(.primary)
                                    .lineLimit(2)
                            }
                        }
                    }
                }
                .listRowBackground(theme.rowBackground)
            }
        }
        .themedScroll(theme)
        .navigationTitle(l10n.t("Duplicates", "Дубликаты"))
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(scanned ? l10n.t("Rescan", "Заново") : l10n.t("Scan", "Сканировать")) {
                    Task { await scan() }
                }
                .disabled(scanning)
            }
        }
        .safeAreaInset(edge: .bottom) {
            if !selected.isEmpty {
                Button {
                    trashSelected()
                } label: {
                    Label(l10n.t("Move \(selected.count) to Trash", "В корзину: \(selected.count)"), systemImage: "trash")
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(Color.red)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                        .padding(.horizontal)
                        .padding(.vertical, 8)
                }
                .background(.ultraThinMaterial)
            }
        }
        .alert(l10n.infoTitle, isPresented: Binding(get: { message != nil }, set: { if !$0 { message = nil } })) {
            Button(l10n.ok, role: .cancel) {}
        } message: {
            Text(message ?? "")
        }
    }
    
    private func header(for group: [URL]) -> String {
        let size = (try? group[0].resourceValues(forKeys: [.fileSizeKey]).fileSize) ?? 0
        return "\(group.count) × " + ByteCountFormatter.string(fromByteCount: Int64(size), countStyle: .file)
    }
    
    private func relative(_ url: URL) -> String {
        let root = WorkspaceView.rootDirectory().standardizedFileURL.path
        let path = url.standardizedFileURL.path
        return path.hasPrefix(root) ? String(path.dropFirst(root.count + 1)) : path
    }
    
    private func scan() async {
        scanning = true
        selected.removeAll()
        let found = await Task.detached(priority: .userInitiated) { () -> [[URL]] in
            let root = WorkspaceView.rootDirectory()
            var bySize: [Int: [URL]] = [:]
            if let en = FileManager.default.enumerator(at: root, includingPropertiesForKeys: [.isDirectoryKey, .fileSizeKey]) {
                for case let url as URL in en {
                    let v = try? url.resourceValues(forKeys: [.isDirectoryKey, .fileSizeKey])
                    if v?.isDirectory == true { continue }
                    let size = v?.fileSize ?? 0
                    if size > 0 { bySize[size, default: []].append(url) }
                }
            }
            var result: [[URL]] = []
            for (_, urls) in bySize where urls.count > 1 {
                var byHash: [String: [URL]] = [:]
                for url in urls {
                    if let hash = FileUtils.sha256(of: url) { byHash[hash, default: []].append(url) }
                }
                for (_, same) in byHash where same.count > 1 {
                    result.append(same.sorted { $0.path < $1.path })
                }
            }
            let sizeOf: ([URL]) -> Int = { (try? $0[0].resourceValues(forKeys: [.fileSizeKey]).fileSize) ?? 0 }
            return result.sorted { sizeOf($0) > sizeOf($1) }
        }.value
        groups = found
        // Keep the first copy of every group, pre-select the rest
        for group in found { group.dropFirst().forEach { selected.insert($0) } }
        scanning = false
        scanned = true
    }
    
    private func trashSelected() {
        var failed = 0
        for url in selected {
            do { try TrashStore.moveToTrash(url) } catch { failed += 1 }
        }
        let moved = selected.count - failed
        groups = groups
            .map { $0.filter { FileManager.default.fileExists(atPath: $0.path) } }
            .filter { $0.count > 1 }
        selected.removeAll()
        Haptics.success()
        message = l10n.t("Moved \(moved) files to the Trash", "Перенесено в корзину файлов: \(moved)")
    }
}

extension FileUtils {
    static func sha256(of url: URL) -> String? {
        guard let fh = try? FileHandle(forReadingFrom: url) else { return nil }
        defer { try? fh.close() }
        var hasher = SHA256()
        while let chunk = try? fh.read(upToCount: 1 << 20), !chunk.isEmpty {
            hasher.update(data: chunk)
        }
        return hasher.finalize().map { String(format: "%02x", $0) }.joined()
    }
}
