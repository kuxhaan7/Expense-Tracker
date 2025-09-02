
import SwiftUI

struct NotificationsView: View {
    @State private var notifications: [String] = [
        "Someone added you to a group.",
        "An expense was added."
    ]

    var body: some View {
        VStack {
            List {
                ForEach(notifications, id: \.self) { notification in
                    Text(notification)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(8)
                        .shadow(radius: 5)
                        .foregroundColor(.black)
                }
            }
            .listStyle(PlainListStyle())
            .background(Color.gray.opacity(0.1))

            Button(action: clearNotifications) {
                Text("Clear All Notifications")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.purple)
                    .foregroundColor(.white)
                    .cornerRadius(8)
                    .padding(.horizontal)
            }
        }
        .navigationTitle("Notifications")
    }

    func clearNotifications() {
        notifications.removeAll()
        print("Notifications cleared")
    }
}

#Preview {
    NavigationView {
        NotificationsView()
    }
}
