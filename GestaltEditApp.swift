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
