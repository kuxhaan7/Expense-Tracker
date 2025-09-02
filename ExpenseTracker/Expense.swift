
import Foundation

struct Expense: Identifiable {
    let id = UUID()
    let name: String
    let amount: Double
    let date: String
}

