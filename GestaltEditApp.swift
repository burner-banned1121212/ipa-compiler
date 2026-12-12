import SwiftUI
import UniformTypeIdentifiers

@main
struct GestaltPalApp: App {
    @StateObject private var themeManager = AppThemeManager()
    
    var body: some Scene {
        WindowGroup {
            MainDashboardView()
                .environmentObject(themeManager)
                .preferredColorScheme(themeManager.selectedTheme.colorScheme)
        }
    }
}

struct CoolTheme {
    let id: String
    let name: String
    let icon: String
    let colorScheme: ColorScheme
    let backgroundTop: Color
    let backgroundBottom: Color
    let cardBackground: Color
    let cardBorder: Color
    let accent: Color
    let secondaryAccent: Color
    let textPrimary: Color
    let textSecondary: Color
}

final class AppThemeManager: ObservableObject {
    @AppStorage("gestaltpal.theme.id") var selectedThemeID: String = "obsidian"
    
    let themes: [CoolTheme] = [
        CoolTheme(
            id: "obsidian",
            name: "Cyber Obsidian",
            icon: "sparkles",
            colorScheme: .dark,
            backgroundTop: Color(hex: "090B10"),
            backgroundBottom: Color(hex: "121726"),
            cardBackground: Color(hex: "161C2E").opacity(0.85),
            cardBorder: Color(hex: "38BDF8").opacity(0.28),
            accent: Color(hex: "38BDF8"),
            secondaryAccent: Color(hex: "818CF8"),
            textPrimary: .white,
            textSecondary: Color(hex: "94A3B8")
        ),
        CoolTheme(
            id: "titanium",
            name: "Midnight Titanium",
            icon: "iphone.gen3",
            colorScheme: .dark,
            backgroundTop: Color(hex: "0C0C0E"),
            backgroundBottom: Color(hex: "1C1C21"),
            cardBackground: Color(hex: "1F1F24").opacity(0.9),
            cardBorder: Color.white.opacity(0.14),
            accent: Color(hex: "F59E0B"),
            secondaryAccent: Color(hex: "FB7185"),
            textPrimary: Color(hex: "F8FAFC"),
            textSecondary: Color(hex: "A1A1AA")
        ),
        CoolTheme(
            id: "crimson",
            name: "Phantom Crimson",
            icon: "flame.fill",
            colorScheme: .dark,
            backgroundTop: Color(hex: "0E070A"),
            backgroundBottom: Color(hex: "1F0D14"),
            cardBackground: Color(hex: "241018").opacity(0.88),
            cardBorder: Color(hex: "F43F5E").opacity(0.3),
            accent: Color(hex: "F43F5E"),
            secondaryAccent: Color(hex: "FB923C"),
            textPrimary: .white,
            textSecondary: Color(hex: "FDA4AF").opacity(0.75)
        ),
        CoolTheme(
            id: "frost",
            name: "Arctic Frost",
            icon: "snowflake",
            colorScheme: .light,
            backgroundTop: Color(hex: "F0F4F8"),
            backgroundBottom: Color(hex: "E2E8F0"),
            cardBackground: Color.white.opacity(0.85),
            cardBorder: Color(hex: "0284C7").opacity(0.2),
            accent: Color(hex: "0284C7"),
            secondaryAccent: Color(hex: "6366F1"),
            textPrimary: Color(hex: "0F172A"),
            textSecondary: Color(hex: "475569")
        )
    ]
    
    var selectedTheme: CoolTheme {
        themes.first { $0.id == selectedThemeID } ?? themes.first!
    }
}

enum TweakCategory: String, CaseIterable, Identifiable {
    case hardware = "Hardware Spoof"
    case features = "System Features"
    case regional = "Region & Audio"
    var id: String { rawValue }
}

enum GestaltValueType {
    case bool(Bool)
    case int(Int)
    case string(String)
}

