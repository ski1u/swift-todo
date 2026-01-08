import SwiftUI
import SwiftData

struct TodoListView: View {
    let todos: [Todo]
    var onDelete: (Todo) -> Void
    
    var body: some View {
        List {
            ForEach(todos) { todo in
                TodoCardView(todo: todo, onDelete: { onDelete(todo) })
            }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .animation(.spring, value: todos)
    }
}
