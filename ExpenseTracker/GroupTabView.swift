
import SwiftUI

struct GroupTabView: View {
    @State private var groupName: String = ""
    @State private var memberName: String = ""
    @State private var members: [String] = []
    @State private var category: String = ""
    @State private var date: String = ""
    @State private var amount: String = ""
    @State private var paidBy: String = ""
    @State private var showNextScreen: Bool = false
    
    @Binding var recentExpenses: [Expense]
    @Binding var totalSpent: Double

    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                TextField("Group Name", text: $groupName)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.horizontal, 20)

                HStack {
                    TextField("Add Member", text: $memberName)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding(.horizontal, 20)

                    Button(action: {
                        if !memberName.isEmpty {
                            members.append(memberName)
                            memberName = ""
                        }
                    }) {
                        Text("Add")
                            .foregroundColor(.white)
                            .padding()
                            .background(Color.purple)
                            .cornerRadius(8)
                    }
                }

                if !members.isEmpty {
                    VStack(alignment: .leading) {
                        Text("Members:")
                            .font(.headline)
                        ForEach(members, id: \.self) { member in
                            Text(member)
                        }
                    }
                    .padding(.horizontal, 20)
                }

                NavigationLink(destination: NextScreenView(members: members, category: $category, date: $date, amount: $amount, paidBy: $paidBy, addExpense: { expense in
                    recentExpenses.append(expense)
                    totalSpent += expense.amount
                }), isActive: $showNextScreen) {
                    Button(action: {
                        if !groupName.isEmpty && !members.isEmpty {
                            showNextScreen = true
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
                }

                Spacer()
            }
            .padding()
        }
    }
}
