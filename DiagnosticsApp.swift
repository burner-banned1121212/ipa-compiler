import SwiftUI
import UserNotifications

// MARK: - App Entry

@main
struct M3ClockApp: App {
    @AppStorage("clock.theme") private var themeRaw: String = AppTheme.system.rawValue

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

// MARK: - M3 Palette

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
            return M3Palette(primary: Color(hex: "4FD8EB"), onPrimary: Color(hex: "00363D"), primaryContainer: Color(hex: "004F58"), onPrimaryContainer: Color(hex: "97F0FF"), secondaryContainer: Color(hex: "334B4F"), onSecondaryContainer: Color(hex: "CCE8EB"), surface: Color(hex: "0F1416"), onSurface: Color(hex: "DFE4E3"), surfaceVariant: Color(hex: "1A2023"), error: Color(hex: "FFB4AB"))
        case (.teal, false):
            return M3Palette(primary: Color(hex: "006874"), onPrimary: Color(hex: "FFFFFF"), primaryContainer: Color(hex: "97F0FF"), onPrimaryContainer: Color(hex: "001F24"), secondaryContainer: Color(hex: "CCE8EB"), onSecondaryContainer: Color(hex: "051F23"), surface: Color(hex: "FAFDFC"), onSurface: Color(hex: "191C1C"), surfaceVariant: Color(hex: "DBE4E6"), error: Color(hex: "BA1A1A"))
        case (.purple, true):
            return M3Palette(primary: Color(hex: "D0BCFF"), onPrimary: Color(hex: "381E72"), primaryContainer: Color(hex: "4F378B"), onPrimaryContainer: Color(hex: "EADDFF"), secondaryContainer: Color(hex: "4A4458"), onSecondaryContainer: Color(hex: "E8DEF8"), surface: Color(hex: "141218"), onSurface: Color(hex: "E6E0E9"), surfaceVariant: Color(hex: "1D1B20"), error: Color(hex: "FFB4AB"))
        case (.purple, false):
            return M3Palette(primary: Color(hex: "6750A4"), onPrimary: Color(hex: "FFFFFF"), primaryContainer: Color(hex: "EADDFF"), onPrimaryContainer: Color(hex: "21005D"), secondaryContainer: Color(hex: "E8DEF8"), onSecondaryContainer: Color(hex: "1D192B"), surface: Color(hex: "FFFBFE"), onSurface: Color(hex: "1C1B1F"), surfaceVariant: Color(hex: "E7E0EC"), error: Color(hex: "B3261E"))
        case (.amber, true):
            return M3Palette(primary: Color(hex: "FFB951"), onPrimary: Color(hex: "452B00"), primaryContainer: Color(hex: "633F00"), onPrimaryContainer: Color(hex: "FFDDB3"), secondaryContainer: Color(hex: "514530"), onSecondaryContainer: Color(hex: "EFE0CB"), surface: Color(hex: "18120A"), onSurface: Color(hex: "ECE1D8"), surfaceVariant: Color(hex: "2A2219"), error: Color(hex: "FFB4AB"))
        case (.amber, false):
            return M3Palette(primary: Color(hex: "8B5000"), onPrimary: Color(hex: "FFFFFF"), primaryContainer: Color(hex: "FFDDB3"), onPrimaryContainer: Color(hex: "2B1700"), secondaryContainer: Color(hex: "F4E1C7"), onSecondaryContainer: Color(hex: "251A05"), surface: Color(hex: "FFFBFF"), onSurface: Color(hex: "1E1B16"), surfaceVariant: Color(hex: "EFE0CF"), error: Color(hex: "BA1A1A"))
        case (.rose, true):
            return M3Palette(primary: Color(hex: "FFB1C1"), onPrimary: Color(hex: "650027"), primaryContainer: Color(hex: "8E0038"), onPrimaryContainer: Color(hex: "FFD9DF"), secondaryContainer: Color(hex: "5D3F42"), onSecondaryContainer: Color(hex: "FFD9DF"), surface: Color(hex: "191113"), onSurface: Color(hex: "F0DEE0"), surfaceVariant: Color(hex: "29181B"), error: Color(hex: "FFB4AB"))
        case (.rose, false):
            return M3Palette(primary: Color(hex: "B81B53"), onPrimary: Color(hex: "FFFFFF"), primaryContainer: Color(hex: "FFD9DF"), onPrimaryContainer: Color(hex: "3F0019"), secondaryContainer: Color(hex: "FFD9DF"), onSecondaryContainer: Color(hex: "3F0019"), surface: Color(hex: "FFF8F7"), onSurface: Color(hex: "22191A"), surfaceVariant: Color(hex: "F3DDE0"), error: Color(hex: "BA1A1A"))
        case (.forest, true):
            return M3Palette(primary: Color(hex: "A1D592"), onPrimary: Color(hex: "0B3909"), primaryContainer: Color(hex: "235220"), onPrimaryContainer: Color(hex: "BCF1AC"), secondaryContainer: Color(hex: "414941"), onSecondaryContainer: Color(hex: "CDE8C3"), surface: Color(hex: "10140F"), onSurface: Color(hex: "E0E4DA"), surfaceVariant: Color(hex: "1C2118"), error: Color(hex: "FFB4AB"))
        case (.forest, false):
            return M3Palette(primary: Color(hex: "3B6939"), onPrimary: Color(hex: "FFFFFF"), primaryContainer: Color(hex: "BCF1AC"), onPrimaryContainer: Color(hex: "002201"), secondaryContainer: Color(hex: "D9E8CF"), onSecondaryContainer: Color(hex: "131F0F"), surface: Color(hex: "FBFDF6"), onSurface: Color(hex: "1A1C18"), surfaceVariant: Color(hex: "DEE5D8"), error: Color(hex: "BA1A1A"))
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

final class ThemeStore: ObservableObject {
    @AppStorage("clock.palette") var paletteOptionRaw: String = PaletteOption.teal.rawValue
    func palette(for scheme: ColorScheme?) -> M3Palette {
        let dark = (scheme ?? .dark) == .dark
        return (PaletteOption(rawValue: paletteOptionRaw) ?? .teal).palette(dark: dark)
    }
}

// MARK: - Models

struct Alarm: Identifiable, Codable, Equatable {
    var id: UUID = UUID()
    var time: Date
    var label: String
    var isEnabled: Bool = true
    var repeatDays: Set<Int> = []   // 1 = Sunday ... 7 = Saturday
}

final class AlarmStore: ObservableObject {
    @Published var alarms: [Alarm] = [] { didSet { persist(); scheduleAll() } }
    private let key = "clock.alarms.v1"

