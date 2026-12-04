import SwiftUI
import CoreLocation

// MARK: - App Entry

@main
struct M3CompassApp: App {
    @AppStorage("compass.theme") private var themeRaw: String = AppTheme.system.rawValue

    var body: some Scene {
        WindowGroup {
            RootView()
                .preferredColorScheme(AppTheme(rawValue: themeRaw)?.colorScheme)
        }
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

// MARK: - Material 3 Palette + Theme Presets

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
            return M3Palette(primary: Color(hex: "4FD8EB"), onPrimary: Color(hex: "00363D"),
                              primaryContainer: Color(hex: "004F58"), onPrimaryContainer: Color(hex: "97F0FF"),
                              secondaryContainer: Color(hex: "334B4F"), onSecondaryContainer: Color(hex: "CCE8EB"),
                              surface: Color(hex: "0F1416"), onSurface: Color(hex: "DFE4E3"),
                              surfaceVariant: Color(hex: "1A2023"), error: Color(hex: "FFB4AB"))
        case (.teal, false):
            return M3Palette(primary: Color(hex: "006874"), onPrimary: Color(hex: "FFFFFF"),
                              primaryContainer: Color(hex: "97F0FF"), onPrimaryContainer: Color(hex: "001F24"),
                              secondaryContainer: Color(hex: "CCE8EB"), onSecondaryContainer: Color(hex: "051F23"),
                              surface: Color(hex: "FAFDFC"), onSurface: Color(hex: "191C1C"),
                              surfaceVariant: Color(hex: "DBE4E6"), error: Color(hex: "BA1A1A"))
        case (.purple, true):
            return M3Palette(primary: Color(hex: "D0BCFF"), onPrimary: Color(hex: "381E72"),
                              primaryContainer: Color(hex: "4F378B"), onPrimaryContainer: Color(hex: "EADDFF"),
                              secondaryContainer: Color(hex: "4A4458"), onSecondaryContainer: Color(hex: "E8DEF8"),
                              surface: Color(hex: "141218"), onSurface: Color(hex: "E6E0E9"),
                              surfaceVariant: Color(hex: "1D1B20"), error: Color(hex: "FFB4AB"))
        case (.purple, false):
            return M3Palette(primary: Color(hex: "6750A4"), onPrimary: Color(hex: "FFFFFF"),
                              primaryContainer: Color(hex: "EADDFF"), onPrimaryContainer: Color(hex: "21005D"),
                              secondaryContainer: Color(hex: "E8DEF8"), onSecondaryContainer: Color(hex: "1D192B"),
                              surface: Color(hex: "FFFBFE"), onSurface: Color(hex: "1C1B1F"),
                              surfaceVariant: Color(hex: "E7E0EC"), error: Color(hex: "B3261E"))
        case (.amber, true):
            return M3Palette(primary: Color(hex: "FFB951"), onPrimary: Color(hex: "452B00"),
                              primaryContainer: Color(hex: "633F00"), onPrimaryContainer: Color(hex: "FFDDB3"),
                              secondaryContainer: Color(hex: "514530"), onSecondaryContainer: Color(hex: "EFE0CB"),
                              surface: Color(hex: "18120A"), onSurface: Color(hex: "ECE1D8"),
                              surfaceVariant: Color(hex: "2A2219"), error: Color(hex: "FFB4AB"))
        case (.amber, false):
            return M3Palette(primary: Color(hex: "8B5000"), onPrimary: Color(hex: "FFFFFF"),
                              primaryContainer: Color(hex: "FFDDB3"), onPrimaryContainer: Color(hex: "2B1700"),
                              secondaryContainer: Color(hex: "F4E1C7"), onSecondaryContainer: Color(hex: "251A05"),
                              surface: Color(hex: "FFFBFF"), onSurface: Color(hex: "1E1B16"),
                              surfaceVariant: Color(hex: "EFE0CF"), error: Color(hex: "BA1A1A"))
        case (.rose, true):
            return M3Palette(primary: Color(hex: "FFB1C1"), onPrimary: Color(hex: "650027"),
                              primaryContainer: Color(hex: "8E0038"), onPrimaryContainer: Color(hex: "FFD9DF"),
                              secondaryContainer: Color(hex: "5D3F42"), onSecondaryContainer: Color(hex: "FFD9DF"),
                              surface: Color(hex: "191113"), onSurface: Color(hex: "F0DEE0"),
                              surfaceVariant: Color(hex: "29181B"), error: Color(hex: "FFB4AB"))
        case (.rose, false):
            return M3Palette(primary: Color(hex: "B81B53"), onPrimary: Color(hex: "FFFFFF"),
                              primaryContainer: Color(hex: "FFD9DF"), onPrimaryContainer: Color(hex: "3F0019"),
                              secondaryContainer: Color(hex: "FFD9DF"), onSecondaryContainer: Color(hex: "3F0019"),
                              surface: Color(hex: "FFF8F7"), onSurface: Color(hex: "22191A"),
                              surfaceVariant: Color(hex: "F3DDE0"), error: Color(hex: "BA1A1A"))
        case (.forest, true):
            return M3Palette(primary: Color(hex: "A1D592"), onPrimary: Color(hex: "0B3909"),
                              primaryContainer: Color(hex: "235220"), onPrimaryContainer: Color(hex: "BCF1AC"),
                              secondaryContainer: Color(hex: "414941"), onSecondaryContainer: Color(hex: "CDE8C3"),
                              surface: Color(hex: "10140F"), onSurface: Color(hex: "E0E4DA"),
                              surfaceVariant: Color(hex: "1C2118"), error: Color(hex: "FFB4AB"))
        case (.forest, false):
            return M3Palette(primary: Color(hex: "3B6939"), onPrimary: Color(hex: "FFFFFF"),
                              primaryContainer: Color(hex: "BCF1AC"), onPrimaryContainer: Color(hex: "002201"),
                              secondaryContainer: Color(hex: "D9E8CF"), onSecondaryContainer: Color(hex: "131F0F"),
                              surface: Color(hex: "FBFDF6"), onSurface: Color(hex: "1A1C18"),
                              surfaceVariant: Color(hex: "DEE5D8"), error: Color(hex: "BA1A1A"))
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

// MARK: - Theme Store

final class ThemeStore: ObservableObject {
    @AppStorage("compass.palette") var paletteOptionRaw: String = PaletteOption.teal.rawValue
    @Published var colorScheme: ColorScheme = .dark

    var paletteOption: PaletteOption {
        get { PaletteOption(rawValue: paletteOptionRaw) ?? .teal }
        set { paletteOptionRaw = newValue.rawValue }
    }

    func palette(for scheme: ColorScheme?) -> M3Palette {
        let dark = (scheme ?? colorScheme) == .dark
        return paletteOption.palette(dark: dark)
    }
}

// MARK: - Heading Manager

final class HeadingManager: NSObject, ObservableObject, CLLocationManagerDelegate {
    @Published var heading: Double = 0
    @Published var headingAccuracy: Double = -1
    @Published var coordinate: CLLocationCoordinate2D?
    @Published var altitude: Double = 0
    @Published var authorizationStatus: CLAuthorizationStatus = .notDetermined

    private let manager = CLLocationManager()
    private var lastSnapFeedback: Date = .distantPast

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyBest
        manager.headingFilter = 1
    }

    func requestPermission() {
        manager.requestWhenInUseAuthorization()
    }

    func start() {
        manager.startUpdatingHeading()
        manager.startUpdatingLocation()
    }

    func stop() {
        manager.stopUpdatingHeading()
        manager.stopUpdatingLocation()
    }

    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        authorizationStatus = manager.authorizationStatus
        if manager.authorizationStatus == .authorizedWhenInUse || manager.authorizationStatus == .authorizedAlways {
            start()
        }
    }

