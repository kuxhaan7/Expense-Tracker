import SwiftUI

struct SignUpView: View {
    @State private var name: String = ""
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var confirmPassword: String = ""
    @State private var navigateToLogin: Bool = false
    @State private var errorMessage: String = ""
    
    @AppStorage("username") var storedUsername: String = ""
    @AppStorage("password") var storedPassword: String = ""
    
    @Binding var loggedIn: Bool

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 80 / 255, green: 40 / 255, blue: 150 / 255),
                    Color(red: 120 / 255, green: 60 / 255, blue: 170 / 255),
                    Color(red: 200 / 255, green: 110 / 255, blue: 210 / 255)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 20) {
                Text("Sign Up")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)

                Group {
                    CustomTextField("Name", text: $name)
                    CustomTextField("Email", text: $email)
                    SecureCustomTextField("Password", text: $password)
                    SecureCustomTextField("Confirm Password", text: $confirmPassword)
                }

                if !errorMessage.isEmpty {
                    Text(errorMessage)
                        .foregroundColor(.red)
                        .font(.system(size: 16))
                        .padding(.top, -10)
                }

                Group {
                    Button(action: handleSignUp) {
                        Text("Sign Up")
                            .frame(maxWidth: 250, minHeight: 50)
                            .background(Color.purple)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }

                    Button(action: resetFields) {
                        Text("Clear Input")
                            .frame(maxWidth: 250, minHeight: 50)
                            .background(Color.white)
                            .foregroundColor(.red)
                            .cornerRadius(10)
                    }

                    Button(action: {
                        navigateToLogin = true
                    }) {
                        Text("Go to Login Page")
                            .foregroundColor(.blue)
                            .padding(.top, 10)
                    }
                }
                .padding(.horizontal)
            }
            .padding()
        }
        .background(
            NavigationLink(
                destination: LoginView(loggedIn: $loggedIn), 
                isActive: $navigateToLogin
            ) {
                EmptyView()
            }
        )
    }

    private func handleSignUp() {
        if name.isEmpty || email.isEmpty || password.isEmpty || confirmPassword.isEmpty {
            errorMessage = "All fields are required."
        } else if password != confirmPassword {
            errorMessage = "Passwords do not match."
        } else {
            storedUsername = name
            storedPassword = password
            errorMessage = ""
            navigateToLogin = true
        }
    }

    private func resetFields() {
        name = ""
        email = ""
        password = ""
        confirmPassword = ""
        errorMessage = ""
    }
}

struct CustomTextField: View {
    let placeholder: String
    @Binding var text: String

    init(_ placeholder: String, text: Binding<String>) {
        self.placeholder = placeholder
        _text = text
    }

    var body: some View {
        TextField(placeholder, text: $text)
            .padding()
            .background(Color.white)
            .cornerRadius(5)
            .padding(.horizontal)
    }
}

struct SecureCustomTextField: View {
    let placeholder: String
    @Binding var text: String

    init(_ placeholder: String, text: Binding<String>) {
        self.placeholder = placeholder
        _text = text
    }

    var body: some View {
        SecureField(placeholder, text: $text)
            .padding()
            .background(Color.white)
            .cornerRadius(5)
            .padding(.horizontal)
    }
}

struct SignUpView_Previews: PreviewProvider {
    static var previews: some View {
        SignUpView(loggedIn: .constant(false))
    }
}
