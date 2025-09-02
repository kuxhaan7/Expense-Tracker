import SwiftUI

struct ProfileView: View {
    @Binding var loggedIn: Bool
    @State private var showUserDetails = false
    @State private var showContactInfo = false
    @State private var showSignOutAlert = false

    @State private var name: String = "abc"
    @State private var email: String = "abc@mail.com"

    var body: some View {
        VStack(spacing: 20) {
           
            VStack {
                Image(systemName: "person.circle.fill")
                    .resizable()
                    .frame(width: 100, height: 100)
                    .foregroundColor(.purple)
                    .padding()
                Text("User Details")
                    .font(.title)
                    .bold()
                    .foregroundColor(.purple)
            }
            .padding()

          
            VStack(spacing: 15) {
                Button(action: {
                    showUserDetails = true
                }) {
                    ProfileOptionRow(icon: "info.circle", label: "User Name")
                }
                .sheet(isPresented: $showUserDetails) {
                    NavigationView {
                        UserDetailsView(name: $name, email: $email) 
                    }
                }

                Button(action: {
                    showContactInfo = true
                }) {
                    ProfileOptionRow(icon: "phone.circle", label: "Contact Info")
                }
                .sheet(isPresented: $showContactInfo) {
                    NavigationView {
                        ContactPage()
                    }
                }

                Button(action: {
                    showSignOutAlert = true
                }) {
                    ProfileOptionRow(icon: "arrow.backward.circle", label: "Sign Out")
                        .foregroundColor(.red)
                }
                .alert(isPresented: $showSignOutAlert) {
                    Alert(
                        title: Text("Sign Out"),
                        message: Text("Are you sure you want to sign out?"),
                        primaryButton: .destructive(Text("Sign Out")) {
                            loggedIn = false // Set to false to return to Login
                        },
                        secondaryButton: .cancel()
                    )
                }
            }
            .padding()

            Spacer()
        }
        .padding()
        .background(Color("LightPurple").ignoresSafeArea())
        .navigationTitle("Profile")
    }
}

struct ProfileOptionRow: View {
    let icon: String
    let label: String

    var body: some View {
        HStack {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.purple)
                .frame(width: 40, height: 40)
                .background(Color.white)
                .clipShape(Circle())
                .shadow(radius: 3)
            Text(label)
                .font(.headline)
                .foregroundColor(.purple)
            Spacer()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(10)
        .shadow(radius: 3)
    }
}

#Preview {
    NavigationView {
        ProfileView(loggedIn: .constant(true))
    }
}
