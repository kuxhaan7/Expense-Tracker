
import SwiftUI

struct NextScreenView: View {
    let members: [String]

    @Binding var category: String
    @Binding var date: String
    @Binding var amount: String
    @Binding var paidBy: String
    @State private var splitAmount: Double? = nil
    @State private var showResult: Bool = false

    var addExpense: (Expense) -> Void

    var body: some View {
        VStack(spacing: 20) {
            TextField("Category", text: $category)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal, 20)

            TextField("Date (YYYY-MM-DD)", text: $date)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal, 20)

            TextField("Amount", text: $amount)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal, 20)

            Button(action: {
                if let totalAmount = Double(amount), !category.isEmpty {
                    self.splitAmount = totalAmount / Double(members.count)
                    self.showResult = true
                    
                    let expense = Expense(name: category, amount: totalAmount, date: date)
                    addExpense(expense)
                }
            }) {
                Text("Submit")
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.purple)
                    .cornerRadius(10)
                    .padding(.horizontal, 20)
            }

            if showResult, let splitAmount = splitAmount {
                Text("Each member pays: \(String(format: "%.2f", splitAmount))")
                    .font(.headline)
                    .foregroundColor(.green)
                    .padding()
            }

            Spacer()
        }
    }
}