    init() { load() }

    func add(_ alarm: Alarm) { alarms.append(alarm) }
    func update(_ alarm: Alarm) {
        if let idx = alarms.firstIndex(where: { $0.id == alarm.id }) { alarms[idx] = alarm }
    }
    func delete(at offsets: IndexSet) { alarms.remove(atOffsets: offsets) }

    private func persist() {
        if let data = try? JSONEncoder().encode(alarms) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
    private func load() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([Alarm].self, from: data) {
            alarms = decoded
        }
    }

    func requestNotificationPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound]) { _, _ in }
    }

    private func scheduleAll() {
        let center = UNUserNotificationCenter.current()
        center.removeAllPendingNotificationRequests()
        for alarm in alarms where alarm.isEnabled {
            let content = UNMutableNotificationContent()
            content.title = alarm.label.isEmpty ? "Alarm" : alarm.label
            content.sound = .default

            let comps = Calendar.current.dateComponents([.hour, .minute], from: alarm.time)

            if alarm.repeatDays.isEmpty {
                var trigger = DateComponents()
                trigger.hour = comps.hour
                trigger.minute = comps.minute
                let req = UNNotificationRequest(identifier: alarm.id.uuidString,
                                                 content: content,
                                                 trigger: UNCalendarNotificationTrigger(dateMatching: trigger, repeats: false))
                center.add(req)
            } else {
                for day in alarm.repeatDays {
                    var trigger = DateComponents()
                    trigger.hour = comps.hour
                    trigger.minute = comps.minute
                    trigger.weekday = day
                    let req = UNNotificationRequest(identifier: "\(alarm.id.uuidString)-\(day)",
                                                     content: content,
                                                     trigger: UNCalendarNotificationTrigger(dateMatching: trigger, repeats: true))
                    center.add(req)
                }
            }
        }
    }
}

// MARK: - Root

enum RootTab: String, CaseIterable {
    case clock = "Clock"
    case alarm = "Alarm"
    case timer = "Timer"
    case stopwatch = "Stopwatch"
    case settings = "Settings"

