
import Foundation

struct Category {
    var name: String
    var amount: Double
}

class CategoryData: ObservableObject {
    @Published var categories: [Category] = []
    
    var totalAmount: Double {
        categories.reduce(0) { $0 + $1.amount }
    }
    
    func addCategory(name: String, amount: Double) {
        let category = Category(name: name, amount: amount)
        categories.append(category)
    }
    
    func categoryPercentage(_ category: Category) -> Double {
        return (category.amount / totalAmount) * 100
    }
}

