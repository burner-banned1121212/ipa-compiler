import SwiftUI

// MARK: - App Entry

@main
struct MaterialCalcApp: App {
    var body: some Scene {
        WindowGroup {
            CalculatorView()
        }
    }
}

// MARK: - Material 3 Color Tokens (Expressive-style palette)

struct M3Palette {
    var primary: Color
    var onPrimary: Color
    var primaryContainer: Color
    var onPrimaryContainer: Color
    var secondaryContainer: Color
    var onSecondaryContainer: Color
    var surface: Color
    var onSurface: Color
    var surfaceVariant: Color

    static let dynamicPurple = M3Palette(
        primary: Color(hex: "D0BCFF"),
        onPrimary: Color(hex: "381E72"),
        primaryContainer: Color(hex: "4F378B"),
        onPrimaryContainer: Color(hex: "EADDFF"),
        secondaryContainer: Color(hex: "4A4458"),
        onSecondaryContainer: Color(hex: "E8DEF8"),
        surface: Color(hex: "141218"),
        onSurface: Color(hex: "E6E0E9"),
        surfaceVariant: Color(hex: "1D1B20")
    )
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

// MARK: - Calculator Engine

enum CalcOp: String {
    case add = "+", subtract = "−", multiply = "×", divide = "÷"
}

final class CalculatorEngine: ObservableObject {
    @Published var displayValue: String = "0"
    @Published var expressionPreview: String = ""

    private var currentValue: Double = 0
    private var storedValue: Double = 0
    private var pendingOp: CalcOp?
    private var isTypingNumber = false
    private var justEvaluated = false

    func input(digit: String) {
        if justEvaluated {
            displayValue = digit == "." ? "0." : digit
            expressionPreview = ""
            justEvaluated = false
            isTypingNumber = true
            return
        }
        if digit == "." {
            if !isTypingNumber {
                displayValue = "0."
                isTypingNumber = true
            } else if !displayValue.contains(".") {
                displayValue += "."
            }
            return
        }
        if !isTypingNumber || displayValue == "0" {
            displayValue = digit
            isTypingNumber = true
        } else {
            if displayValue.count < 12 {
                displayValue += digit
            }
        }
    }

    func input(op: CalcOp) {
        if let pending = pendingOp, isTypingNumber {
            evaluate(showResult: false)
            pendingOp = pending == nil ? op : op
        }
        storedValue = Double(displayValue) ?? currentValue
        pendingOp = op
        expressionPreview = "\(formatted(storedValue)) \(op.rawValue)"
        isTypingNumber = false
        justEvaluated = false
    }

    func evaluate(showResult: Bool = true) {
        guard let op = pendingOp else { return }
        let rhs = Double(displayValue) ?? 0
        var result: Double = 0
        switch op {
        case .add: result = storedValue + rhs
        case .subtract: result = storedValue - rhs
        case .multiply: result = storedValue * rhs
        case .divide: result = rhs == 0 ? .nan : storedValue / rhs
        }
        if showResult {
            expressionPreview = "\(formatted(storedValue)) \(op.rawValue) \(formatted(rhs)) ="
            pendingOp = nil
            justEvaluated = true
        }
        currentValue = result
        displayValue = result.isNaN ? "Error" : formatted(result)
    }

    func toggleSign() {
        guard let value = Double(displayValue), value != 0 else { return }
        displayValue = formatted(-value)
    }

    func percent() {
        guard let value = Double(displayValue) else { return }
        displayValue = formatted(value / 100)
    }

    func clear() {
        displayValue = "0"
        expressionPreview = ""
        currentValue = 0
        storedValue = 0
        pendingOp = nil
        isTypingNumber = false
        justEvaluated = false
    }

    private func formatted(_ value: Double) -> String {
        if value.isNaN { return "Error" }
        if value == value.rounded() && abs(value) < 1e12 {
            return String(format: "%.0f", value)
        }
        var str = String(format: "%.8f", value)
        while str.hasSuffix("0") { str.removeLast() }
        if str.hasSuffix(".") { str.removeLast() }
        return str
    }
}

// MARK: - Button Model

enum CalcKey: Identifiable {
    case digit(String)
    case dot
    case op(CalcOp)
    case equals
    case clear
    case sign
    case percent

