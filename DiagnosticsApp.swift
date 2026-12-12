import SwiftUI
import Foundation

// MARK: - M3 Palette (shared family with Calculator / Compass / Clock)

struct M3Palette: Equatable {
    var primary: Color
    var onPrimary: Color
    var primaryContainer: Color
    var onPrimaryContainer: Color
    var secondaryContainer: Color
    var onSecondaryContainer: Color
    var surface: Color
    var onSurface: Color
    var surfaceVariant: Color
    var error: Color
    var errorContainer: Color
    var onErrorContainer: Color
}

enum PaletteOption: String, CaseIterable, Identifiable {
    case teal, purple, amber, rose, forest
    var id: String { rawValue }
    var label: String {
        switch self {
        case .teal: return "Teal"
        case .purple: return "Purple"
        case .amber: return "Amber"
        case .rose: return "Rose"
        case .forest: return "Forest"
        }
    }

    func palette(dark: Bool) -> M3Palette {
        switch (self, dark) {
        case (.teal, true):
            return M3Palette(primary: Color(hex: "4FD8EB"), onPrimary: Color(hex: "00363D"), primaryContainer: Color(hex: "004F58"), onPrimaryContainer: Color(hex: "97F0FF"), secondaryContainer: Color(hex: "334B4F"), onSecondaryContainer: Color(hex: "CCE8EB"), surface: Color(hex: "0F1416"), onSurface: Color(hex: "DFE4E3"), surfaceVariant: Color(hex: "1A2023"), error: Color(hex: "FFB4AB"), errorContainer: Color(hex: "93000A"), onErrorContainer: Color(hex: "FFDAD6"))
        case (.teal, false):
            return M3Palette(primary: Color(hex: "006874"), onPrimary: Color(hex: "FFFFFF"), primaryContainer: Color(hex: "97F0FF"), onPrimaryContainer: Color(hex: "001F24"), secondaryContainer: Color(hex: "CCE8EB"), onSecondaryContainer: Color(hex: "051F23"), surface: Color(hex: "FAFDFC"), onSurface: Color(hex: "191C1C"), surfaceVariant: Color(hex: "DBE4E6"), error: Color(hex: "BA1A1A"), errorContainer: Color(hex: "FFDAD6"), onErrorContainer: Color(hex: "410002"))
        case (.purple, true):
            return M3Palette(primary: Color(hex: "D0BCFF"), onPrimary: Color(hex: "381E72"), primaryContainer: Color(hex: "4F378B"), onPrimaryContainer: Color(hex: "EADDFF"), secondaryContainer: Color(hex: "4A4458"), onSecondaryContainer: Color(hex: "E8DEF8"), surface: Color(hex: "141218"), onSurface: Color(hex: "E6E0E9"), surfaceVariant: Color(hex: "1D1B20"), error: Color(hex: "FFB4AB"), errorContainer: Color(hex: "93000A"), onErrorContainer: Color(hex: "FFDAD6"))
        case (.purple, false):
            return M3Palette(primary: Color(hex: "6750A4"), onPrimary: Color(hex: "FFFFFF"), primaryContainer: Color(hex: "EADDFF"), onPrimaryContainer: Color(hex: "21005D"), secondaryContainer: Color(hex: "E8DEF8"), onSecondaryContainer: Color(hex: "1D192B"), surface: Color(hex: "FFFBFE"), onSurface: Color(hex: "1C1B1F"), surfaceVariant: Color(hex: "E7E0EC"), error: Color(hex: "B3261E"), errorContainer: Color(hex: "F9DEDC"), onErrorContainer: Color(hex: "410E0B"))
        case (.amber, true):
            return M3Palette(primary: Color(hex: "FFB951"), onPrimary: Color(hex: "452B00"), primaryContainer: Color(hex: "633F00"), onPrimaryContainer: Color(hex: "FFDDB3"), secondaryContainer: Color(hex: "514530"), onSecondaryContainer: Color(hex: "EFE0CB"), surface: Color(hex: "18120A"), onSurface: Color(hex: "ECE1D8"), surfaceVariant: Color(hex: "2A2219"), error: Color(hex: "FFB4AB"), errorContainer: Color(hex: "93000A"), onErrorContainer: Color(hex: "FFDAD6"))
        case (.amber, false):
            return M3Palette(primary: Color(hex: "8B5000"), onPrimary: Color(hex: "FFFFFF"), primaryContainer: Color(hex: "FFDDB3"), onPrimaryContainer: Color(hex: "2B1700"), secondaryContainer: Color(hex: "F4E1C7"), onSecondaryContainer: Color(hex: "251A05"), surface: Color(hex: "FFFBFF"), onSurface: Color(hex: "1E1B16"), surfaceVariant: Color(hex: "EFE0CF"), error: Color(hex: "BA1A1A"), errorContainer: Color(hex: "FFDAD6"), onErrorContainer: Color(hex: "410002"))
        case (.rose, true):
            return M3Palette(primary: Color(hex: "FFB1C1"), onPrimary: Color(hex: "650027"), primaryContainer: Color(hex: "8E0038"), onPrimaryContainer: Color(hex: "FFD9DF"), secondaryContainer: Color(hex: "5D3F42"), onSecondaryContainer: Color(hex: "FFD9DF"), surface: Color(hex: "191113"), onSurface: Color(hex: "F0DEE0"), surfaceVariant: Color(hex: "29181B"), error: Color(hex: "FFB4AB"), errorContainer: Color(hex: "93000A"), onErrorContainer: Color(hex: "FFDAD6"))
        case (.rose, false):
            return M3Palette(primary: Color(hex: "B81B53"), onPrimary: Color(hex: "FFFFFF"), primaryContainer: Color(hex: "FFD9DF"), onPrimaryContainer: Color(hex: "3F0019"), secondaryContainer: Color(hex: "FFD9DF"), onSecondaryContainer: Color(hex: "3F0019"), surface: Color(hex: "FFF8F7"), onSurface: Color(hex: "22191A"), surfaceVariant: Color(hex: "F3DDE0"), error: Color(hex: "BA1A1A"), errorContainer: Color(hex: "FFDAD6"), onErrorContainer: Color(hex: "410002"))
        case (.forest, true):
            return M3Palette(primary: Color(hex: "A1D592"), onPrimary: Color(hex: "0B3909"), primaryContainer: Color(hex: "235220"), onPrimaryContainer: Color(hex: "BCF1AC"), secondaryContainer: Color(hex: "414941"), onSecondaryContainer: Color(hex: "CDE8C3"), surface: Color(hex: "10140F"), onSurface: Color(hex: "E0E4DA"), surfaceVariant: Color(hex: "1C2118"), error: Color(hex: "FFB4AB"), errorContainer: Color(hex: "93000A"), onErrorContainer: Color(hex: "FFDAD6"))
        case (.forest, false):
            return M3Palette(primary: Color(hex: "3B6939"), onPrimary: Color(hex: "FFFFFF"), primaryContainer: Color(hex: "BCF1AC"), onPrimaryContainer: Color(hex: "002201"), secondaryContainer: Color(hex: "D9E8CF"), onSecondaryContainer: Color(hex: "131F0F"), surface: Color(hex: "FBFDF6"), onSurface: Color(hex: "1A1C18"), surfaceVariant: Color(hex: "DEE5D8"), error: Color(hex: "BA1A1A"), errorContainer: Color(hex: "FFDAD6"), onErrorContainer: Color(hex: "410002"))
        }
    }
}

