import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = CalculatorViewModel()

    let buttons: [[CalculatorButton]] = [
        [.clear, .toggleSign, .percent, .divide],
        [.seven, .eight, .nine, .multiply],
        [.four, .five, .six, .subtract],
        [.one, .two, .three, .add],
        [.zero, .dot, .equals]
    ]

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 12) {
                Spacer()

                // Display
                HStack {
                    Spacer()
                    Text(viewModel.displayValue)
                        .foregroundColor(.white)
                        .font(.system(size: dynamicFontSize, weight: .light))
                        .minimumScaleFactor(0.5)
                        .lineLimit(1)
                        .padding(.horizontal, 28)
                }
                .frame(height: 100)

                // Buttons
                ForEach(buttons, id: \.self) { row in
                    HStack(spacing: 12) {
                        ForEach(row, id: \.self) { button in
                            CalculatorButtonView(button: button) {
                                viewModel.buttonTapped(button)
                            }
                        }
                    }
                }
            }
            .padding(.bottom, 20)
        }
    }

    private var dynamicFontSize: CGFloat {
        let count = viewModel.displayValue.count
        if count <= 6 { return 80 }
        if count <= 9 { return 60 }
        return 40
    }
}

struct CalculatorButtonView: View {
    let button: CalculatorButton
    let action: () -> Void

    @Environment(\.horizontalSizeClass) var sizeClass

    var buttonWidth: CGFloat {
        let screenWidth = UIScreen.main.bounds.width
        let spacing: CGFloat = 12
        let padding: CGFloat = 24
        let standardWidth = (screenWidth - padding - spacing * 3) / 4

        if button == .zero {
            return standardWidth * 2 + spacing
        }
        return standardWidth
    }

    var buttonHeight: CGFloat {
        let screenWidth = UIScreen.main.bounds.width
        let spacing: CGFloat = 12
        let padding: CGFloat = 24
        return (screenWidth - padding - spacing * 3) / 4
    }

    var backgroundColor: Color {
        switch button {
        case .add, .subtract, .multiply, .divide, .equals:
            return Color.orange
        case .clear, .toggleSign, .percent:
            return Color(white: 0.6)
        default:
            return Color(white: 0.2)
        }
    }

    var body: some View {
        Button(action: action) {
            Text(button.rawValue)
                .font(.system(size: 32, weight: .medium))
                .foregroundColor(.white)
                .frame(width: buttonWidth, height: buttonHeight)
                .background(backgroundColor)
                .cornerRadius(buttonHeight / 2)
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .preferredColorScheme(.dark)
    }
}