struct GestaltPatchItem: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let key: String
    let category: TweakCategory
    let icon: String
    var value: GestaltValueType
    var isEnabled: Bool = false
    var editableText: String = ""
    
    init(title: String, subtitle: String, key: String, category: TweakCategory, icon: String, value: GestaltValueType) {
        self.title = title
        self.subtitle = subtitle
        self.key = key
        self.category = category
        self.icon = icon
        self.value = value
        switch value {
        case .bool(let b): self.editableText = b ? "true" : "false"
        case .int(let i): self.editableText = String(i)
        case .string(let s): self.editableText = s
        }
    }
}

struct PlistBackupSnapshot: Identifiable, Codable {
    var id = UUID()
    let date: Date
    let label: String
    let fileName: String
}

struct MainDashboardView: View {
    @EnvironmentObject var themeManager: AppThemeManager
    
    private let gestaltPaths: [String] = [
        "/var/containers/Shared/SystemGroup/systemgroup.com.apple.mobilegestaltcache/Library/Caches/com.apple.MobileGestalt.plist",
        "/var/MobileSoftwareUpdate/MobileGestalt.plist"
    ]
    
    @State private var selectedTab: Int = 0
    @State private var rootPlist: [String: Any] = [:]
    @State private var cacheExtra: [String: Any] = [:]
    @State private var activeSourceLabel: String = "No Plist Loaded"
    @State private var statusBanner: (text: String, isError: Bool)? = nil
    
    @State private var showImporter = false
    @State private var showExporter = false
    @State private var exportDoc: PlistBinaryDocument?
    @State private var showRebootPrompt = false
    
    @State private var customKey: String = ""
    @State private var customValue: String = ""
    @State private var customType: Int = 0
    
    @State private var snapshots: [PlistBackupSnapshot] = []
    
    @State private var patches: [GestaltPatchItem] = [
        GestaltPatchItem(
            title: "Dynamic Island",
            subtitle: "ArtworkDeviceSubType • 2556",
            key: "ArtworkDeviceSubType",
            category: .hardware,
            icon: "capsule.fill",
            value: .int(2556)
        ),
        GestaltPatchItem(
            title: "Device Model Identifier",
            subtitle: "ProductType spoof (e.g. iPhone17,2)",
            key: "ProductType",
            category: .hardware,
            icon: "cpu",
            value: .string("iPhone17,2")
        ),
        GestaltPatchItem(
            title: "Always-On Display",
            subtitle: "Enable native AoD pipeline",
            key: "j8/O6Tl65X1ol04ei+YxG+",
            category: .features,
            icon: "sun.min.fill",
            value: .bool(true)
        ),
        GestaltPatchItem(
            title: "Apple Intelligence",
            subtitle: "Force device eligibility flag",
            key: "A62OafQ85EJAiiqKn4agtg",
            category: .features,
            icon: "brain.head.profile",
            value: .bool(true)
        ),
        GestaltPatchItem(
            title: "Stage Manager",
            subtitle: "Enable multi-window multitasking",
            key: "qeaj75wk3HF4DwQ8qbIi7g",
            category: .features,
            icon: "squares.leading.rectangle",
            value: .bool(true)
        ),
        GestaltPatchItem(
            title: "Action Button",
            subtitle: "Hardware ring/silent switch override",
            key: "cT44WE1EohiwRzhsZ8xEsw",
            category: .hardware,
            icon: "button.vertical.left.press.fill",
            value: .bool(true)
        ),
        GestaltPatchItem(
            title: "Disable Shutter Sound",
            subtitle: "Region code override (US)",
            key: "h63QSdBCiT/z0WU6rdQv6Q",
            category: .regional,
            icon: "camera.shutter.button.fill",
            value: .string("US")
        ),
        GestaltPatchItem(
            title: "Startup Boot Chime",
            subtitle: "Enable Mac-style power chime",
            key: "7NoMrTiGz1U1DR29+G+l1w",
            category: .regional,
            icon: "speaker.wave.3.fill",
            value: .bool(true)
        )
    ]
var theme: CoolTheme { themeManager.selectedTheme }
    