extension Color {
    init(hex: String) {
        var cleaned = hex.trimmingCharacters(in: .whitespacesAndNewlines).replacingOccurrences(of: "#", with: "")
        var rgb: UInt64 = 0
        Scanner(string: cleaned).scanHexInt64(&rgb)
        let r = Double((rgb >> 16) & 0xFF) / 255
        let g = Double((rgb >> 8) & 0xFF) / 255
        let b = Double(rgb & 0xFF) / 255
        self.init(red: r, green: g, blue: b)
    }
}

enum AppTheme: String, CaseIterable, Identifiable {
    case system, light, dark
    var id: String { rawValue }
    var label: String {
        switch self {
        case .system: return "System"
        case .light: return "Light"
        case .dark: return "Dark"
        }
    }
    var colorScheme: ColorScheme? {
        switch self {
        case .system: return nil
        case .light: return .light
        case .dark: return .dark
        }
    }
}

final class ThemeStore: ObservableObject {
    @AppStorage("gestaltedit.palette") var paletteOptionRaw: String = PaletteOption.teal.rawValue
    func palette(for scheme: ColorScheme?) -> M3Palette {
        let dark = (scheme ?? .dark) == .dark
        return (PaletteOption(rawValue: paletteOptionRaw) ?? .teal).palette(dark: dark)
    }
}

// MARK: - Plist location

enum GestaltPaths {
    static let candidates: [String] = [
        "/var/containers/Shared/SystemGroup/systemgroup.com.apple.mobilegestaltcache/Library/Caches/com.apple.MobileGestalt.plist",
        "/var/MobileSoftwareUpdate/MobileGestalt.plist",
        "/System/Library/Caches/com.apple.MobileGestalt.plist"
    ]
    static func locate() -> String? {
        candidates.first { FileManager.default.fileExists(atPath: $0) }
    }
}

// MARK: - Backups

struct GestaltBackup: Identifiable, Codable {
    var id: UUID = UUID()
    var timestamp: Date = Date()
    var label: String
    var snapshotPath: String
}

