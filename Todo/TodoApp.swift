import SwiftUI
import SwiftData
import Supabase

@main
struct TodoApp: App {
    // @StateObject var data = Todos()
    @State var isAuth: Bool = false
    @State var isLoading: Bool = true
    
    var body: some Scene {
        WindowGroup {
            Group {
                if isAuth {
                    ContentView()
                        // .environmentObject(data)
                } else {
                    AuthView()
                }
            }
            .task {
                await checkInitAuth()
            }
            .task {
                await observeAuthChanges()
            }
        }
        .modelContainer(for: Todo.self)
    }
}


extension TodoApp {
    func checkInitAuth() async {
        do {
            let session = try await supabase.auth.session
            isAuth = session.user != nil
        } catch {
            isAuth = false
        }
        isLoading = false
    }
    
    func observeAuthChanges() async {
        for await state in supabase.auth.authStateChanges {
            if [.initialSession, .signedIn, .signedOut].contains(state.event) {
                isAuth = state.session != nil
            }
        }
    }
}
