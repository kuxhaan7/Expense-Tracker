import SwiftUI

struct PersonalExpenseView: View {
    @Environment(\.presentationMode) var presentationMode
    @Binding var totalSpent: Double
    @Binding var recentExpenses: [Expense]

    @State private var category: String = ""
    @State private var amount: String = ""
    @State private var date: Date = Date()

    @State private var showToast: Bool = false
    @State private var toastMessage: String = ""

    var body: some View {
        ZStack {
            VStack(spacing: 20) {
                Text("Add Personal Expense")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.purple)

                TextField("Category", text: $category)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()

                TextField("Amount", text: $amount)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()

                DatePicker("Select Date", selection: $date, displayedComponents: .date)
                    .padding()

                Button(action: {
                    guard let expenseAmount = Double(amount), !category.isEmpty else {
                        showToastMessage("Please enter a valid number for amount!")
                        return
                    }

                    totalSpent += expenseAmount
                    recentExpenses.append(
                        Expense(
                            name: category,
                            amount: expenseAmount,
                            date: formatDate(date)
                        )
                    )

                    presentationMode.wrappedValue.dismiss()
                }) {
                    Text("Submit")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.purple)
                        .cornerRadius(10)
                }

                Spacer()
            }
            .padding()
            .background(Color("LightPurple").ignoresSafeArea())


            if showToast {
                VStack {
                    Text(toastMessage)
                        .font(.subheadline)
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.red)
                        .cornerRadius(8)
                        .padding(.horizontal, 40)
                        .multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color.black.opacity(0.3))
                .ignoresSafeArea()
                .animation(.easeInOut, value: showToast)
            }
        }
    }

    
    func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }

    func showToastMessage(_ message: String) {
        toastMessage = message
        showToast = true

        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            showToast = false
        }
    }
}

#Preview {
    PersonalExpenseView(totalSpent: .constant(1200.50), recentExpenses: .constant([]))
}
