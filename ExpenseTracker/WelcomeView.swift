import SwiftUI

struct WelcomeView: View {
    @State private var showContent = false
    @State private var navigateToLogin = false
    @Binding var loggedIn: Bool

    var body: some View {
        NavigationView {
            ZStack {
                
                Image("welcome.jpg")
                    .resizable()
                    .scaledToFill()
                    .edgesIgnoringSafeArea(.all)
                
                VStack {
                    Spacer()
                    
                    if showContent {
                        Text("Expense")
                            .font(.system(size: 55, weight: .bold))
                            .foregroundColor(.white)
                            .padding(0)
                            .frame(maxWidth: .infinity, alignment: .center)
                        Text("Tracker")
                            .font(.system(size: 55, weight: .bold))
                            .foregroundColor(.white)
                            .padding(0)
                            .frame(maxWidth: .infinity, alignment: .center)
                    }
                    
                    Spacer()
                }
                .onAppear {
                    withAnimation(.easeIn(duration: 1.0)) {
                        showContent = true
                    }
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                        navigateToLogin = true
                    }
                }
            }
            .background(
                NavigationLink(destination: LoginView(loggedIn: $loggedIn), isActive: $navigateToLogin) {
                    EmptyView()
                }
            )
        }
//        .navigationBarHidden(true)
    }
}

struct WelcomeView_Previews: PreviewProvider {
    static var previews: some View {
        WelcomeView(loggedIn: .constant(false))
    }
}
