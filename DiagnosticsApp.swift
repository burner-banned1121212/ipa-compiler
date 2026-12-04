import SwiftUI
import UIKit

// MARK: - App Entry

@main
struct DiagnosticsApp: App {
    var body: some Scene {
        WindowGroup {
            RootTabView()
        }
    }
}

// MARK: - Root Tab View (bottom bar)

struct RootTabView: View {
    var body: some View {
        TabView {
            DeviceOverviewView()
                .tabItem { Label("Device", systemImage: "iphone") }

            StorageView()
                .tabItem { Label("Storage", systemImage: "internaldrive") }

            BatteryView()
                .tabItem { Label("Battery", systemImage: "battery.100") }

            AboutView()
                .tabItem { Label("About", systemImage: "info.circle") }
        }
    }
}

// MARK: - Device Overview

struct DeviceOverviewView: View {
    @State private var uptime: TimeInterval = ProcessInfo.processInfo.systemUptime
    @State private var memoryUsedMB: Double = 0
    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        NavigationStack {
            List {
                Section("System") {
                    InfoRow(label: "Device Name", value: UIDevice.current.name)
                    InfoRow(label: "Model", value: UIDevice.current.model)
                    InfoRow(label: "System", value: "\(UIDevice.current.systemName) \(UIDevice.current.systemVersion)")
                    InfoRow(label: "Identifier", value: deviceIdentifier())
                }

                Section("Runtime") {
                    InfoRow(label: "Uptime", value: formattedUptime(uptime))
                    InfoRow(label: "Active Processors", value: "\(ProcessInfo.processInfo.activeProcessorCount)")
                    InfoRow(label: "Physical Memory", value: formattedBytes(Int64(ProcessInfo.processInfo.physicalMemory)))
                    InfoRow(label: "App Memory Use", value: String(format: "%.1f MB", memoryUsedMB))
                }

                Section("Thermal & Power") {
                    InfoRow(label: "Thermal State", value: thermalStateLabel())
                    InfoRow(label: "Low Power Mode", value: ProcessInfo.processInfo.isLowPowerModeEnabled ? "On" : "Off")
                }
            }
            .navigationTitle("Device")
            .onReceive(timer) { _ in
                uptime = ProcessInfo.processInfo.systemUptime
                memoryUsedMB = currentAppMemoryUsageMB()
            }
            .onAppear {
                memoryUsedMB = currentAppMemoryUsageMB()
            }
        }
    }

    private func deviceIdentifier() -> String {
        UIDevice.current.identifierForVendor?.uuidString ?? "Unavailable"
    }

    private func formattedUptime(_ interval: TimeInterval) -> String {
        let formatter = DateComponentsFormatter()
        formatter.allowedUnits = [.day, .hour, .minute, .second]
        formatter.unitsStyle = .abbreviated
        return formatter.string(from: interval) ?? "–"
    }

    private func thermalStateLabel() -> String {
        switch ProcessInfo.processInfo.thermalState {
        case .nominal: return "Nominal"
        case .fair: return "Fair"
        case .serious: return "Serious"
        case .critical: return "Critical"
        @unknown default: return "Unknown"
        }
    }

    private func currentAppMemoryUsageMB() -> Double {
        var info = mach_task_basic_info()
        var count = mach_msg_type_number_t(MemoryLayout<mach_task_basic_info>.size) / 4
        let result: kern_return_t = withUnsafeMutablePointer(to: &info) {
            $0.withMemoryRebound(to: integer_t.self, capacity: Int(count)) {
                task_info(mach_task_self_, task_flavor_t(MACH_TASK_BASIC_INFO), $0, &count)
            }
        }
        guard result == KERN_SUCCESS else { return 0 }
        return Double(info.resident_size) / 1024.0 / 1024.0
    }
}

// MARK: - Storage

struct StorageView: View {
    @State private var totalCapacity: Int64 = 0
    @State private var availableCapacity: Int64 = 0

