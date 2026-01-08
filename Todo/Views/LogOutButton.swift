import SwiftUI
import Supabase

struct LogOutButton: View {
    var body: some View {
        Button {
            logOut()
        } label: {
            Label("Log out", systemImage: "rectangle.portrait.and.arrow.right")
                .imageScale(.small)
                .labelStyle(.titleAndIcon)
        }
        .buttonStyle(.borderedProminent)
        .tint(.red)
        .foregroundStyle(.white)
        .controlSize(.regular)
    }
}

extension LogOutButton {
    func logOut() {
        Task {
            do {
                try await supabase.auth.signOut()
            } catch {
                print("Logout failed: \(error)")
            }
        }
    }
}

#Preview {
    LogOutButton()
}
