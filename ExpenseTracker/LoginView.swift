import SwiftUI

struct LoginView: View {
    @State private var username: String = ""
    @State private var password: String = ""
    @State private var showDashboard = false
    @State private var showToast = false
    @State private var toastMessage = ""
    @State private var totalSpent: Double = 0.0
    @State private var recentExpenses: [Expense] = []
    @Binding var loggedIn: Bool
    @AppStorage("username") var storedUsername: String = ""
    @AppStorage("password") var storedPassword: String = ""

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 80/255, green: 40/255, blue: 150/255),
                    Color(red: 120/255, green: 60/255, blue: 170/255),
                    Color(red: 200/255, green: 110/255, blue: 210/255)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack {
                Text("Welcome Back!")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .shadow(radius: 5)
                
                VStack(spacing: 15) {
                    TextField("Username", text: $username)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(10)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.white.opacity(0.6), lineWidth: 1)
                        )

                    SecureField("Password", text: $password)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(10)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.white.opacity(0.6), lineWidth: 1)
                        )
                }
                .padding(.horizontal)
                
                Button(action: handleLogin) {
                    Text("Login")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.black)
                        .cornerRadius(10)
                        .shadow(radius: 5)
                        .padding(.horizontal)
                }

                HStack {
                    Text("New here?")
                        .foregroundColor(.white)
                    NavigationLink(destination: SignUpView(loggedIn: $loggedIn)) {
                        Text("Sign Up")
                            .foregroundColor(.blue)
                            .underline()
                    }
                }
                .padding(.top, 10)
            }

            if showToast {
                VStack {
                    Spacer()
                    Text(toastMessage)
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.black.opacity(0.8))
                        .cornerRadius(10)
                        .padding(.bottom, 20)
                        .transition(.opacity)
                }
            }
        }
        .background(
            NavigationLink(
                destination: DashboardView(
                    totalSpent: $totalSpent,
                    recentExpenses: $recentExpenses,
                    loggedIn: $loggedIn
                ),
                isActive: $showDashboard
            ) {
                EmptyView()
            }
        )
    }

    private func handleLogin() {
        if username == storedUsername && password == storedPassword {
            toastMessage = "Login Successful"
            showToast = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                showToast = false
                loggedIn = true
                showDashboard = true
            }
        } else {
            toastMessage = "Invalid Username or Password"
            showToast = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                showToast = false
            }
        }
    }
}

struct LoginView_Previews: PreviewProvider {
    @State static var loggedIn = false

    static var previews: some View {
        LoginView(loggedIn: $loggedIn)
            .environment(\.colorScheme, .light)
            .previewLayout(.sizeThatFits) 
    }
}
