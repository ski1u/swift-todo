import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    // @EnvironmentObject var data: Todos
    @Query(sort: \Todo.dateCreated, order: .reverse) private var todos: [Todo]
    
    @State private var newTodo: Todo? = nil
    @State private var createSheet: Bool = false
    @State private var showEmptyState: Bool = false
    
    var body: some View {
        NavigationStack {
            VStack {
                if todos.isEmpty {
                    Text("Seems like there's no tasks here..  try adding one!")
                        .padding(24)
                        .foregroundColor(.primary)
                        .fontWeight(.medium)
                        .multilineTextAlignment(.center)
                        .opacity(showEmptyState ? 1: 0)
                        .offset(y: showEmptyState ? 0 : 16)
//                        .transition(.asymmetric(
//                            insertion: .move(edge: .bottom).combined(with: .opacity),
//                            removal: .move(edge: .top).combined(with: .opacity)
//                        ))
                        .onAppear { withAnimation(.spring()) { showEmptyState = true } }
                        .onDisappear { showEmptyState = false }
                } else {
                    TodoListView(todos: todos, onDelete: { todo in
                        let deleted = todo
                        modelContext.delete(deleted)
                        do {
                            try modelContext.save()
                        } catch {
                            modelContext.insert(deleted)
                        }
                    })
                }
            }
            .animation(.spring(), value: todos.isEmpty)
            
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button {
                        createSheet = true
                    } label: {
                        Text("New")
                            .foregroundColor(.white)
                    }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.regular)
                }
                
                ToolbarItem(placement: .cancellationAction) {
                    LogOutButton()
                }
            }
            .sheet(isPresented: $createSheet) {
                TodoFormView(mode: TodoFormView.Mode.create)
            }
        }
    }
}

#Preview {
    let schema = Schema([Todo.self])
    let configuration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: schema, configurations: [configuration])

    let context = container.mainContext
    context.insert(
        Todo(title: "Buy groceries", desc: "Milk, eggs, bread")
    )

    return ContentView()
        .modelContainer(container)
}
