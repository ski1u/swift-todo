import SwiftUI
import Supabase

struct LoginView: View {
    @State var email = ""
    @State var password = ""
    
    @State var isLoading = false
    @State var result: Result<Void, Error>?
    
    private var isSuccess: Bool {
        if case .some(.success) = result { return true }
        return false
    }
    
    var body: some View {
        VStack {
            Spacer(minLength: 0)
            
            VStack(alignment: .leading) { // Title & Description
                Text("Log in")
                    .font(.largeTitle).bold()
                    .foregroundColor(.primary)
                Text("welcome back!")
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.bottom, 32)
            
            VStack(spacing: 24) { // Form & Inputs
                VStack(alignment: .leading) {
                    Text("Email")
                        .font(.title3).fontWeight(.medium)
                    TextField("demo@demo", text: $email)
                        .textContentType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .padding()
                        .background(.ultraThinMaterial)
                        .overlay {
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.secondary.opacity(0.3), lineWidth: 1)
                        }
                }
                
                VStack(alignment: .leading) {
                    Text("Password")
                        .font(.title3).fontWeight(.medium)
                    SecureField("demodemo", text: $password)
                        .textContentType(.password)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .padding()
                        .background(.ultraThinMaterial)
                        .overlay {
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.secondary.opacity(0.3), lineWidth: 1)
                        }
                }
                
                if let result {
                    switch result {
                    case .success: Text(" ").hidden()
                    case .failure(let error):
                        let message = error.localizedDescription
                        let capitalized = message.prefix(1).uppercased() + message.dropFirst()
                        Text(capitalized)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .foregroundColor(.red)
                    }
                } else {
                    Text(" ").hidden()
                }
            }
            
            Spacer(minLength: 0)
            
            Button {
                login()
            } label: {
                ZStack { // Slot Animation on change
                    if isLoading {
                        ProgressView()
                            .tint(.white)
                            .frame(maxWidth: .infinity)
                            .transition(.asymmetric(
                                insertion: .move(edge: .top).combined(with: .opacity),
                                removal: .move(edge: .bottom).combined(with: .opacity)
                            ))
                    } else if isSuccess {
                        Image(systemName: "checkmark.circle.fill")
                            .symbolRenderingMode(.hierarchical)
                            .font(.title2.weight(.semibold))
                            .frame(maxWidth: .infinity)
                            .transition(.asymmetric(
                                insertion: .move(edge: .top).combined(with: .opacity),
                                removal: .move(edge: .bottom).combined(with: .opacity)
                            ))
                    } else {
                        Text("Log in").fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .transition(.asymmetric(
                                insertion: .move(edge: .top).combined(with: .opacity),
                                removal: .move(edge: .bottom).combined(with: .opacity)
                            ))
                    }
                }
                .animation(.spring(response: 0.35, dampingFraction: 0.85), value: isLoading)
                .animation(.spring(response: 0.35, dampingFraction: 0.85), value: isSuccess)
            }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.accentColor)
                .foregroundColor(.white)
                .cornerRadius(12)
                .padding(.top)
                .disabled(isLoading || isSuccess)
        }
        .padding(.horizontal)
    }
}

extension LoginView {
    func login() {
        Task {
            isLoading = true
            defer { isLoading = false }
            
            do {
                try await supabase.auth.signIn(email: email, password: password)
                result = .success(())
            } catch {
                result = .failure(error)
            }
        }
    }
}

#Preview {
    LoginView()
}