final class BackupStore: ObservableObject {
    @Published var backups: [GestaltBackup] = []
    private let key = "gestaltedit.backups.v1"
    private let backupDir: URL

    init() {
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        backupDir = docs.appendingPathComponent("GestaltBackups", isDirectory: true)
        try? FileManager.default.createDirectory(at: backupDir, withIntermediateDirectories: true)
        load()
    }

    func recordBackup(label: String, currentPlistPath: String) {
        let snapshotName = "\(Int(Date().timeIntervalSince1970))-\(UUID().uuidString.prefix(8)).plist"
        let snapshotURL = backupDir.appendingPathComponent(snapshotName)
        try? FileManager.default.copyItem(at: URL(fileURLWithPath: currentPlistPath), to: snapshotURL)
        backups.insert(GestaltBackup(label: label, snapshotPath: snapshotURL.path), at: 0)
        persist()
    }

    func restore(_ backup: GestaltBackup, to plistPath: String) -> Bool {
        guard FileManager.default.fileExists(atPath: backup.snapshotPath) else { return false }
        do {
            if FileManager.default.fileExists(atPath: plistPath) {
                try FileManager.default.removeItem(atPath: plistPath)
            }
            try FileManager.default.copyItem(atPath: backup.snapshotPath, toPath: plistPath)
            return true
        } catch { return false }
    }

    private func persist() {
        if let data = try? JSONEncoder().encode(backups) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
    private func load() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([GestaltBackup].self, from: data) {
            backups = decoded
        }
    }
}

// MARK: - Gestalt core
// Plain plist read/write. Whether a write actually succeeds depends on the
// device's current sandbox state — no bypass logic lives in this file.

final class GestaltCore: ObservableObject {
    @Published var plistPath: String?
    @Published var lastError: String?
    private var dict: NSMutableDictionary?

    init() {
        if let path = GestaltPaths.locate() {
            plistPath = path
            dict = NSMutableDictionary(contentsOfFile: path)
        }
    }

    private func cacheExtra() -> NSMutableDictionary? {
        (dict?["CacheExtra"] as? NSMutableDictionary) ?? (dict?["CacheData"] as? NSMutableDictionary) ?? dict
    }

    func allKeys() -> [String] {
        (cacheExtra()?.allKeys as? [String])?.sorted() ?? []
    }

    func read(_ key: String) -> Any? { cacheExtra()?[key] }

    @discardableResult
    private func commit() -> Bool {
        guard let path = plistPath else { return false }
        guard dict?.write(toFile: path, atomically: true) == true else {
            lastError = "Write failed — sandbox likely rejected it on this build."
            return false
        }
        lastError = nil
        return true
    }

    @discardableResult
    func write(_ key: String, value: Any, label: String, backupStore: BackupStore) -> Bool {
        guard let path = plistPath, let cache = cacheExtra() else {
            lastError = "Plist not loaded."
            return false
        }
        backupStore.recordBackup(label: label, currentPlistPath: path)
        cache[key] = value
        return commit()
    }

    @discardableResult
    func writeBatch(_ values: [String: Any], label: String, backupStore: BackupStore) -> Bool {
        guard let path = plistPath, let cache = cacheExtra() else {
            lastError = "Plist not loaded."
            return false
        }
        backupStore.recordBackup(label: label, currentPlistPath: path)
        for (k, v) in values { cache[k] = v }
        return commit()
    }

    @discardableResult
    func setDynamicIslandSubtype(_ subtype: Int, backupStore: BackupStore) -> Bool {
        guard let cache = cacheExtra(),
              var artwork = cache["oPeik/9e8lQWMszEjbPzng"] as? [String: Any],
              let path = plistPath else {
            lastError = "ArtworkDevice dictionary missing — cannot set Dynamic Island on this build."
            return false
        }
        backupStore.recordBackup(label: "Dynamic Island subtype", currentPlistPath: path)
        artwork["ArtworkDeviceSubType"] = subtype
        cache["oPeik/9e8lQWMszEjbPzng"] = artwork
        cache["YlEtTtHlNesRBMal1CqRaA"] = 1
        return commit()
    }

    func reload() {
        guard let path = plistPath else { return }
        dict = NSMutableDictionary(contentsOfFile: path)
    }
}

// MARK: - Tweak catalog (real keys)

enum TweakCategory: String, CaseIterable, Identifiable {
    case display, hardware, audio, ipad, settings, region, internalFeatures
    var id: String { rawValue }
    var label: String {
        switch self {
        case .display: return "Display & Appearance"
        case .hardware: return "Hardware"
        case .audio: return "Audio"
        case .ipad: return "iPad Capabilities"
        case .settings: return "Settings Shortcuts"
        case .region: return "Region"
        case .internalFeatures: return "Internal & Research"
        }
    }
    var icon: String {
        switch self {
        case .display: return "sparkles.rectangle.stack"
        case .hardware: return "cpu"
        case .audio: return "waveform"
        case .ipad: return "ipad"
        case .settings: return "switch.2"
        case .region: return "globe"
        case .internalFeatures: return "wrench.and.screwdriver"
        }
    }
}