    func locationManager(_ manager: CLLocationManager, didUpdateHeading newHeading: CLHeading) {
        let value = newHeading.trueHeading >= 0 ? newHeading.trueHeading : newHeading.magneticHeading
        let previous = heading
        heading = value
        headingAccuracy = newHeading.headingAccuracy

        // Haptic "snap" when crossing near-exact North
        let distanceToNorth = min(value, 360 - value)
        let wasNear = min(previous, 360 - previous) < 2
        if distanceToNorth < 2 && !wasNear && Date().timeIntervalSince(lastSnapFeedback) > 1 {
            UIImpactFeedbackGenerator(style: .rigid).impactOccurred()
            lastSnapFeedback = Date()
        }
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let loc = locations.last else { return }
        coordinate = loc.coordinate
        altitude = loc.altitude
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        // Silently ignore transient failures; UI shows "—" until a fix arrives.
    }
}

// MARK: - Root (tab routing)

enum RootTab: String, CaseIterable {
    case compass = "Compass"
    case coordinates = "Coordinates"
    case settings = "Settings"
    case about = "About"

    var icon: String {
        switch self {
        case .compass: return "location.north.circle"
        case .coordinates: return "mappin.and.ellipse"
        case .settings: return "gearshape"
        case .about: return "info.circle"
        }
    }
}

