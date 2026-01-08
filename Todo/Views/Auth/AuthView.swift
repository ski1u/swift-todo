import SwiftUI
import Supabase

struct AuthView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                VStack {
                    Text("Welcome to Todo.")
                        .font(.title).bold()
                        .tracking(-0.6)
                        .foregroundColor(.primary)
                        .multilineTextAlignment(.center)
                        .zIndex(1)
                    Text("maximize productivity, systemize your life, and have fun!")
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .layoutPriority(2)
                VStack(spacing: 8) {
                    NavigationLink {
                        SignUpView()
                    } label: {
                        Text("Sign up")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(.ultraThinMaterial)
                            .foregroundColor(.primary)
                            .cornerRadius(12)
                    }
                    NavigationLink {
                        LoginView()
                    } label: {
                        Text("Log in")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.accentColor)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .layoutPriority(1)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .padding()
    }
}

#Preview {
    AuthView()
}