struct Tweak: Identifiable {
    var id = UUID()
    var title: String
    var detail: String
    var category: TweakCategory
    var values: [String: Any]
    var isRisky: Bool = false
}

enum TweakCatalog {
    static let all: [Tweak] = [
        Tweak(title: "Dynamic Island", detail: "Enables Dynamic Island. Use the picker below for layout/subtype.",
              category: .display, values: ["YlEtTtHlNesRBMal1CqRaA": 1]),
        Tweak(title: "Always-On Display", detail: "May increase burn-in risk on unsupported panels.",
              category: .display, values: ["2OOJf1VhaM7NxfRok3HbWQ": 1, "j8/Omm6s1lsmTDFsXjsBfA": 1], isRisky: true),
        Tweak(title: "AOD Vibrancy", detail: "Use if Always-On rendering looks incorrect.",
              category: .display, values: ["ykpu7qyhqFweVMKtxNylWA": 1]),
        Tweak(title: "Brighter Always-On Display", detail: "Higher AOD brightness on supported panels. Increases power use/burn-in risk.",
              category: .display, values: ["7brdL5xrEUWnlF9C0kdg5A": 1], isRisky: true),
        Tweak(title: "Always-On Widgets", detail: "Advertises support for Always-On flipbook widgets.",
              category: .display, values: ["aoJSd/MXk7M40NgXTM6x+g": 1]),
        Tweak(title: "HDR Photos", detail: "Advertises HDR photo display support.",
              category: .display, values: ["a1r7npIrhXsZ7SmKRKC1eA": 1]),
        Tweak(title: "Disable Wallpaper Parallax", detail: "Stops wallpaper motion based on device movement.",
              category: .display, values: ["UIParallaxCapability": 0]),
        Tweak(title: "Enable Liquid Glass Low-Performance", detail: "For iOS 26+.",
              category: .display, values: ["SAGvsp6O6kAQ4fEfDJpC4Q": 1]),
        Tweak(title: "Disable Liquid Glass Low-Performance", detail: "Mutually exclusive with the option above.",
              category: .display, values: ["SAGvsp6O6kAQ4fEfDJpC4Q": 0]),

        Tweak(title: "Boot & Shutdown Chime", detail: "Enables the boot/shutdown chime capability.",
              category: .hardware, values: ["QHxt+hGLaBPbQJbXiUJX3w": 1]),
        Tweak(title: "Charge Limit Menu", detail: "Shows the Settings menu; actual limiting depends on hardware.",
              category: .hardware, values: ["37NVydb//GP/GrhuTN+exg": 1]),
        Tweak(title: "Tap to Wake", detail: "Primarily for models where it's normally unavailable.",
              category: .hardware, values: ["yZf3GTRMGTuwSV/lD7Cagw": 1]),

        Tweak(title: "Audio Mix", detail: "Requires compatible recordings and system support.",
              category: .audio, values: ["aVL5GE3tx0LSCI/ErfrJGA": 1]),
        Tweak(title: "FaceTime Spatial Audio", detail: "Availability depends on device and call.",
              category: .audio, values: ["/EVOCjM/Nmb2roP5ebtEFA": 1]),

        Tweak(title: "Stage Manager Support", detail: "Marks the device as supporting Stage Manager.",
              category: .ipad, values: ["qeaj75wk3HF4DwQ8qbIi7g": 1]),
        Tweak(title: "Allow iPad Apps", detail: "Enables iPad app compatibility types on iPhone.",
              category: .ipad, values: ["9MZ5AdH43csAUajl/dU+IQ": [1, 2]]),

        Tweak(title: "Camera Control Settings", detail: "Shows Camera Control settings and related capabilities.",
              category: .settings, values: ["CwvKxM2cEogD3p+HYgaW0Q": 1, "oOV1jhJbdV3AddkcCg0AEA": 1]),
        Tweak(title: "Apple Pencil Settings", detail: "Shows the Apple Pencil settings page.",
              category: .settings, values: ["yhHcB0iH0d1XzPO/CFd3ow": 1]),
        Tweak(title: "Action Button Settings", detail: "Shows the Action Button settings page.",
              category: .settings, values: ["cT44WE1EohiwRzhsZ8xEsw": 1]),
        Tweak(title: "Collision SOS", detail: "Shows collision detection in SOS settings.",
              category: .settings, values: ["HCzWusHQwZDea6nNhaKndw": 1]),
        Tweak(title: "PWM Display Settings", detail: "Advertises pulse-width maximization support.",
              category: .settings, values: ["6IejgN+1Fmu5/QrZFOIeNw": 1]),
        Tweak(title: "DisplayPort Output", detail: "A compatible port, adapter and display are still required.",
              category: .settings, values: ["CoWnN4xo783YGn4wLrUatA": 1]),

        Tweak(title: "Apple Internal Install", detail: "Enables internal capabilities such as Metal HUD; some services may misbehave.",
              category: .internalFeatures, values: ["EqrsVvjcYDdxHBiQmGhAWw": 1], isRisky: true),
        Tweak(title: "Internal Storage View", detail: "Shows internal files in Storage settings. High risk on some iPads.",
              category: .internalFeatures, values: ["LBJfwOEzExRxzlAnSuI7eg": 1], isRisky: true),
        Tweak(title: "Security Research Device Mode", detail: "Marks the device as a Security Research Device.",
              category: .internalFeatures, values: ["XYlJKKkj2hztRP1NWWnhlw": 1], isRisky: true),
        Tweak(title: "Internal Settings Bundle", detail: "May affect system services; does not install missing internal components.",
              category: .internalFeatures, values: ["Oji6HRoPi7rH7HPdWVakuw": 1], isRisky: true),
    ]
}

