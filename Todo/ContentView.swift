import SwiftUI

struct ContentView: View {
    @EnvironmentObject var data: Todos
    
    var body: some View {
        ZStack(alignment: .top) {
            Color(hex: "#333").ignoresSafeArea()
            VStack {
                Logo()
                TodoFormView()
                if data.todos.isEmpty {
                    Text("Seems like there's no tasks here..  try adding one!")
                        .padding(.top, 24)
                        .foregroundColor(.white)
                        .fontWeight(.medium)
                        .multilineTextAlignment(.center)
                } else {
                    List {
                        ForEach($data.todos) { $todo in
                            TodoCardView(todo: $todo, onDelete: {
                                if let index = data.todos.firstIndex(of: todo) {
                                    withAnimation(.spring) {
                                        data.todos.remove(at: index)
                                    }
                                }
                            })
                            .transition(.move(edge: .top).combined(with: .opacity))
                            .listRowSeparator(.hidden)
                            .listRowBackground(Color.clear)
                            .listRowInsets(.init())
                            .padding(.vertical, 8)
                        }
                    }
                    .padding(.top, 12)
                    .listStyle(.plain)
                    .scrollContentBackground(.hidden)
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