    var icon: String {
        switch self {
        case .clock: return "clock"
        case .alarm: return "alarm"
        case .timer: return "hourglass"
        case .stopwatch: return "stopwatch"
        case .settings: return "gearshape"
        }
    }
}

struct RootView: View {
    @StateObject private var themeStore = ThemeStore()
    @StateObject private var alarmStore = AlarmStore()
    @State private var tab: RootTab = .clock
    @Environment(\.colorScheme) private var systemScheme

    private var palette: M3Palette { themeStore.palette(for: systemScheme) }

    var body: some View {
        ZStack(alignment: .bottom) {
            palette.surface.ignoresSafeArea()

            Group {
                switch tab {
                case .clock: ClockView(palette: palette)
                case .alarm: AlarmListView(palette: palette, store: alarmStore)
                case .timer: TimerView(palette: palette)
                case .stopwatch: StopwatchView(palette: palette)
                case .settings: SettingsView(themeStore: themeStore, palette: palette)
                }
            }
            .padding(.bottom, 78)

            BottomBar(tab: $tab, palette: palette)
                .padding(.bottom, 10)
        }
        .onAppear { alarmStore.requestNotificationPermission() }
    }
}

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

// MARK: - Clock Tab (analog + digital + world clocks)

struct ClockView: View {
    let palette: M3Palette
    @State private var now = Date()
    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    private let worldClocks: [(label: String, identifier: String)] = [
        ("New York", "America/New_York"),
        ("Tokyo", "Asia/Tokyo"),
        ("Sydney", "Australia/Sydney")
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                AnalogClockFace(date: now, palette: palette)
                    .frame(width: 240, height: 240)
                    .padding(.top, 16)

                Text(digitalString(now))
                    .font(.system(size: 40, weight: .semibold, design: .rounded))
                    .foregroundStyle(palette.onSurface)

                Text(now.formatted(.dateTime.weekday(.wide).day().month(.wide)))
                    .font(.system(size: 16, weight: .medium, design: .rounded))
                    .foregroundStyle(palette.onSurface.opacity(0.6))

                VStack(spacing: 10) {
                    HStack {
                        Text("World Clocks")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(palette.onSurface.opacity(0.6))
                        Spacer()
                    }
                    ForEach(worldClocks, id: \.identifier) { clock in
                        HStack {
                            Text(clock.label)
                                .font(.system(size: 16, weight: .medium, design: .rounded))
                                .foregroundStyle(palette.onSurface)
                            Spacer()
                            Text(worldTime(for: clock.identifier))
                                .font(.system(size: 18, weight: .semibold, design: .rounded))
                                .foregroundStyle(palette.primary)
                        }
                        .padding(16)
                        .background(
                            RoundedRectangle(cornerRadius: 18, style: .continuous)
                                .fill(palette.surfaceVariant)
                        )
                    }
                }
                .padding(.horizontal)
                .padding(.top, 8)
            }
            .padding(.bottom, 20)
        }
        .onReceive(timer) { now = $0 }
    }

    private func digitalString(_ date: Date) -> String {
        let f = DateFormatter()
        f.dateFormat = "h:mm:ss a"
        return f.string(from: date)
    }

    private func worldTime(for identifier: String) -> String {
        let f = DateFormatter()
        f.dateFormat = "h:mm a"
        f.timeZone = TimeZone(identifier: identifier)
        return f.string(from: now)
    }
}

struct AnalogClockFace: View {
    let date: Date
    let palette: M3Palette