struct DynamicIslandOption: Identifiable, Hashable {
    let subtype: Int
    let title: String
    var id: Int { subtype }
    static let all: [DynamicIslandOption] = [
        .init(subtype: 2436, title: "iPhone X-style Gestures (SE)"),
        .init(subtype: 2556, title: "iPhone 14 Pro"),
        .init(subtype: 2796, title: "iPhone 14 Pro Max"),
        .init(subtype: 2622, title: "iPhone 16 Pro"),
        .init(subtype: 2868, title: "iPhone 16 Pro Max"),
        .init(subtype: 2736, title: "iPhone Air")
    ]
}

struct RegionPreset: Identifiable {
    let code: String
    let title: String
    var id: String { code }
    var salesCode: String { code + "/A" }
    static let all: [Self] = [
        .init(code: "LL", title: "United States"),
        .init(code: "ZA", title: "Hong Kong"),
        .init(code: "J", title: "Japan"),
        .init(code: "CH", title: "China Mainland"),
        .init(code: "TA", title: "Taiwan"),
        .init(code: "B", title: "United Kingdom"),
        .init(code: "C", title: "Canada")
    ]
}

// MARK: - App Entry

@main
struct GestaltEditApp: App {
    @StateObject private var themeStore = ThemeStore()
    @AppStorage("gestaltedit.theme") private var themeRaw: String = AppTheme.system.rawValue

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(themeStore)
                .preferredColorScheme(AppTheme(rawValue: themeRaw)?.colorScheme)
        }
    }
}

enum RootTab: String, CaseIterable {
    case tweaks = "Tweaks"
    case island = "Island"
    case editor = "Editor"
    case backups = "Backups"
    case settings = "Settings"

    var icon: String {
        switch self {
        case .tweaks: return "slider.horizontal.3"
        case .island: return "capsule.portrait"
        case .editor: return "text.magnifyingglass"
        case .backups: return "clock.arrow.circlepath"
        case .settings: return "gearshape"
        }
    }
}

struct RootView: View {
    @EnvironmentObject var themeStore: ThemeStore
    @Environment(\.colorScheme) private var systemScheme
    @StateObject private var core = GestaltCore()
    @StateObject private var backupStore = BackupStore()
    @State private var tab: RootTab = .tweaks
    @State private var showRestartConfirm = false

    private var palette: M3Palette { themeStore.palette(for: systemScheme) }

    var body: some View {
        ZStack(alignment: .bottom) {
            palette.surface.ignoresSafeArea()

            VStack(spacing: 0) {
                header
                Group {
                    switch tab {
                    case .tweaks: TweaksView(core: core, backupStore: backupStore, palette: palette)
                    case .island: DynamicIslandView(core: core, backupStore: backupStore, palette: palette)
                    case .editor: FieldEditorView(core: core, backupStore: backupStore, palette: palette)
                    case .backups: BackupsView(core: core, backupStore: backupStore, palette: palette)
                    case .settings: SettingsView(themeStore: themeStore, palette: palette)
                    }
                }
            }
            .padding(.bottom, 78)

            BottomBar(tab: $tab, palette: palette)
                .padding(.bottom, 10)
        }
        .confirmationDialog("Restart device to apply changes?",
                             isPresented: $showRestartConfirm,
                             titleVisibility: .visible) {
            Button("Restart Now", role: .destructive) { restartDevice() }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("Some MobileGestalt values only take effect after a full restart.")
        }
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("GestaltEdit")
                    .font(.system(size: 24, weight: .bold, design: .rounded))
                    .foregroundStyle(palette.onSurface)
                Text(core.plistPath != nil ? "Plist loaded" : "Plist unavailable")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(core.plistPath != nil ? palette.primary : palette.error)
            }
            Spacer()
            Button {
                showRestartConfirm = true
            } label: {
                Image(systemName: "arrow.clockwise.circle.fill")
                    .font(.system(size: 26))
                    .foregroundStyle(palette.error)
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 16)
        .padding(.bottom, 10)
    }

    private func restartDevice() {
        let task = Process()
        task.launchPath = "/sbin/reboot"
        if (try? task.run()) == nil {
            let alt = Process()
            alt.launchPath = "/usr/sbin/reboot"
            try? alt.run()
        }
    }
}

