import SwiftUI
import Network
import CoreMotion
import Combine

@main
struct DiagnosticsApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

// MARK: - Diagnostics ViewModel
@MainActor
class DiagnosticsMonitor: ObservableObject {
    // Device & System
    @Published var deviceModel: String = UIDevice.current.model
    @Published var osVersion: String = UIDevice.current.systemVersion
    @Published var uptime: String = "Calculating..."
    @Published var thermalState: String = "Nominal"
    @Published var isLowPowerMode: Bool = ProcessInfo.processInfo.isLowPowerModeEnabled
    
    // Battery & Storage
    @Published var batteryLevel: String = "Unknown"
    @Published var batteryState: String = "Unknown"
    @Published var freeStorage: String = "Calculating..."
    @Published var totalStorage: String = "Calculating..."
    
    // Network
    @Published var networkStatus: String = "Checking..."
    @Published var connectionType: String = "None"
    @Published var isExpensive: Bool = false
    
    // Motion Sensors
    @Published var accelData: String = "Waiting..."
    @Published var gyroData: String = "Waiting..."
    
    private let networkMonitor = NWPathMonitor()
    private let motionManager = CMMotionManager()
    private var timer: Timer?
    
    init() {
        UIDevice.current.isBatteryMonitoringEnabled = true
        startMonitoring()
    }
    
    func startMonitoring() {
        updateStaticAndPeriodicStats()
        startNetworkMonitor()
        startMotionSensors()
        
        // Refresh uptime, battery, and thermals every second
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            Task { @MainActor in
                self?.updateStaticAndPeriodicStats()
            }
        }
    }
    
    private func updateStaticAndPeriodicStats() {
        // Uptime
        let seconds = Int(ProcessInfo.processInfo.systemUptime)
        let days = seconds / 86400
        let hours = (seconds % 86400) / 3600
        let minutes = (seconds % 3600) / 60
        let secs = seconds % 60
        uptime = "\(days)d \(hours)h \(minutes)m \(secs)s"
        
        // Thermal State
        switch ProcessInfo.processInfo.thermalState {
        case .nominal: thermalState = "Normal (Cool)"
        case .fair: thermalState = "Fair (Slightly Warm)"
        case .serious: thermalState = "Serious (Hot)"
        case .critical: thermalState = "Critical (Throttling)"
        @unknown default: thermalState = "Unknown"
        }
        
        // Low Power Mode
        isLowPowerMode = ProcessInfo.processInfo.isLowPowerModeEnabled
        
        // Battery
        let level = UIDevice.current.batteryLevel
        batteryLevel = level < 0 ? "Simulator / N/A" : "\(Int(level * 100))%"
        
        switch UIDevice.current.batteryState {
        case .charging: batteryState = "Charging"
        case .full: batteryState = "Full"
        case .unplugged: batteryState = "Unplugged"
        default: batteryState = "Unknown"
        }
        
        // Storage
        if let attrs = try? FileManager.default.attributesOfFileSystem(forPath: NSHomeDirectory()),
           let freeSize = attrs[.systemFreeSize] as? Int64,
           let totalSize = attrs[.systemSize] as? Int64 {
            freeStorage = ByteCountFormatter.string(fromByteCount: freeSize, countStyle: .file)
            totalStorage = ByteCountFormatter.string(fromByteCount: totalSize, countStyle: .file)
        }
    }
    
    private func startNetworkMonitor() {
        networkMonitor.pathUpdateHandler = { [weak self] path in
            Task { @MainActor in
                self?.networkStatus = path.status == .satisfied ? "Connected" : "Offline"
                self?.isExpensive = path.isExpensive
                
                if path.usesInterfaceType(.wifi) {
                    self?.connectionType = "Wi-Fi"
                } else if path.usesInterfaceType(.cellular) {
                    self?.connectionType = "Cellular"
                } else if path.usesInterfaceType(.wiredEthernet) {
                    self?.connectionType = "Ethernet"
                } else {
                    self?.connectionType = "Other / None"
                }
            }
        }
        networkMonitor.start(queue: DispatchQueue.global(qos: .background))
    }
    
    private func startMotionSensors() {
        if motionManager.isAccelerometerAvailable {
            motionManager.accelerometerUpdateInterval = 0.2
            motionManager.startAccelerometerUpdates(to: .main) { [weak self] data, _ in
                guard let data = data else { return }
                self?.accelData = String(format: "X: %.2f  Y: %.2f  Z: %.2f", data.acceleration.x, data.acceleration.y, data.acceleration.z)
            }
        } else {
            accelData = "Unavailable"
        }
        
        if motionManager.isGyroAvailable {
            motionManager.gyroUpdateInterval = 0.2
            motionManager.startGyroUpdates(to: .main) { [weak self] data, _ in
                guard let data = data else { return }
                self?.gyroData = String(format: "X: %.2f  Y: %.2f  Z: %.2f", data.rotationRate.x, data.rotationRate.y, data.rotationRate.z)
            }
        } else {
            gyroData = "Unavailable"
        }
    }
}

// MARK: - Main UI
struct ContentView: View {
    @StateObject private var monitor = DiagnosticsMonitor()
    
    var body: some View {
        NavigationStack {
            List {
                Section("System & Uptime") {
                    StatRow(label: "Device", value: "\(monitor.deviceModel) (iOS \(monitor.osVersion))")
                    StatRow(label: "Uptime (No Reboot)", value: monitor.uptime)
                    StatRow(label: "Thermal State", value: monitor.thermalState)
                    StatRow(label: "Low Power Mode", value: monitor.isLowPowerMode ? "Enabled" : "Off")
                }
                
                Section("Battery & Storage") {
                    StatRow(label: "Battery Level", value: monitor.batteryLevel)
                    StatRow(label: "Power State", value: monitor.batteryState)
                    StatRow(label: "Available Storage", value: "\(monitor.freeStorage) / \(monitor.totalStorage)")
                }
                
                Section("Network Diagnostics") {
                    StatRow(label: "Status", value: monitor.networkStatus)
                    StatRow(label: "Interface", value: monitor.connectionType)
                    StatRow(label: "Metered / Hotspot", value: monitor.isExpensive ? "Yes" : "No")
                }
                
                Section("Live Hardware Sensors") {
                    StatRow(label: "Accelerometer", value: monitor.accelData)
                    StatRow(label: "Gyroscope", value: monitor.gyroData)
                }
            }
            .navigationTitle("Live Diagnostics")
        }
    }
}

struct StatRow: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack {
            Text(label)
                .foregroundStyle(.secondary)
            Spacer()
            Text(value)
                .fontWeight(.medium)
                .multilineTextAlignment(.trailing)
        }
    }
}