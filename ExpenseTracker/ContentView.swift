import SwiftUI

struct ContentView: View {
    @State private var selectedTab: Tab = .home
    @State private var showAddExpensePage: Bool = false
    @State private var totalSpent: Double = 0.0
    @State private var recentExpenses: [Expense] = []
    @State private var showWelcomeView: Bool = true
    @State private var loggedIn: Bool = false

    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                if !loggedIn {
                    
                    WelcomeView(loggedIn: $loggedIn)
                } else {
                    if showAddExpensePage {
                        AddExpenseSelectionView(
                            totalSpent: $totalSpent,
                            recentExpenses: $recentExpenses
                        )
                    } else {
                        switch selectedTab {
                        case .home:
                            DashboardView(totalSpent: $totalSpent, recentExpenses: $recentExpenses, loggedIn: $loggedIn)
                        case .graph:
                            Text("Graph View")
                        case .add:
                            EmptyView()
                        case .profile:
                            ProfileView(loggedIn: $loggedIn)
                        case .activity:
                            NotificationsView() // Notifications page for activity tab
                        }
                    }

                    CustomTaskBar(selectedTab: $selectedTab, showAddExpensePage: $showAddExpensePage)
                        .edgesIgnoringSafeArea(.bottom)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
    