    var body: some View {
        let calendar = Calendar.current
        let comps = calendar.dateComponents([.hour, .minute, .second, .nanosecond], from: date)
        let hour = Double(comps.hour ?? 0 % 12)
        let minute = Double(comps.minute ?? 0)
        let second = Double(comps.second ?? 0) + Double(comps.nanosecond ?? 0) / 1_000_000_000

        let hourAngle = (hour.truncatingRemainder(dividingBy: 12) + minute / 60) * 30
        let minuteAngle = (minute + second / 60) * 6
        let secondAngle = second * 6

        ZStack {
            Circle()
                .fill(palette.surfaceVariant)
            Circle()
                .stroke(palette.primary.opacity(0.3), lineWidth: 2)

            ForEach(0..<60) { i in
                Rectangle()
                    .fill(i % 5 == 0 ? palette.onSurface.opacity(0.8) : palette.onSurface.opacity(0.3))
                    .frame(width: i % 5 == 0 ? 3 : 1, height: i % 5 == 0 ? 12 : 6)
                    .offset(y: -108)
                    .rotationEffect(.degrees(Double(i) * 6))
            }

            ClockHand(length: 55, width: 6, color: palette.onSurface)
                .rotationEffect(.degrees(hourAngle))
            ClockHand(length: 85, width: 4, color: palette.onSurface)
                .rotationEffect(.degrees(minuteAngle))
            ClockHand(length: 95, width: 2, color: palette.primary)
                .rotationEffect(.degrees(secondAngle))

            Circle()
                .fill(palette.primary)
                .frame(width: 12, height: 12)
        }
    }
}

struct ClockHand: View {
    let length: CGFloat
    let width: CGFloat
    let color: Color

    var body: some View {
        RoundedRectangle(cornerRadius: width / 2)
            .fill(color)
            .frame(width: width, height: length)
            .offset(y: -length / 2)
    }
}

// MARK: - Alarm Tab

struct AlarmListView: View {
    let palette: M3Palette
    @ObservedObject var store: AlarmStore
    @State private var showEditor = false
    @State private var editingAlarm: Alarm?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 12) {
                    if store.alarms.isEmpty {
                        Text("No alarms yet")
                            .font(.system(size: 16, weight: .medium, design: .rounded))
                            .foregroundStyle(palette.onSurface.opacity(0.5))
                            .padding(.top, 60)
                    } else {
                        ForEach(store.alarms.sorted(by: { $0.time < $1.time })) { alarm in
                            AlarmRow(alarm: alarm, palette: palette, store: store)
                                .onTapGesture {
                                    editingAlarm = alarm
                                    showEditor = true
                                }
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Alarms")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        editingAlarm = nil
                        showEditor = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .foregroundStyle(palette.primary)
                    }
                }
            }
            .sheet(isPresented: $showEditor) {
                AlarmEditorView(palette: palette, store: store, existing: editingAlarm)
            }
        }
    }
}

struct AlarmRow: View {
    let alarm: Alarm
    let palette: M3Palette
    @ObservedObject var store: AlarmStore

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(alarm.time.formatted(date: .omitted, time: .shortened))
                    .font(.system(size: 28, weight: .semibold, design: .rounded))
                    .foregroundStyle(alarm.isEnabled ? palette.onSurface : palette.onSurface.opacity(0.4))
                Text(alarm.label.isEmpty ? repeatLabel() : alarm.label)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(palette.onSurface.opacity(0.5))
            }
            Spacer()
            Toggle("", isOn: Binding(
                get: { alarm.isEnabled },
                set: { newValue in
                    var updated = alarm
                    updated.isEnabled = newValue
                    store.update(updated)
                }
            ))
            .labelsHidden()
            .tint(palette.primary)
        }
        .padding(18)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(palette.surfaceVariant)
        )
    }

    private func repeatLabel() -> String {
        if alarm.repeatDays.isEmpty { return "Once" }
        let symbols = ["", "S", "M", "T", "W", "T", "F", "S"]
        return alarm.repeatDays.sorted().map { symbols[$0] }.joined(separator: " ")
    }
}

struct AlarmEditorView: View {
    let palette: M3Palette
    @ObservedObject var store: AlarmStore
    var existing: Alarm?
    @Environment(\.dismiss) private var dismiss

    @State private var time: Date = Date()
    @State private var label: String = ""
    @State private var repeatDays: Set<Int> = []