struct RootView: View {
    @StateObject private var themeStore = ThemeStore()
    @StateObject private var headingManager = HeadingManager()
    @State private var tab: RootTab = .compass
    @Environment(\.colorScheme) private var systemScheme

    private var palette: M3Palette {
        themeStore.palette(for: systemScheme)
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            palette.surface.ignoresSafeArea()

            Group {
                switch tab {
                case .compass: CompassView(palette: palette, manager: headingManager)
                case .coordinates: CoordinatesView(palette: palette, manager: headingManager)
                case .settings: SettingsView(themeStore: themeStore, palette: palette)
                case .about: AboutView(palette: palette)
                }
            }
            .padding(.bottom, 78)

            BottomBar(tab: $tab, palette: palette)
                .padding(.bottom, 10)
        }
        .onAppear {
            headingManager.requestPermission()
        }
    }
}

// MARK: - Bottom Bar (M3-pill, tonal)

struct BottomBar: View {
    @Binding var tab: RootTab
    let palette: M3Palette

    var body: some View {
        HStack(spacing: 4) {
            ForEach(RootTab.allCases, id: \.self) { item in
                Button {
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                        tab = item
                    }
                } label: {
                    VStack(spacing: 3) {
                        Image(systemName: item.icon)
                            .font(.system(size: 20, weight: .medium))
                        Text(item.rawValue)
                            .font(.system(size: 10, weight: .semibold))
                    }
                    .foregroundStyle(tab == item ? palette.onPrimaryContainer : palette.onSurface.opacity(0.6))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .background(
                        RoundedRectangle(cornerRadius: 20, style: .continuous)
                            .fill(tab == item ? palette.primaryContainer : Color.clear)
                    )
                }
                .buttonStyle(.plain)
            }
        }
        .padding(6)
        .background(
            RoundedRectangle(cornerRadius: 30, style: .continuous)
                .fill(palette.surfaceVariant)
                .shadow(color: .black.opacity(0.25), radius: 12, y: 6)
        )
        .padding(.horizontal, 16)
    }
}

// MARK: - Compass View

struct CompassView: View {
    let palette: M3Palette
    @ObservedObject var manager: HeadingManager

