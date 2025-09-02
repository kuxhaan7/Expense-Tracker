
import SwiftUI

struct CustomTaskBar: View {
    @Binding var selectedTab: Tab
    @Binding var showAddExpensePage: Bool

    var body: some View {
        HStack {
            Spacer()
            TaskBarButton(icon: "house.fill", tab: .home, selectedTab: $selectedTab, showAddExpensePage: $showAddExpensePage)
            Spacer()
            TaskBarButton(icon: "chart.bar.fill", tab: .graph, selectedTab: $selectedTab, showAddExpensePage: $showAddExpensePage)
            Spacer()

            Button(action: {
                showAddExpensePage = true
            }) {
                Image(systemName: "plus.circle.fill")
                    .font(.largeTitle)
                    .foregroundColor(.purple)
            }
            .offset(y: -10)

            Spacer()
            TaskBarButton(icon: "person.fill", tab: .profile, selectedTab: $selectedTab, showAddExpensePage: $showAddExpensePage)
            Spacer()
            TaskBarButton(icon: "bell.fill", tab: .activity, selectedTab: $selectedTab, showAddExpensePage: $showAddExpensePage)
            Spacer()
        }
        .frame(height: 70)
        .background(Color.white.shadow(radius: 5))
    }
}

struct TaskBarButton: View {
    let icon: String
    let tab: Tab
    @Binding var selectedTab: Tab
    @Binding var showAddExpensePage: Bool

    var body: some View {
        Button(action: {
            showAddExpensePage = false 
            selectedTab = tab
        }) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(selectedTab == tab ? .purple : .gray)
        }
    }
}

enum Tab {
    case home, graph, add, profile, activity
}

#Preview {
    CustomTaskBar(selectedTab: .constant(.home), showAddExpensePage: .constant(false))
}