// MARK: - Bottom Bar

struct BottomBar: View {
    @Binding var tab: RootTab
    let palette: M3Palette

    var body: some View {
        HStack(spacing: 2) {
            ForEach(RootTab.allCases, id: \.self) { item in
                Button {
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) { tab = item }
                } label: {
                    VStack(spacing: 2) {
                        Image(systemName: item.icon)
                            .font(.system(size: 18, weight: .medium))
                        Text(item.rawValue)
                            .font(.system(size: 9, weight: .semibold))
                    }
                    .foregroundStyle(tab == item ? palette.onPrimaryContainer : palette.onSurface.opacity(0.6))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 9)
                    .background(
                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                            .fill(tab == item ? palette.primaryContainer : Color.clear)
                    )
                }
                .buttonStyle(.plain)
            }
        }
        .padding(6)
        .background(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(palette.surfaceVariant)
                .shadow(color: .black.opacity(0.25), radius: 12, y: 6)
        )
        .padding(.horizontal, 14)
    }
}

// MARK: - Tweaks Tab

struct TweaksView: View {
    @ObservedObject var core: GestaltCore
    @ObservedObject var backupStore: BackupStore
    let palette: M3Palette
    @State private var resultMessage: String?
    @State private var selectedCategory: TweakCategory? = nil

    var filtered: [Tweak] {
        guard let cat = selectedCategory else { return TweakCatalog.all }
        return TweakCatalog.all.filter { $0.category == cat }
    }

    var body: some View {
        VStack(spacing: 0) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    categoryChip(nil, label: "All", icon: "square.grid.2x2")
                    ForEach(TweakCategory.allCases) { cat in
                        categoryChip(cat, label: cat.label, icon: cat.icon)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
            }

            ScrollView {
                LazyVStack(spacing: 10) {
                    ForEach(filtered) { tweak in
                        TweakCard(tweak: tweak, palette: palette) {
                            let ok = core.writeBatch(tweak.values, label: tweak.title, backupStore: backupStore)
                            resultMessage = ok ? "Applied \"\(tweak.title)\". Restart to take effect." : (core.lastError ?? "Failed.")
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 20)
            }
        }
        .alert("Result", isPresented: Binding(get: { resultMessage != nil }, set: { if !$0 { resultMessage = nil } })) {
            Button("OK") { resultMessage = nil }
        } message: { Text(resultMessage ?? "") }
    }

    private func categoryChip(_ cat: TweakCategory?, label: String, icon: String) -> some View {
        let isSelected = selectedCategory == cat
        return Button {
            withAnimation(.easeInOut(duration: 0.2)) { selectedCategory = cat }
        } label: {
            HStack(spacing: 6) {
                Image(systemName: icon).font(.system(size: 12, weight: .medium))
                Text(label).font(.system(size: 13, weight: .semibold, design: .rounded))
            }
            .foregroundStyle(isSelected ? palette.onPrimary : palette.onSurface.opacity(0.7))
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(
                Capsule().fill(isSelected ? palette.primary : palette.surfaceVariant)
            )
        }
        .buttonStyle(.plain)
    }
}

struct TweakCard: View {
    let tweak: Tweak
    let palette: M3Palette
    let onApply: () -> Void

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: tweak.category.icon)
                .font(.system(size: 18, weight: .medium))
                .foregroundStyle(palette.primary)
                .frame(width: 32, height: 32)
                .background(Circle().fill(palette.primaryContainer.opacity(0.4)))

            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(tweak.title)
                        .font(.system(size: 15, weight: .semibold, design: .rounded))
                        .foregroundStyle(palette.onSurface)
                    if tweak.isRisky {
                        Text("RISKY")
                            .font(.system(size: 9, weight: .bold))
                            .foregroundStyle(palette.onErrorContainer)
                            .padding(.horizontal, 6).padding(.vertical, 2)
                            .background(Capsule().fill(palette.errorContainer))
                    }
                }
                Text(tweak.detail)
                    .font(.system(size: 12))
                    .foregroundStyle(palette.onSurface.opacity(0.6))
            }

            Spacer()

            Button(action: onApply) {
                Text("Apply")
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .foregroundStyle(palette.onPrimary)
                    .padding(.horizontal, 12).padding(.vertical, 8)
                    .background(Capsule().fill(palette.primary))
            }
            .buttonStyle(.plain)
        }
        .padding(14)
        .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(palette.surfaceVariant))
    }
}

