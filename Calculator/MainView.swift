import SwiftUI

struct MainView: View {
    @StateObject var viewModel = MainViewModel()
    @State var operation = ""

    var body: some View {
        GeometryReader { geometry in
            let spacing: CGFloat = 12
            let buttonSize = (geometry.size.width - (spacing * 3)) / 4

            ZStack {
                Color.black.ignoresSafeArea()

                VStack {
                    Spacer()

                    Text(viewModel.displayText)
                        .foregroundStyle(.white)
                        .font(.largeTitle)
                        .frame(maxWidth: .infinity, alignment: .trailing)
                        .padding()

                    HStack {
                        ButtonView(
                            action: {
                                if viewModel.displayText.count > 1 {
                                    viewModel.displayText.removeLast()
                                } else {
                                    viewModel.displayText = "0"
                                }
                            },
                            title: nil,
                            systemImage: "delete.left",
                            style: .function,
                            size: buttonSize
                        )
                        
                        ButtonView(
                            action: {
                                viewModel.displayText = "0"
                                viewModel.firstNumber = ""
                                viewModel.secondNumber = ""
                                viewModel.isTypingSecondNumber = false
                                operation = ""
                            },
                            title: "AC",
                            systemImage: nil,
                            style: .function,
                            size: buttonSize
                        )

                        ButtonView(
                            action: {},
                            title: "%",
                            systemImage: nil,
                            style: .function,
                            size: buttonSize
                        )

                        ButtonView(
                            action: {
                                if viewModel.displayText != "0" {
                                    viewModel.firstNumber = viewModel.displayText
                                    viewModel.displayText = "0"
                                    viewModel.isTypingSecondNumber = true
                                    operation = "/"
                                }
                            },
                            title: nil,
                            systemImage: "divide",
                            style: .operation,
                            size: buttonSize
                        )
                    }

                    HStack {
                        numberButton("7", size: buttonSize)
                        numberButton("8", size: buttonSize)
                        numberButton("9", size: buttonSize)

                        ButtonView(
                            action: {
                                if viewModel.displayText != "0" {
                                    viewModel.firstNumber = viewModel.displayText
                                    viewModel.displayText = "0"
                                    viewModel.isTypingSecondNumber = true
                                    operation = "*"
                                }
                            },
                            title: "x",
                            systemImage: nil,
                            style: .operation,
                            size: buttonSize
                        )
                    }
                    
                    HStack {
                        numberButton("4", size: buttonSize)
                        numberButton("5", size: buttonSize)
                        numberButton("6", size: buttonSize)

                        ButtonView(
                            action: {
                                if viewModel.displayText != "0" {
                                    viewModel.firstNumber = viewModel.displayText
                                    viewModel.displayText = "0"
                                    viewModel.isTypingSecondNumber = true
                                    operation = "-"
                                }
                            },
                            title: "-",
                            systemImage: nil,
                            style: .operation,
                            size: buttonSize
                        )
                    }

                    HStack {
                        numberButton("1", size: buttonSize)
                        numberButton("2", size: buttonSize)
                        numberButton("3", size: buttonSize)

                        ButtonView(
                            action: {
                                if viewModel.displayText != "0" {
                                    viewModel.firstNumber = viewModel.displayText
                                    viewModel.displayText = "0"
                                    viewModel.isTypingSecondNumber = true
                                    operation = "+"
                                }
                            },
                            title: "+",
                            systemImage: nil,
                            style: .operation,
                            size: buttonSize
                        )
                    }

                    HStack {

                        ButtonView(
                            action: {},
                            title: "+/-",
                            systemImage: nil,
                            style: .number,
                            size: buttonSize
                        )

                        numberButton("0", size: buttonSize)

                        ButtonView(
                            action: {
                                if !viewModel.displayText.contains(".") {
                                    viewModel.displayText += "."
                                }
                            },
                            title: ",",
                            systemImage: nil,
                            style: .number,
                            size: buttonSize
                        )

                        ButtonView(
                            action: {
                                viewModel.secondNumber = viewModel.displayText

                                switch operation {
                                case "+":
                                    viewModel.displayText = String(viewModel.addOperation())
                                case "-":
                                    viewModel.displayText = String(viewModel.subtractOperation())
                                case "*":
                                    viewModel.displayText = String(viewModel.multiplyOperation())
                                case "/":
                                    viewModel.displayText = String(viewModel.divideOperation())
                                default:
                                    break
                                }

                                viewModel.isTypingSecondNumber = false
                                operation = ""
                            },
                            title: "=",
                            systemImage: nil,
                            style: .operation,
                            size: buttonSize
                        )
                    }
                }
            }
        }
    }
    func numberButton(_ number: String, size: CGFloat) -> some View {
        ButtonView(
            action: {
                if viewModel.displayText == "0" {
                    viewModel.displayText = number
                } else {
                    viewModel.displayText += number
                }

                if viewModel.isTypingSecondNumber {
                    viewModel.secondNumber = viewModel.displayText
                }
            },
            title: number,
            systemImage: nil,
            style: .number,
            size: size
        )
    }
}

#Preview {
    MainView()
}
