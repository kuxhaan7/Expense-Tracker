
import SwiftUI

struct AddExpenseSelectionView: View {
    @Binding var totalSpent: Double
    @Binding var recentExpenses: [Expense]
    @State private var isPersonalExpenseActive = false
    @State private var isGroupExpenseActive = false

    var body: some View {
        VStack(spacing: 30) {
            Text("Add Expense")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(.purple)

            
            NavigationLink(destination: PersonalExpenseView(totalSpent: $totalSpent, recentExpenses: $recentExpenses), isActive: $isPersonalExpenseActive) {
                Button(action: {
                    isPersonalExpenseActive = true
                }) {
                    Text("Personal Expense")
                        .font(.title2)
                        .bold()
                        .frame(maxWidth: .infinity)
                        .padding()
                        .foregroundColor(.white)
                        .background(Color.purple)
                        .cornerRadius(15)
                }
            }

           
            NavigationLink(destination: GroupTabView(recentExpenses: $recentExpenses, totalSpent: $totalSpent), isActive: $isGroupExpenseActive) {
                Button(action: {
                    isGroupExpenseActive = true
                }) {
                    Text("Group Expense")
                        .font(.title2)
                        .bold()
                        .frame(maxWidth: .infinity)
                        .padding()
                        .foregroundColor(.purple)
                        .overlay(
                            RoundedRectangle(cornerRadius: 15)
                                .stroke(Color.purple, lineWidth: 2)
                        )
                }
            }

            Spacer()
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color("LightPurple").ignoresSafeArea())
    }
}

struct AddExpenseSelectionView_Previews: PreviewProvider {
    static var previews: some View {
        AddExpenseSelectionView(totalSpent: .constant(1200.50), recentExpenses: .constant([]))
    }
}
