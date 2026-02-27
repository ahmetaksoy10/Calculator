import Foundation
internal import Combine

class MainViewModel: ObservableObject {
    @Published var displayText = "0"
    @Published var firstNumber = ""
    @Published var secondNumber = ""
    @Published var isTypingSecondNumber = false

    func addOperation() -> Double {
        let first = Double(firstNumber) ?? 0
        let second = Double(secondNumber) ?? 0
        return first + second
    }

    func subtractOperation() -> Double {
        let first = Double(firstNumber) ?? 0
        let second = Double(secondNumber) ?? 0
        return first - second
    }

    func multiplyOperation() -> Double {
        let first = Double(firstNumber) ?? 0
        let second = Double(secondNumber) ?? 0
        return first * second
    }

    func divideOperation() -> Double {
        let first = Double(firstNumber) ?? 0
        let second = Double(secondNumber) ?? 0
        if second == 0 { return 0 }
        return first / second
    }
}
