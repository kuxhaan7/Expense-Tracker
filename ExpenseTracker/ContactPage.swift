 
import SwiftUI

struct ContactPage: View {
    var body: some View {
        VStack(spacing: 40) {
            Text("Contact Us")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.top, 40)

            VStack(spacing: 30) {
                HStack(spacing: 15) {
                    Image(systemName: "phone.fill")
                        .foregroundColor(.green)
                        .font(.system(size: 30))
                    Text("+1 221-455-7867")
                        .font(.title)
                        .fontWeight(.semibold)
                }

                HStack(spacing: 15) {
                    Image(systemName: "envelope.fill")
                        .foregroundColor(.blue)
                        .font(.system(size: 30))
                    Text("ext@mail.com")
                        .font(.title)
                        .fontWeight(.semibold)
                }
            }
            .padding()
            .background(Color.white)
            .cornerRadius(12)
            .shadow(radius: 5)

            Spacer()
        }
        .padding()
    }
}

#Preview {
    NavigationView {
        ContactPage()
    }
}