    private var usedCapacity: Int64 { max(totalCapacity - availableCapacity, 0) }
    private var usedFraction: Double {
        guard totalCapacity > 0 else { return 0 }
        return Double(usedCapacity) / Double(totalCapacity)
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("Used")
                            Spacer()
                            Text(formattedBytes(usedCapacity))
                                .foregroundStyle(.secondary)
                        }
                        ProgressView(value: usedFraction)
                            .tint(usedFraction > 0.9 ? .red : .accentColor)
                        HStack {
                            Text("Free")
                            Spacer()
                            Text(formattedBytes(availableCapacity))
                                .foregroundStyle(.secondary)
                        }
                    }
                    .padding(.vertical, 4)
                }

                Section("Capacity") {
                    InfoRow(label: "Total", value: formattedBytes(totalCapacity))
                    InfoRow(label: "Used", value: formattedBytes(usedCapacity))
                    InfoRow(label: "Available", value: formattedBytes(availableCapacity))
                    InfoRow(label: "Used %", value: String(format: "%.1f%%", usedFraction * 100))
                }
            }
            .navigationTitle("Storage")
            .onAppear(perform: refresh)
            .refreshable { refresh() }
        }
    }

    private func refresh() {
        let fileURL = URL(fileURLWithPath: NSHomeDirectory())
        do {
            let values = try fileURL.resourceValues(forKeys: [
                .volumeTotalCapacityKey,
                .volumeAvailableCapacityForImportantUsageKey
            ])
            totalCapacity = Int64(values.volumeTotalCapacity ?? 0)
            availableCapacity = values.volumeAvailableCapacityForImportantUsage ?? 0
        } catch {
            totalCapacity = 0
            availableCapacity = 0
        }
    }
}

// MARK: - Battery

struct BatteryView: View {
    @State private var batteryLevel: Float = -1
    @State private var batteryState: UIDevice.BatteryState = .unknown
    private let timer = Timer.publish(every: 2, on: .main, in: .common).autoconnect()

    var body: some View {
        NavigationStack {
            List {
                Section {
                    VStack(spacing: 10) {
                        Image(systemName: batteryIcon())
                            .font(.system(size: 48))
                            .foregroundStyle(batteryColor())
                        Text(batteryLevel >= 0 ? "\(Int(batteryLevel * 100))%" : "Unavailable")
                            .font(.title.bold())
                        Text(batteryStateLabel())
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                }

                Section("Details") {
                    InfoRow(label: "Level", value: batteryLevel >= 0 ? "\(Int(batteryLevel * 100))%" : "N/A")
                    InfoRow(label: "State", value: batteryStateLabel())
                    InfoRow(label: "Low Power Mode", value: ProcessInfo.processInfo.isLowPowerModeEnabled ? "Enabled" : "Disabled")
                }

                Section {
                    Text("Battery health and cycle count are not exposed by public iOS APIs, so they can't be shown here.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Battery")
            .onAppear(perform: startMonitoring)
            .onReceive(timer) { _ in refresh() }
        }
    }

    private func startMonitoring() {
        UIDevice.current.isBatteryMonitoringEnabled = true
        refresh()
    }

    private func refresh() {
        batteryLevel = UIDevice.current.batteryLevel
        batteryState = UIDevice.current.batteryState
    }

    private func batteryStateLabel() -> String {
        switch batteryState {
        case .charging: return "Charging"
        case .full: return "Full"
        case .unplugged: return "Unplugged"
        case .unknown: return "Unknown"
        @unknown default: return "Unknown"
        }
    }

    private func batteryIcon() -> String {
        if batteryState == .charging { return "battery.100.bolt" }
        guard batteryLevel >= 0 else { return "battery.0" }
        switch batteryLevel {
        case ..<0.25: return "battery.25"
        case ..<0.5: return "battery.50"
        case ..<0.75: return "battery.75"
        default: return "battery.100"
        }
    }

    private func batteryColor() -> Color {
        if batteryState == .charging { return .green }
        guard batteryLevel >= 0 else { return .secondary }
        return batteryLevel < 0.2 ? .red : .primary
    }
}

// MARK: - About

struct AboutView: View {
    private var appVersion: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "1.0"
    }
    private var buildNumber: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? "1"
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    VStack(spacing: 8) {
                        Image(systemName: "waveform.path.ecg")
                            .font(.system(size: 44))
                            .foregroundStyle(.tint)
                        Text("Diagnostics")
                            .font(.title2.bold())
                        Text("Version \(appVersion) (\(buildNumber))")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                }

                Section("About") {
                    Text("Diagnostics reads publicly available system information — device details, storage capacity, and battery status — directly from standard iOS APIs. No data leaves your device.")
                        .font(.subheadline)
                }

                Section("Permissions & Privacy") {
                    InfoRow(label: "Network Access", value: "None")
                    InfoRow(label: "Data Collected", value: "None")
                }

                Section {
                    InfoRow(label: "Built with", value: "SwiftUI")
                    InfoRow(label: "Minimum iOS", value: "16.0")
                }
            }
            .navigationTitle("About")
        }
    }
}

// MARK: - Shared Components & Helpers

struct InfoRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(label)
            Spacer()
            Text(value)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.trailing)
        }
    }
}

func formattedBytes(_ bytes: Int64) -> String {
    let formatter = ByteCountFormatter()
    formatter.countStyle = .file
    return formatter.string(fromByteCount: bytes)
}