    private let dayLabels = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"]

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    DatePicker("Time", selection: $time, displayedComponents: .hourAndMinute)
                        .datePickerStyle(.wheel)
                }
                Section("Label") {
                    TextField("Alarm label", text: $label)
                }
                Section("Repeat") {
                    HStack {
                        ForEach(1...7, id: \.self) { day in
                            Button {
                                if repeatDays.contains(day) { repeatDays.remove(day) } else { repeatDays.insert(day) }
                            } label: {
                                Text(dayLabels[day - 1].prefix(1))
                                    .font(.system(size: 14, weight: .semibold))
                                    .frame(width: 32, height: 32)
                                    .background(Circle().fill(repeatDays.contains(day) ? palette.primary : palette.surfaceVariant))
                                    .foregroundStyle(repeatDays.contains(day) ? palette.onPrimary : palette.onSurface)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                if existing != nil {
                    Section {
                        Button("Delete Alarm", role: .destructive) {
                            if let existing { store.alarms.removeAll { $0.id == existing.id } }
                            dismiss()
                        }
                    }
                }
            }
            .navigationTitle(existing == nil ? "New Alarm" : "Edit Alarm")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        var alarm = existing ?? Alarm(time: time, label: label)
                        alarm.time = time
                        alarm.label = label
                        alarm.repeatDays = repeatDays
                        if existing != nil { store.update(alarm) } else { store.add(alarm) }
                        dismiss()
                    }
                }
            }
            .onAppear {
                if let existing {
                    time = existing.time
                    label = existing.label
                    repeatDays = existing.repeatDays
                }
            }
        }
    }
}

// MARK: - Timer Tab

final class CountdownTimer: ObservableObject {
    @Published var remaining: TimeInterval = 0
    @Published var isRunning = false
    private var totalDuration: TimeInterval = 0
    private var timer: Timer?
    private var endDate: Date?

    func start(duration: TimeInterval) {
        totalDuration = duration
        remaining = duration
        endDate = Date().addingTimeInterval(duration)
        isRunning = true
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            self?.tick()
        }
    }

    func pause() {
        isRunning = false
        timer?.invalidate()
    }

    func resume() {
        guard remaining > 0 else { return }
        endDate = Date().addingTimeInterval(remaining)
        isRunning = true
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            self?.tick()
        }
    }

    func reset() {
        timer?.invalidate()
        isRunning = false
        remaining = 0
        totalDuration = 0
    }

    var progress: Double {
        totalDuration > 0 ? remaining / totalDuration : 0
    }

    private func tick() {
        guard let endDate else { return }
        remaining = max(0, endDate.timeIntervalSinceNow)
        if remaining <= 0 {
            pause()
            UINotificationFeedbackGenerator().notificationOccurred(.success)
        }
    }
}

struct TimerView: View {
    let palette: M3Palette
    @StateObject private var countdown = CountdownTimer()
    @State private var minutesInput: Double = 5