    var body: some View {
        VStack(spacing: 28) {
            Spacer(minLength: 20)

            Text(cardinalLabel(manager.heading))
                .font(.system(size: 22, weight: .semibold, design: .rounded))
                .foregroundStyle(palette.onSurface.opacity(0.7))

            Text("\(Int(manager.heading))°")
                .font(.system(size: 56, weight: .bold, design: .rounded))
                .foregroundStyle(palette.onSurface)

            ZStack {
                Circle()
                    .fill(palette.surfaceVariant)
                    .frame(width: 280, height: 280)

                Circle()
                    .stroke(palette.primary.opacity(0.3), lineWidth: 2)
                    .frame(width: 280, height: 280)

                // Tick marks
                ForEach(0..<72) { i in
                    Rectangle()
                        .fill(i % 18 == 0 ? palette.primary : palette.onSurface.opacity(0.25))
                        .frame(width: i % 18 == 0 ? 3 : 1.5, height: i % 18 == 0 ? 16 : 8)
                        .offset(y: -128)
                        .rotationEffect(.degrees(Double(i) * 5))
                }

                // Cardinal letters
                ForEach(CardinalPoint.allCases, id: \.self) { point in
                    Text(point.label)
                        .font(.system(size: point == .north ? 20 : 16, weight: .bold, design: .rounded))
                        .foregroundStyle(point == .north ? palette.primary : palette.onSurface.opacity(0.7))
                        .offset(y: -100)
                        .rotationEffect(.degrees(point.degrees))
                }
                .rotationEffect(.degrees(-manager.heading))

                // Needle
                CompassNeedle(palette: palette)
                    .frame(width: 180, height: 180)
                    .rotationEffect(.degrees(-manager.heading))
                    .animation(.easeOut(duration: 0.15), value: manager.heading)

                Circle()
                    .fill(palette.primary)
                    .frame(width: 14, height: 14)
            }
            .padding(.vertical, 10)

            if manager.headingAccuracy < 0 {
                Label("Move your phone in a figure-8 to calibrate", systemImage: "arrow.triangle.2.circlepath")
                    .font(.footnote)
                    .foregroundStyle(palette.error)
            } else {
                Label("Accuracy ±\(Int(manager.headingAccuracy))°", systemImage: "checkmark.circle")
                    .font(.footnote)
                    .foregroundStyle(palette.onSurface.opacity(0.5))
            }

            Spacer()
        }
        .padding(.top, 20)
    }

    private func cardinalLabel(_ heading: Double) -> String {
        let directions = ["N", "NNE", "NE", "ENE", "E", "ESE", "SE", "SSE",
                           "S", "SSW", "SW", "WSW", "W", "WNW", "NW", "NNW"]
        let index = Int((heading + 11.25).truncatingRemainder(dividingBy: 360) / 22.5)
        return directions[index]
    }
}

enum CardinalPoint: CaseIterable {
    case north, east, south, west
    var label: String {
        switch self {
        case .north: return "N"
        case .east: return "E"
        case .south: return "S"
        case .west: return "W"
        }
    }
    var degrees: Double {
        switch self {
        case .north: return 0
        case .east: return 90
        case .south: return 180
        case .west: return 270
        }
    }
}

struct CompassNeedle: View {
    let palette: M3Palette

    var body: some View {
        ZStack {
            NeedleHalf()
                .fill(palette.primary)
            NeedleHalf()
                .fill(palette.onSurface.opacity(0.3))
                .rotationEffect(.degrees(180))
        }
    }
}

struct NeedleHalf: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let center = CGPoint(x: rect.midX, y: rect.midY)
        path.move(to: center)
        path.addLine(to: CGPoint(x: rect.midX - 10, y: rect.midY))
        path.addLine(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.midX + 10, y: rect.midY))
        path.closeSubpath()
        return path
    }
}

// MARK: - Coordinates View