    var id: String {
        switch self {
        case .digit(let d): return d
        case .dot: return "."
        case .op(let o): return o.rawValue
        case .equals: return "="
        case .clear: return "C"
        case .sign: return "±"
        case .percent: return "%"
        }
    }

    var label: String { id }
}

// MARK: - Calculator View

struct CalculatorView: View {
    @StateObject private var engine = CalculatorEngine()
    private let palette = M3Palette.dynamicPurple

    private let rows: [[CalcKey]] = [
        [.clear, .sign, .percent, .op(.divide)],
        [.digit("7"), .digit("8"), .digit("9"), .op(.multiply)],
        [.digit("4"), .digit("5"), .digit("6"), .op(.subtract)],
        [.digit("1"), .digit("2"), .digit("3"), .op(.add)],
        [.digit("0"), .dot, .equals]
    ]

    var body: some View {
        GeometryReader { geo in
            VStack(spacing: 0) {
                Spacer(minLength: 0)

                // Display
                VStack(alignment: .trailing, spacing: 8) {
                    Text(engine.expressionPreview)
                        .font(.system(size: 20, weight: .medium, design: .rounded))
                        .foregroundStyle(palette.onSurface.opacity(0.6))
                        .lineLimit(1)
                        .minimumScaleFactor(0.6)

                    Text(engine.displayValue)
                        .font(.system(size: 64, weight: .medium, design: .rounded))
                        .foregroundStyle(palette.onSurface)
                        .lineLimit(1)
                        .minimumScaleFactor(0.4)
                }
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding(.horizontal, 28)
                .padding(.bottom, 24)

                // Keypad
                VStack(spacing: 12) {
                    ForEach(Array(rows.enumerated()), id: \.offset) { _, row in
                        HStack(spacing: 12) {
                            ForEach(row) { key in
                                CalcButton(
                                    key: key,
                                    palette: palette,
                                    wide: key.id == "0"
                                ) {
                                    handle(key)
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal, 12)
                .padding(.bottom, max(geo.safeAreaInsets.bottom, 16))
            }
        }
        .background(palette.surface.ignoresSafeArea())
    }

    private func handle(_ key: CalcKey) {
        let generator = UIImpactFeedbackGenerator(style: .light)
        generator.impactOccurred()

        switch key {
        case .digit(let d): engine.input(digit: d)
        case .dot: engine.input(digit: ".")
        case .op(let o): engine.input(op: o)
        case .equals: engine.evaluate()
        case .clear: engine.clear()
        case .sign: engine.toggleSign()
        case .percent: engine.percent()
        }
    }
}

// MARK: - Calc Button (M3 pill-shaped expressive key)

struct CalcButton: View {
    let key: CalcKey
    let palette: M3Palette
    var wide: Bool = false
    let action: () -> Void

    @State private var pressed = false

    private var isOperator: Bool {
        if case .op = key { return true }
        if case .equals = key { return true }
        return false
    }

    private var isFunction: Bool {
        switch key {
        case .clear, .sign, .percent: return true
        default: return false
        }
    }

    private var background: Color {
        if isOperator { return palette.primary }
        if isFunction { return palette.secondaryContainer }
        return palette.surfaceVariant
    }

    private var foreground: Color {
        if isOperator { return palette.onPrimary }
        if isFunction { return palette.onSecondaryContainer }
        return palette.onSurface
    }

    var body: some View {
        Button(action: action) {
            Text(key.label)
                .font(.system(size: 28, weight: .medium, design: .rounded))
                .foregroundStyle(foreground)
                .frame(maxWidth: .infinity)
                .frame(height: 76)
                .frame(width: wide ? nil : nil)
        }
        .frame(maxWidth: wide ? .infinity : nil)
        .background(
            RoundedRectangle(cornerRadius: pressed ? 24 : 38, style: .continuous)
                .fill(background)
                .animation(.spring(response: 0.3, dampingFraction: 0.6), value: pressed)
        )
        .scaleEffect(pressed ? 0.94 : 1.0)
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in pressed = true }
                .onEnded { _ in pressed = false }
        )
    }
}
