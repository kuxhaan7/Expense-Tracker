import SwiftUI

struct UserDetailsView: View {
    @Binding var name: String
    @Binding var email: String
    @State private var isEditing: Bool = false

    var body: some View {
        VStack {
            Form {
                Section(header: Text("User Details")
                    .font(.headline)
                    .foregroundColor(.purple)) {
                        TextField("Name", text: $name)
                            .disabled(!isEditing)
                        TextField("Email", text: $email)
                            .disabled(!isEditing)
                    }
            }

            if isEditing {
                Button(action: saveChanges) {
                    Text("Save Changes")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.purple)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                        .padding(.horizontal)
                }
            } else {
                Button(action: startEditing) {
                    Text("Edit Details")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.purple)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                        .padding(.horizontal)
                }
            }
        }
        .background(Color.gray.opacity(0.1))
    }

    func startEditing() {
        isEditing = true
    }

    func saveChanges() {
        isEditing = false
        print("Saved user details: Name = \(name), Email = \(email)")
    }
}

struct UserDetailsView_Previews: PreviewProvider {
    static var previews: some View {
        UserDetailsView(name: .constant("John Doe"), email: .constant("johndoe@example.com"))
    }
}