// MARK: - Dynamic Island Tab

struct DynamicIslandView: View {
    @ObservedObject var core: GestaltCore
    @ObservedObject var backupStore: BackupStore
    let palette: M3Palette
    @State private var resultMessage: String?

    var body: some View {
        ScrollView {
            VStack(spacing: 14) {
                ZStack {
                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .fill(palette.surfaceVariant)
                        .frame(height: 160)
                    Capsule()
                        .fill(Color.black)
                        .frame(width: 110, height: 32)
                        .offset(y: -40)
                }
                .padding(.top, 10)

                ForEach(DynamicIslandOption.all) { option in
                    Button {
                        let ok = core.setDynamicIslandSubtype(option.subtype, backupStore: backupStore)
                        resultMessage = ok ? "Set subtype \(option.subtype) (\(option.title)). Restart to apply." : (core.lastError ?? "Failed.")
                    } label: {
                        HStack {
                            Text(option.title)
                                .font(.system(size: 15, weight: .medium, design: .rounded))
                                .foregroundStyle(palette.onSurface)
                            Spacer()
                            Text("\(option.subtype)")
                                .font(.system(size: 12, weight: .semibold, design: .monospaced))
                                .foregroundStyle(palette.onSurface.opacity(0.5))
                            Image(systemName: "chevron.right")
                                .font(.system(size: 12, weight: .semibold))
                                .foregroundStyle(palette.primary)
                        }
                        .padding(16)
                        .background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(palette.surfaceVariant))
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 20)
        }
        .alert("Result", isPresented: Binding(get: { resultMessage != nil }, set: { if !$0 { resultMessage = nil } })) {
            Button("OK") { resultMessage = nil }
        } message: { Text(resultMessage ?? "") }
    }
}

// MARK: - Field Editor Tab

struct FieldEditorView: View {
    @ObservedObject var core: GestaltCore
    @ObservedObject var backupStore: BackupStore
    let palette: M3Palette
    @State private var searchText = ""
    @State private var selectedKey: String?
    @State private var editValue = ""
    @State private var editAsBool = false
    @State private var valueIsBool = false
    @State private var resultMessage: String?

    var filteredKeys: [String] {
        let keys = core.allKeys()
        guard !searchText.isEmpty else { return keys }
        return keys.filter { $0.localizedCaseInsensitiveContains(searchText) }
    }

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Image(systemName: "magnifyingglass").foregroundStyle(palette.onSurface.opacity(0.5))
                TextField("Search keys", text: $searchText)
                    .foregroundStyle(palette.onSurface)
            }
            .padding(12)
            .background(RoundedRectangle(cornerRadius: 14).fill(palette.surfaceVariant))
            .padding(.horizontal, 16)
            .padding(.top, 10)

