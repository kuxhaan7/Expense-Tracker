
import SwiftUI

struct DashboardView: View {
    @Binding var totalSpent: Double
    @Binding var recentExpenses: [Expense]
    @Binding var loggedIn: Bool
    
    @State private var selectedTab: Tab = .home
    @State private var showAddExpensePage: Bool = false

    var body: some View {
        VStack(spacing: 20) {
            ScrollView {
                VStack(spacing: 20) {
                   
                    VStack {
                        Text("Total Spent")
                            .font(.title2)
                            .foregroundColor(.white)
                            .bold()
                        Text("$\(totalSpent, specifier: "%.2f")")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.purple)
                    .cornerRadius(15)
                    .shadow(radius: 5)

                    
                    VStack(alignment: .leading) {
                        Text("Recent Expenses")
                            .font(.headline)
                            .foregroundColor(.purple)
                            .padding(.bottom, 5)

                        ForEach(recentExpenses) { expense in
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(expense.name)
                                        .font(.subheadline)
                                        .foregroundColor(.black)
                                    Text(expense.date)
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                                Spacer()
                                Text("$\(expense.amount, specifier: "%.2f")")
                                    .font(.subheadline)
                                    .foregroundColor(.purple)
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                            .shadow(radius: 3)
                        }
                    }
                    .padding()
                    .background(Color.white.opacity(0.7))
                    .cornerRadius(15)
                    .shadow(radius: 5)
                }
                .padding()
            }

            Spacer()

        }
        .background(Color("LightPurple").ignoresSafeArea())
    }
}

#Preview {
    DashboardView(
        totalSpent: .constant(00.0),
        recentExpenses: .constant([
            Expense(name: "Groceries", amount: 50.0, date: "Nov 21")
        ]),
        loggedIn: .constant(true)
    )
}