struct CoordinatesView: View {
    let palette: M3Palette
    @ObservedObject var manager: HeadingManager

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                InfoCard(palette: palette, title: "Latitude",
                         value: manager.coordinate.map { String(format: "%.5f°", $0.latitude) } ?? "—")
                InfoCard(palette: palette, title: "Longitude",
                         value: manager.coordinate.map { String(format: "%.5f°", $0.longitude) } ?? "—")
                InfoCard(palette: palette, title: "Altitude",
                         value: String(format: "%.1f m", manager.altitude))
                InfoCard(palette: palette, title: "Heading Accuracy",
                         value: manager.headingAccuracy >= 0 ? "±\(Int(manager.headingAccuracy))°" : "Calibrating")
            }
            .padding()
            .padding(.top, 8)
        }
    }
}

struct InfoCard: View {
    let palette: M3Palette
    let title: String
    let value: String

    var body: some View {
        HStack {
            Text(title)
                .font(.system(size: 16, weight: .medium, design: .rounded))
                .foregroundStyle(palette.onSurface.opacity(0.7))
            Spacer()
            Text(value)
                .font(.system(size: 18, weight: .semibold, design: .rounded))
                .foregroundStyle(palette.onSurface)
        }
        .padding(18)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(palette.surfaceVariant)
        )
    }
}

// MARK: - Settings View (Theme Picker)

struct SettingsView: View {
    @ObservedObject var themeStore: ThemeStore
    let palette: M3Palette
    @AppStorage("compass.theme") private var themeRaw: String = AppTheme.system.rawValue

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Appearance")
                    .font(.system(size: 22, weight: .bold, design: .rounded))
                    .foregroundStyle(palette.onSurface)
                    .padding(.top, 8)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Mode")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(palette.onSurface.opacity(0.6))

                    HStack(spacing: 8) {
                        ForEach(AppTheme.allCases) { theme in
                            Button {
                                themeRaw = theme.rawValue
                            } label: {
                                Text(theme.label)
                                    .font(.system(size: 14, weight: .medium, design: .rounded))
                                    .foregroundStyle(themeRaw == theme.rawValue ? palette.onPrimary : palette.onSurface)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 12)
                                    .background(
                                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                                            .fill(themeRaw == theme.rawValue ? palette.primary : palette.surfaceVariant)
                                    )
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }

                VStack(alignment: .leading, spacing: 10) {
                    Text("Color Theme")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(palette.onSurface.opacity(0.6))

                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 90), spacing: 12)], spacing: 12) {
                        ForEach(PaletteOption.allCases) { option in
                            let optionPalette = option.palette(dark: true)
                            Button {
                                themeStore.paletteOptionRaw = option.rawValue
                            } label: {
                                VStack(spacing: 8) {
                                    Circle()
                                        .fill(optionPalette.primary)
                                        .frame(width: 36, height: 36)
                                        .overlay(
                                            Circle()
                                                .stroke(palette.onSurface, lineWidth: themeStore.paletteOptionRaw == option.rawValue ? 2 : 0)
                                                .padding(-4)
                                        )
                                    Text(option.label)
                                        .font(.system(size: 12, weight: .medium, design: .rounded))
                                        .foregroundStyle(palette.onSurface)
                                }
                                .padding(.vertical, 10)
                                .frame(maxWidth: .infinity)
                                .background(
                                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                                        .fill(palette.surfaceVariant)
                                )
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            }
            .padding()
        }
    }
}

// MARK: - About View

struct AboutView: View {
    let palette: M3Palette

    private var appVersion: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "1.0"
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                Image(systemName: "location.north.circle.fill")
                    .font(.system(size: 52))
                    .foregroundStyle(palette.primary)
                    .padding(.top, 24)

                Text("M3 Compass")
                    .font(.system(size: 24, weight: .bold, design: .rounded))
                    .foregroundStyle(palette.onSurface)

                Text("Version \(appVersion)")
                    .font(.footnote)
                    .foregroundStyle(palette.onSurface.opacity(0.6))

                InfoCard(palette: palette, title: "Uses", value: "Core Location")
                InfoCard(palette: palette, title: "Data Leaves Device", value: "No")
                InfoCard(palette: palette, title: "Built With", value: "SwiftUI")
            }
            .padding()
        }
    }
}
