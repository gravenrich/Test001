import Foundation

enum CalculatorButton: String {
    case zero = "0"
    case one = "1"
    case two = "2"
    case three = "3"
    case four = "4"
    case five = "5"
    case six = "6"
    case seven = "7"
    case eight = "8"
    case nine = "9"
    case dot = "."
    case add = "+"
    case subtract = "−"
    case multiply = "×"
    case divide = "÷"
    case equals = "="
    case clear = "AC"
    case toggleSign = "+/−"
    case percent = "%"

    var buttonColor: String {
        switch self {
        case .add, .subtract, .multiply, .divide, .equals:
            return "orange"
        case .clear, .toggleSign, .percent:
            return "lightGray"
        default:
            return "darkGray"
        }
    }
}

enum Operation {
    case add, subtract, multiply, divide, none
}

class CalculatorViewModel: ObservableObject {
    @Published var displayValue: String = "0"

    private var currentValue: Double = 0
    private var previousValue: Double = 0
    private var currentOperation: Operation = .none
    private var shouldResetDisplay = false
    private var hasDecimalPoint = false

    func buttonTapped(_ button: CalculatorButton) {
        switch button {
        case .clear:
            reset()

        case .toggleSign:
            toggleSign()

        case .percent:
            applyPercent()

        case .add:
            setOperation(.add)

        case .subtract:
            setOperation(.subtract)

        case .multiply:
            setOperation(.multiply)

        case .divide:
            setOperation(.divide)

        case .equals:
            calculateResult()

        case .dot:
            addDecimalPoint()

        default:
            appendDigit(button.rawValue)
        }
    }

    private func reset() {
        displayValue = "0"
        currentValue = 0
        previousValue = 0
        currentOperation = .none
        shouldResetDisplay = false
        hasDecimalPoint = false
    }

    private func toggleSign() {
        if let value = Double(displayValue) {
            let toggled = -value
            displayValue = formatResult(toggled)
            currentValue = toggled
        }
    }

    private func applyPercent() {
        if let value = Double(displayValue) {
            let result = value / 100
            displayValue = formatResult(result)
            currentValue = result
        }
    }

    private func appendDigit(_ digit: String) {
        if shouldResetDisplay {
            displayValue = digit
            hasDecimalPoint = false
            shouldResetDisplay = false
        } else {
            if displayValue == "0" && digit != "." {
                displayValue = digit
            } else {
                if displayValue.count < 9 {
                    displayValue += digit
                }
            }
        }
        currentValue = Double(displayValue) ?? 0
    }

    private func addDecimalPoint() {
        if shouldResetDisplay {
            displayValue = "0."
            hasDecimalPoint = true
            shouldResetDisplay = false
            return
        }
        if !hasDecimalPoint {
            displayValue += "."
            hasDecimalPoint = true
        }
    }

    private func setOperation(_ operation: Operation) {
        previousValue = Double(displayValue) ?? 0
        currentOperation = operation
        shouldResetDisplay = true
        hasDecimalPoint = false
    }

    private func calculateResult() {
        let rightValue = Double(displayValue) ?? 0
        var result: Double = 0

        switch currentOperation {
        case .add:
            result = previousValue + rightValue
        case .subtract:
            result = previousValue - rightValue
        case .multiply:
            result = previousValue * rightValue
        case .divide:
            if rightValue != 0 {
                result = previousValue / rightValue
            } else {
                displayValue = "Error"
                currentOperation = .none
                shouldResetDisplay = true
                return
            }
        case .none:
            return
        }

        displayValue = formatResult(result)
        currentValue = result
        previousValue = result
        currentOperation = .none
        shouldResetDisplay = true
        hasDecimalPoint = displayValue.contains(".")
    }

    private func formatResult(_ value: Double) -> String {
        if value.truncatingRemainder(dividingBy: 1) == 0 && !value.isInfinite {
            let intValue = Int(value)
            let formatted = "\(intValue)"
            if formatted.count > 9 {
                return String(format: "%.3e", value)
            }
            return formatted
        } else {
            let formatted = String(format: "%.8g", value)
            if formatted.count > 9 {
                return String(format: "%.3e", value)
            }
            return formatted
        }
    }
}