    var activePatchCount: Int {
        patches.filter(\.isEnabled).count + (customKey.trimmingCharacters(in: .whitespaces).isEmpty ? 0 : 1)
    }
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [theme.backgroundTop, theme.backgroundBottom],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                headerBar
                
                if let banner = statusBanner {
                    statusToast(text: banner.text, isError: banner.isError)
                        .padding(.horizontal)
                        .padding(.top, 8)
                }
                
                customTabSwitcher
                    .padding(.horizontal)
                    .padding(.top, 12)
                
                TabView(selection: $selectedTab) {
                    spoofTabView.tag(0)
                    customKeyTabView.tag(1)
                    backupsAndThemesTabView.tag(2)
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                
                bottomActionDock
            }
        }
        .onAppear {
            loadSavedSnapshots()
            autoDetectSystemPlist()
        }
        .fileImporter(
            isPresented: $showImporter,
            allowedContentTypes: [.propertyList, .xml, .data],
            allowsMultipleSelection: false
        ) { handleImport($0) }
        .fileExporter(
            isPresented: $showExporter,
            document: exportDoc,
            contentType: .propertyList,
            defaultFilename: "com.apple.MobileGestalt.plist"
        ) { result in
            switch result {
            case .success(let url):
                showStatus("Exported binary plist to \(url.lastPathComponent)", error: false)
            case .failure(let err):
                showStatus("Export failed: \(err.localizedDescription)", error: true)
            }
        }
        .alert("Apply Complete — Reboot Device", isPresented: $showRebootPrompt) {
            Button("Got It", role: .cancel) {}
        } message: {
            Text("Patched MobileGestalt cache written. Restart your device manually (Volume Up, Volume Down, then hold Side Button) for changes to take effect.")
        }
    }
    
    private var headerBar: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [theme.accent, theme.secondaryAccent],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 44, height: 44)
                
                Image(systemName: "cpu.fill")
                    .font(.title3.bold())
                    .foregroundStyle(.white)
            }
            
            VStack(alignment: .leading, spacing: 2) {
                HStack(spacing: 6) {
                    Text("GestaltPal")
                        .font(.title2.bold())
                        .foregroundStyle(theme.textPrimary)
                    
                    Text("iOS 27")
                        .font(.caption2.bold())
                        .padding(.horizontal, 7)
                        .padding(.vertical, 2)
                        .background(theme.accent.opacity(0.2))
                        .foregroundStyle(theme.accent)
                        .clipShape(Capsule())
                }
                
                Text("\(activeSourceLabel) • \(cacheExtra.count) keys")
                    .font(.caption)
                    .foregroundStyle(theme.textSecondary)
            }
            
            Spacer()
            
            Menu {
                Button {
                    autoDetectSystemPlist()
                } label: {
                    Label("Auto-Load System Cache", systemImage: "internaldrive")
                }
                
                Button {
                    showImporter = true
                } label: {
                    Label("Import Plist File...", systemImage: "folder.badge.plus")
                }
            } label: {
                Image(systemName: "doc.badge.gearshape.fill")
                    .font(.title3)
                    .foregroundStyle(theme.accent)
                    .padding(10)
                    .background(theme.cardBackground)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(theme.cardBorder, lineWidth: 1))
            }
        }
        .padding(.horizontal)
        .padding(.top, 8)
    }
    
    private var customTabSwitcher: some View {
        HStack(spacing: 8) {
            tabPill(title: "Tweaks (\(activePatchCount))", icon: "slider.horizontal.3", index: 0)
            tabPill(title: "Raw Key", icon: "terminal.fill", index: 1)
            tabPill(title: "Backups & UI", icon: "paintbrush.fill", index: 2)
        }
        .padding(5)
        .background(theme.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(theme.cardBorder, lineWidth: 1)
        )
    }
    
    private func tabPill(title: String, icon: String, index: Int) -> some View {
        let isSelected = selectedTab == index
        return Button {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                selectedTab = index
            }
        } label: {
            HStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.caption.bold())
                Text(title)
                    .font(.caption.bold())
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 9)
            .background(isSelected ? theme.accent : Color.clear)
            .foregroundStyle(isSelected ? .white : theme.textSecondary)
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        }
    }
    
    private var spoofTabView: some View {
        ScrollView {
            VStack(spacing: 16) {
                ForEach(TweakCategory.allCases) { category in
                    VStack(alignment: .leading, spacing: 10) {
                        Text(category.rawValue.uppercased())
                            .font(.caption.bold())
                            .tracking(1.1)
                            .foregroundStyle(theme.accent)
                            .padding(.horizontal, 4)
                        
                        ForEach($patches) { $item in
                            if item.category == category {
                                tweakCard(item: $item)
                            }
                        }
                    }
                }
            }
            .padding()
        }
    }
    
    private func tweakCard(item: Binding<GestaltPatchItem>) -> some View {
        let enabled = item.wrappedValue.isEnabled
        return VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 12) {
                ZStack {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(enabled ? theme.accent.opacity(0.22) : theme.backgroundBottom.opacity(0.6))
                        .frame(width: 40, height: 40)
                    
                    Image(systemName: item.wrappedValue.icon)
                        .foregroundStyle(enabled ? theme.accent : theme.textSecondary)
                        .font(.body.bold())
                }
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(item.wrappedValue.title)
                        .font(.subheadline.bold())
                        .foregroundStyle(theme.textPrimary)
                    
                    Text(item.wrappedValue.subtitle)
                        .font(.caption2)
                        .foregroundStyle(theme.textSecondary)
                }
                
                Spacer()
                
                Toggle("", isOn: item.isEnabled)
                    .labelsHidden()
                    .tint(theme.accent)
            }
            
            if enabled {
                switch item.wrappedValue.value {
                case .int, .string:
                    HStack {
                        Text("Value:")
                            .font(.caption.bold())
                            .foregroundStyle(theme.textSecondary)
                        
                        TextField("Override value", text: item.editableText)
                            .font(.caption.monospaced())
                            .foregroundStyle(theme.textPrimary)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 6)
                            .background(theme.backgroundTop.opacity(0.7))
                            .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                    }
                case .bool:
                    EmptyView()
                }
            }
        }
        .padding(14)
        .background(theme.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(enabled ? theme.accent : theme.cardBorder, lineWidth: enabled ? 1.5 : 1)
        )
    }
        private var customKeyTabView: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("CUSTOM CACHEEXTRA INJECTION")
                    .font(.caption.bold())
                    .tracking(1.1)
                    .foregroundStyle(theme.accent)
                
                VStack(alignment: .leading, spacing: 12) {
                    Text("Obfuscated MobileGestalt Key")
                        .font(.caption.bold())
                        .foregroundStyle(theme.textSecondary)
                    
                    TextField("e.g. +3Uf0Pm5F8Xy7Onyvko0vA", text: $customKey)
                        .font(.subheadline.monospaced())
                        .foregroundStyle(theme.textPrimary)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)
                        .padding(12)
                        .background(theme.backgroundTop.opacity(0.75))
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    
                    Picker("Data Type", selection: $customType) {
                        Text("Boolean").tag(0)
                        Text("Integer").tag(1)
                        Text("String").tag(2)
                    }
                    .pickerStyle(.segmented)
                    
                    Text("Value")
                        .font(.caption.bold())
                        .foregroundStyle(theme.textSecondary)
                    
                    TextField(customType == 0 ? "true / false" : (customType == 1 ? "2556" : "US"), text: $customValue)
                        .font(.subheadline.monospaced())
                        .foregroundStyle(theme.textPrimary)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)
                        .padding(12)
                        .background(theme.backgroundTop.opacity(0.75))
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                }
                .padding(16)
                .background(theme.cardBackground)
                .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: 18, style: .continuous).stroke(theme.cardBorder, lineWidth: 1))
                
                if !cacheExtra.isEmpty {
                    Text("LOADED KEYS PREVIEW (\(cacheExtra.count))")
                        .font(.caption.bold())
                        .tracking(1.1)
                        .foregroundStyle(theme.accent)
                        .padding(.top, 6)
                    
                    VStack(spacing: 8) {
                        ForEach(Array(cacheExtra.keys.sorted().prefix(15)), id: \.self) { k in
                            HStack {
                                Text(k)
                                    .font(.caption2.monospaced())
                                    .foregroundStyle(theme.textPrimary)
                                    .lineLimit(1)
                                Spacer()
                                Text("\(String(describing: cacheExtra[k] ?? ""))")
                                    .font(.caption2.monospaced())
                                    .foregroundStyle(theme.accent)
                                    .lineLimit(1)
                            }
                            .padding(.vertical, 4)
                            Divider().opacity(0.2)
                        }
                    }
                    .padding(14)
                    .background(theme.cardBackground)
                    .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                }
            }
            .padding()
        }
    }
    
    private var backupsAndThemesTabView: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                VStack(alignment: .leading, spacing: 10) {
                    Text("APP THEME")
                        .font(.caption.bold())
                        .tracking(1.1)
                        .foregroundStyle(theme.accent)
                    
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                        ForEach(themeManager.themes, id: \.id) { item in
                            let selected = item.id == theme.id
                            Button {
                                withAnimation {
                                    themeManager.selectedThemeID = item.id
                                }
                            } label: {
                                HStack(spacing: 10) {
                                    Circle()
                                        .fill(item.accent)
                                        .frame(width: 18, height: 18)
                                    Text(item.name)
                                        .font(.caption.bold())
                                        .foregroundStyle(theme.textPrimary)
                                    Spacer()
                                    if selected {
                                        Image(systemName: "checkmark.circle.fill")
                                            .foregroundStyle(theme.accent)
                                    }
                                }
                                .padding(12)
                                .background(theme.cardBackground)
                                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                                        .stroke(selected ? theme.accent : theme.cardBorder, lineWidth: selected ? 1.5 : 1)
                                )
                            }
                        }
                    }
                }
                
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Text("LOCAL PLIST SNAPSHOTS")
                            .font(.caption.bold())
                            .tracking(1.1)
                            .foregroundStyle(theme.accent)
                        Spacer()
                        Button("Create Backup") {
                            createBackupSnapshot(label: "Manual Snapshot")
                        }
                        .font(.caption.bold())
                        .foregroundStyle(theme.accent)
                    }
                    
                    if snapshots.isEmpty {
                        Text("No backups yet. A snapshot is automatically saved before writing to disk.")
                            .font(.caption)
                            .foregroundStyle(theme.textSecondary)
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(theme.cardBackground)
                            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                    } else {
                        ForEach(snapshots) { snap in
                            HStack {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(snap.label)
                                        .font(.subheadline.bold())
                                        .foregroundStyle(theme.textPrimary)
                                    Text(snap.date.formatted(date: .abbreviated, time: .shortened))
                                        .font(.caption2)
                                        .foregroundStyle(theme.textSecondary)
                                }
                                Spacer()
                                Button("Restore") {
                                    restoreSnapshot(snap)
                                }
                                .font(.caption.bold())
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(theme.accent.opacity(0.2))
                                .foregroundStyle(theme.accent)
                                .clipShape(Capsule())
                            }
                            .padding(12)
                            .background(theme.cardBackground)
                            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                        }
                    }
                }
            }
            .padding()
        }
    }
    
    private var bottomActionDock: some View {
        HStack(spacing: 12) {
            Button {
                exportPatchedPlist()
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: "square.and.arrow.up")
                    Text("Export")
                }
                .font(.subheadline.bold())
                .foregroundStyle(theme.textPrimary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(theme.cardBackground)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous).stroke(theme.cardBorder, lineWidth: 1))
            }
            
            Button {
                applyDirectToCache()
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: "bolt.fill")
                    Text("Apply Spoof")
                }
                .font(.subheadline.bold())
                .foregroundStyle(.white)
                private func statusToast(text: String, isError: Bool) -> some View {
        HStack(spacing: 8) {
            Image(systemName: isError ? "exclamationmark.triangle.fill" : "checkmark.circle.fill")
                .foregroundStyle(isError ? .red : .green)
            Text(text)
                .font(.caption.weight(.medium))
                .foregroundStyle(theme.textPrimary)
            Spacer()
        }
        .padding(10)
        .background(theme.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .stroke(isError ? Color.red.opacity(0.4) : Color.green.opacity(0.4), lineWidth: 1)
        )
    }
    
    private func autoDetectSystemPlist() {
        for path in gestaltPaths {
            if FileManager.default.fileExists(atPath: path) {
                do {
                    let data = try Data(contentsOf: URL(fileURLWithPath: path))
                    try loadPlistData(data, label: "System Cache")
                    showStatus("Loaded live system MobileGestalt cache", error: false)
                    return
                } catch {
                    showStatus("Found cache but read failed: \(error.localizedDescription)", error: true)
                    return
                }
            }
        }
        if rootPlist.isEmpty {
            rootPlist = ["CacheExtra": [:]]
            cacheExtra = [:]
            activeSourceLabel = "Blank Patch Template"
        }
    }
    
    private func handleImport(_ result: Result<[URL], Error>) {
        switch result {
        case .success(let urls):
            guard let url = urls.first else { return }
            let access = url.startAccessingSecurityScopedResource()
            defer { if access { url.stopAccessingSecurityScopedResource() } }
            do {
                let data = try Data(contentsOf: url)
                try loadPlistData(data, label: url.lastPathComponent)
                showStatus("Imported \(url.lastPathComponent)", error: false)
            } catch {
                showStatus("Invalid plist: \(error.localizedDescription)", error: true)
            }
        case .failure(let err):
            showStatus("Import failed: \(err.localizedDescription)", error: true)
        }
    }
    
    private func loadPlistData(_ data: Data, label: String) throws {
        guard let dict = try PropertyListSerialization.propertyList(from: data, options: .mutableContainersAndLeaves, format: nil) as? [String: Any] else {
            throw NSError(domain: "GestaltPal", code: 10, userInfo: [NSLocalizedDescriptionKey: "Root object is not a dictionary"])
        }
        self.rootPlist = dict
        self.cacheExtra = (dict["CacheExtra"] as? [String: Any]) ?? [:]
        self.activeSourceLabel = label
    }
    
    private func generatePatchedBinaryData() throws -> Data {
        var updatedRoot: [String: Any] = rootPlist.isEmpty ? [:] : rootPlist
        var updatedExtra = cacheExtra
        
        for item in patches where item.isEnabled {
            switch item.value {
            case .bool(let b):
                updatedExtra[item.key] = b
            case .int:
                if let parsed = Int(item.editableText.trimmingCharacters(in: .whitespaces)) {
                    updatedExtra[item.key] = parsed
                }
            case .string:
                updatedExtra[item.key] = item.editableText
            }
        }
        
        let trimmedCustomKey = customKey.trimmingCharacters(in: .whitespacesAndNewlines)
        if !trimmedCustomKey.isEmpty {
            let val = customValue.trimmingCharacters(in: .whitespacesAndNewlines)
            switch customType {
            case 0:
                updatedExtra[trimmedCustomKey] = (val.lowercased() == "true" || val == "1")
            case 1:
                if let num = Int(val) { updatedExtra[trimmedCustomKey] = num }
            default:
                updatedExtra[trimmedCustomKey] = val
            }
        }
        
        updatedRoot["CacheExtra"] = updatedExtra
        return try PropertyListSerialization.data(fromPropertyList: updatedRoot, format: .binary, options: 0)
    }
    
    private func applyDirectToCache() {
        createBackupSnapshot(label: "Auto-Backup Before Apply")
        
        do {
            let patchedData = try generatePatchedBinaryData()
            let targetPath = gestaltPaths[0]
            try patchedData.write(to: URL(fileURLWithPath: targetPath), options: .atomic)
            showStatus("Patched MobileGestalt cache written!", error: false)
            showRebootPrompt = true
        } catch {
            showStatus("Direct write blocked (\(error.localizedDescription)). Tap Export instead.", error: true)
        }
    }
    
    private func exportPatchedPlist() {
        do {
            let patchedData = try generatePatchedBinaryData()
            exportDoc = PlistBinaryDocument(data: patchedData)
            showExporter = true
        } catch {
            showStatus("Failed to encode binary plist: \(error.localizedDescription)", error: true)
        }
    }
    
    private func backupDirectory() -> URL {
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let dir = docs.appendingPathComponent("GestaltSnapshots", isDirectory: true)
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir
    }
    
    private func createBackupSnapshot(label: String) {
        guard !rootPlist.isEmpty,
              let data = try? PropertyListSerialization.data(fromPropertyList: rootPlist, format: .binary, options: 0) else { return }
        
        let fileName = "snapshot_\(Int(Date().timeIntervalSince1970)).plist"
        let fileURL = backupDirectory().appendingPathComponent(fileName)
        
        do {
            try data.write(to: fileURL)
            let snap = PlistBackupSnapshot(date: Date(), label: label, fileName: fileName)
            snapshots.insert(snap, at: 0)
            saveSnapshotsMetadata()
            showStatus("Saved snapshot: \(label)", error: false)
        } catch {
            showStatus("Backup failed: \(error.localizedDescription)", error: true)
        }
    }
    
    private func restoreSnapshot(_ snap: PlistBackupSnapshot) {
        let fileURL = backupDirectory().appendingPathComponent(snap.fileName)
        do {
            let data = try Data(contentsOf: fileURL)
            try loadPlistData(data, label: "Restored: \(snap.label)")
            showStatus("Restored \(snap.label) into editor", error: false)
        } catch {
            showStatus("Could not load snapshot: \(error.localizedDescription)", error: true)
        }
    }
    
    private func saveSnapshotsMetadata() {
        if let encoded = try? JSONEncoder().encode(snapshots) {
            UserDefaults.standard.set(encoded, forKey: "gestaltpal.snapshots")
        }
    }
    
    private func loadSavedSnapshots() {
        if let data = UserDefaults.standard.data(forKey: "gestaltpal.snapshots"),
           let decoded = try? JSONDecoder().decode([PlistBackupSnapshot].self, from: data) {
            snapshots = decoded
        }
    }
    
    private func showStatus(_ text: String, error: Bool) {
        withAnimation {
            statusBanner = (text, error)
        }
    }
}

struct PlistBinaryDocument: FileDocument {
    static var readableContentTypes: [UTType] { [.propertyList] }
    var data: Data
    
    init(data: Data) {
        self.data = data
    }
    
    init(configuration: ReadConfiguration) throws {
        data = configuration.file.regularFileContents ?? Data()
    }
    
    func fileWrapper(configuration: WriteConfiguration) throws -> FileWrapper {
        FileWrapper(regularFileWithContents: data)
    }
}

extension Color {
    init(hex: String) {
        let cleaned = hex.trimmingCharacters(in: .whitespacesAndNewlines).replacingOccurrences(of: "#", with: "")
        var rgb: UInt64 = 0
        Scanner(string: cleaned).scanHexInt64(&rgb)
        let r = Double((rgb >> 16) & 0xFF) / 255.0
        let g = Double((rgb >> 8) & 0xFF) / 255.0
        let b = Double(rgb & 0xFF) / 255.0
        self.init(red: r, green: g, blue: b)
    }
}