            ScrollView {
                LazyVStack(spacing: 6) {
                    ForEach(filteredKeys, id: \.self) { key in
                        Button {
                            selectedKey = key
                            let current = core.read(key)
                            if let b = current as? Bool { valueIsBool = true; editAsBool = b }
                            else { valueIsBool = false; editValue = current.map { "\($0)" } ?? "" }
                        } label: {
                            Text(key)
                                .font(.system(size: 12, design: .monospaced))
                                .foregroundStyle(palette.onSurface)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(12)
                                .background(RoundedRectangle(cornerRadius: 12).fill(palette.surfaceVariant))
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
            }
        }
        .sheet(item: Binding(get: { selectedKey.map(IdentifiableString.init) }, set: { selectedKey = $0?.value })) { wrapped in
            VStack(alignment: .leading, spacing: 16) {
                Text(wrapped.value).font(.system(size: 12, design: .monospaced))
                if valueIsBool {
                    Toggle("Boolean value", isOn: $editAsBool)
                } else {
                    TextField("Value", text: $editValue).textFieldStyle(.roundedBorder)
                }
                Button("Save") {
                    let ok: Bool
                    if valueIsBool {
                        ok = core.write(wrapped.value, value: editAsBool, label: wrapped.value, backupStore: backupStore)
                    } else if let num = Double(editValue) {
                        ok = core.write(wrapped.value, value: num, label: wrapped.value, backupStore: backupStore)
                    } else {
                        ok = core.write(wrapped.value, value: editValue, label: wrapped.value, backupStore: backupStore)
                    }
                    resultMessage = ok ? "Saved. Restart to apply." : (core.lastError ?? "Save failed.")
                    selectedKey = nil
                }
                .buttonStyle(.borderedProminent)
                Spacer()
            }
            .padding()
        }
        .alert("Result", isPresented: Binding(get: { resultMessage != nil }, set: { if !$0 { resultMessage = nil } })) {
            Button("OK") { resultMessage = nil }
        } message: { Text(resultMessage ?? "") }
    }
}

struct IdentifiableString: Identifiable { var value: String; var id: String { value } }

// MARK: - Backups Tab

struct BackupsView: View {
    @ObservedObject var core: GestaltCore
    @ObservedObject var backupStore: BackupStore
    let palette: M3Palette
    @State private var restoreMessage: String?

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 8) {
                if backupStore.backups.isEmpty {
                    Text("No backups yet — one is taken automatically before every write.")
                        .font(.system(size: 13))
                        .foregroundStyle(palette.onSurface.opacity(0.5))
                        .padding(.top, 40)
                }
                ForEach(backupStore.backups) { backup in
                    VStack(alignment: .leading, spacing: 6) {
                        Text(backup.label).font(.system(size: 14, weight: .semibold, design: .rounded)).foregroundStyle(palette.onSurface)
                        Text(backup.timestamp.formatted(date: .abbreviated, time: .shortened))
                            .font(.system(size: 11)).foregroundStyle(palette.onSurface.opacity(0.5))
                        Button("Restore this snapshot") {
                            guard let path = core.plistPath else { return }
                            let ok = backupStore.restore(backup, to: path)
                            core.reload()
                            restoreMessage = ok ? "Restored. Restart to apply." : "Restore failed."
                        }
                        .font(.system(size: 12, weight: .bold))
                        .foregroundStyle(palette.primary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(14)
                    .background(RoundedRectangle(cornerRadius: 16).fill(palette.surfaceVariant))
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
        }
        .alert("Result", isPresented: Binding(get: { restoreMessage != nil }, set: { if !$0 { restoreMessage = nil } })) {
            Button("OK") { restoreMessage = nil }
        } message: { Text(restoreMessage ?? "") }
    }
}

// MARK: - Settings Tab

struct SettingsView: View {
    @ObservedObject var themeStore: ThemeStore
    let palette: M3Palette
    @AppStorage("gestaltedit.theme") private var themeRaw: String = AppTheme.system.rawValue

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Appearance")
                    .font(.system(size: 22, weight: .bold, design: .rounded))
                    .foregroundStyle(palette.onSurface)
                    .padding(.top, 8)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Mode").font(.system(size: 14, weight: .semibold)).foregroundStyle(palette.onSurface.opacity(0.6))
                    HStack(spacing: 8) {
                        ForEach(AppTheme.allCases) { theme in
                            Button { themeRaw = theme.rawValue } label: {
                                Text(theme.label)
                                    .font(.system(size: 14, weight: .medium, design: .rounded))
                                    .foregroundStyle(themeRaw == theme.rawValue ? palette.onPrimary : palette.onSurface)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 12)
                                    .background(RoundedRectangle(cornerRadius: 16).fill(themeRaw == theme.rawValue ? palette.primary : palette.surfaceVariant))
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }

                VStack(alignment: .leading, spacing: 10) {
                    Text("Color Theme").font(.system(size: 14, weight: .semibold)).foregroundStyle(palette.onSurface.opacity(0.6))
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 90), spacing: 12)], spacing: 12) {
                        ForEach(PaletteOption.allCases) { option in
                            let optionPalette = option.palette(dark: true)
                            Button { themeStore.paletteOptionRaw = option.rawValue } label: {
                                VStack(spacing: 8) {
                                    Circle().fill(optionPalette.primary).frame(width: 36, height: 36)
                                        .overlay(Circle().stroke(palette.onSurface, lineWidth: themeStore.paletteOptionRaw == option.rawValue ? 2 : 0).padding(-4))
                                    Text(option.label).font(.system(size: 12, weight: .medium, design: .rounded)).foregroundStyle(palette.onSurface)
                                }
                                .padding(.vertical, 10)
                                .frame(maxWidth: .infinity)
                                .background(RoundedRectangle(cornerRadius: 16).fill(palette.surfaceVariant))
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }

                VStack(alignment: .leading, spacing: 8) {
                    Text("About").font(.system(size: 14, weight: .semibold)).foregroundStyle(palette.onSurface.opacity(0.6))
                    Text("This app performs plain plist reads/writes. Whether a write succeeds depends entirely on the current sandbox state of this specific iOS build — no bypass logic is included here.")
                        .font(.system(size: 12))
                        .foregroundStyle(palette.onSurface.opacity(0.7))
                        .padding(14)
                        .background(RoundedRectangle(cornerRadius: 16).fill(palette.surfaceVariant))
                }
            }
            .padding()
        }
    }
}
