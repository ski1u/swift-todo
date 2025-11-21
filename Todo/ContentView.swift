import SwiftUI

struct ContentView: View {
    @EnvironmentObject var data: Todos
    
    var body: some View {
        ZStack(alignment: .top) {
            Color(hex: "#333").ignoresSafeArea()
            VStack {
                Logo()
                TodoFormView()
                ScrollView {
                    VStack(spacing: 12) {
                        if data.todos.isEmpty {
                            Text("Seems like there's no tasks here.. Try adding one!")
                        } else {
                            ForEach(data.todos) { todo in
                                TodoCardView(todo: todo)
                                    .transition(.move(edge: .top).combined(with: .opacity))
                            }
                        }
                    }
                    .padding(.top, 12)
                    .animation(.spring, value: data.todos)
                }
            }
            .padding()
        }
        
    }
}

#Preview {
    ContentView()
        .environmentObject(Todos())
}