    var body: some View {
        VStack(spacing: 28) {
            Spacer(minLength: 20)

            ZStack {
                Circle()
                    .stroke(palette.surfaceVariant, lineWidth: 14)
                Circle()
                    .trim(from: 0, to: countdown.progress)
                    .stroke(palette.primary, style: StrokeStyle(lineWidth: 14, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                    .animation(.linear(duration: 0.1), value: countdown.progress)

                Text(formatted(countdown.remaining))
                    .font(.system(size: 44, weight: .semibold, design: .rounded))
                    .foregroundStyle(palette.onSurface)
            }
            .frame(width: 240, height: 240)

            if !countdown.isRunning && countdown.remaining == 0 {
                VStack(spacing: 12) {
                    Text("\(Int(minutesInput)) min")
                        .font(.system(size: 18, weight: .medium, design: .rounded))
                        .foregroundStyle(palette.onSurface.opacity(0.7))
                    Slider(value: $minutesInput, in: 1...60, step: 1)
                        .tint(palette.primary)
                        .padding(.horizontal, 40)
                }
            }

            HStack(spacing: 20) {
                if countdown.remaining > 0 {
                    Button {
                        countdown.isRunning ? countdown.pause() : countdown.resume()
                    } label: {
                        Text(countdown.isRunning ? "Pause" : "Resume")
                            .font(.system(size: 16, weight: .semibold, design: .rounded))
                            .foregroundStyle(palette.onPrimary)
                            .frame(width: 120, height: 52)
                            .background(RoundedRectangle(cornerRadius: 26).fill(palette.primary))
                    }
                    Button {
                        countdown.reset()
                    } label: {
                        Text("Reset")
                            .font(.system(size: 16, weight: .semibold, design: .rounded))
                            .foregroundStyle(palette.onSecondaryContainer)
                            .frame(width: 120, height: 52)
                            .background(RoundedRectangle(cornerRadius: 26).fill(palette.secondaryContainer))
                    }
                } else {
                    Button {
                        countdown.start(duration: minutesInput * 60)
                    } label: {
                        Text("Start")
                            .font(.system(size: 16, weight: .semibold, design: .rounded))
                            .foregroundStyle(palette.onPrimary)
                            .frame(width: 160, height: 52)
                            .background(RoundedRectangle(cornerRadius: 26).fill(palette.primary))
                    }
                }
            }

            Spacer()
        }
    }

    private func formatted(_ interval: TimeInterval) -> String {
        let total = Int(interval.rounded())
        let m = total / 60
        let s = total % 60
        return String(format: "%02d:%02d", m, s)
    }
}

// MARK: - Stopwatch Tab

final class Stopwatch: ObservableObject {
    @Published var elapsed: TimeInterval = 0
    @Published var isRunning = false
    @Published var laps: [TimeInterval] = []
    private var timer: Timer?
    private var startDate: Date?
    private var accumulated: TimeInterval = 0

    func start() {
        startDate = Date()
        isRunning = true
        timer = Timer.scheduledTimer(withTimeInterval: 0.03, repeats: true) { [weak self] _ in
            guard let self, let startDate = self.startDate else { return }
            self.elapsed = self.accumulated + Date().timeIntervalSince(startDate)
        }
    }

    func pause() {
        isRunning = false
        timer?.invalidate()
        accumulated = elapsed
    }

    func lap() {
        laps.insert(elapsed, at: 0)
    }

    func reset() {
        timer?.invalidate()
        isRunning = false
        elapsed = 0
        accumulated = 0
        laps = []
    }
}

struct StopwatchView: View {
    let palette: M3Palette
    @StateObject private var stopwatch = Stopwatch()

    var body: some View {
        VStack(spacing: 24) {
            Spacer(minLength: 20)

            Text(formatted(stopwatch.elapsed))
                .font(.system(size: 52, weight: .semibold, design: .rounded))
                .foregroundStyle(palette.onSurface)
                .monospacedDigit()

            HStack(spacing: 20) {
                Button {
                    stopwatch.isRunning ? stopwatch.lap() : stopwatch.reset()
                } label: {
                    Text(stopwatch.isRunning ? "Lap" : "Reset")
                        .font(.system(size: 16, weight: .semibold, design: .rounded))
                        .foregroundStyle(palette.onSecondaryContainer)
                        .frame(width: 110, height: 52)
                        .background(RoundedRectangle(cornerRadius: 26).fill(palette.secondaryContainer))
                }

                Button {
                    stopwatch.isRunning ? stopwatch.pause() : stopwatch.start()
                } label: {
                    Text(stopwatch.isRunning ? "Stop" : "Start")
                        .font(.system(size: 16, weight: .semibold, design: .rounded))
                        .foregroundStyle(palette.onPrimary)
                        .frame(width: 110, height: 52)
                        .background(RoundedRectangle(cornerRadius: 26).fill(palette.primary))
                }
            }

            if !stopwatch.laps.isEmpty {
                ScrollView {
                    VStack(spacing: 8) {
                        ForEach(Array(stopwatch.laps.enumerated()), id: \.offset) { idx, lap in
                            HStack {
                                Text("Lap \(stopwatch.laps.count - idx)")
                                    .foregroundStyle(palette.onSurface.opacity(0.6))
                                Spacer()
                                Text(formatted(lap))
                                    .foregroundStyle(palette.onSurface)
                                    .monospacedDigit()
                            }
                            .font(.system(size: 15, weight: .medium, design: .rounded))
                            .padding(.horizontal, 16)
                            .padding(.vertical, 10)
                            .background(RoundedRectangle(cornerRadius: 14).fill(palette.surfaceVariant))
                        }
                    }
                    .padding(.horizontal)
                }
            }

            Spacer()
        }
    }

    private func formatted(_ interval: TimeInterval) -> String {
        let m = Int(interval) / 60
        let s = Int(interval) % 60
        let ms = Int((interval.truncatingRemainder(dividingBy: 1)) * 100)
        return String(format: "%02d:%02d.%02d", m, s, ms)
    }
}

// MARK: - Settings Tab

struct SettingsView: View {
    @ObservedObject var themeStore: ThemeStore
    let palette: M3Palette
    @AppStorage("clock.theme") private var themeRaw: String = AppTheme.system.rawValue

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
                                    Circle()
                                        .fill(optionPalette.primary)
                                        .frame(width: 36, height: 36)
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
            }
            .padding()
        }
    }
}
