import SwiftUI
import SwiftData

struct TodoCardView: View {
    let todo: Todo
    var onDelete: () -> Void = {}
    
    @Environment(\.modelContext) private var modelContext
    @State private var editSheet: Bool = false
    
    var body: some View {
        VStack {
            VStack(alignment: .leading) {
                HStack { // Checkbox & Title
                    Button {
                        withAnimation {
                            todo.isComplete.toggle()
                            todo.dateUpdated = .now
                        }
                        try? modelContext.save()
                    } label: {
                        Image(systemName: todo.isComplete ? "checkmark.square.fill" : "square")
                            .foregroundColor(.primary)
                    }
                    Text(todo.title)
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)
                        .strikethrough(todo.isComplete)
                }
                Divider()
                    .background(.primary)
                    .padding(.bottom, 8)
                Text(todo.desc) // Description
                    .font(.callout)
                    .foregroundColor(.secondary)
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                UITraitCollection.current.userInterfaceStyle == .dark ? Color(hex: "#1c1c1c") : Color(.secondarySystemBackground)
                    .opacity(1)
            )
            .cornerRadius(20)
            .shadow(color: Color.black.opacity(0.2), radius: 12, y: 2)
        }
        .padding()
        .opacity(todo.isComplete ? 0.6 : 1.0)
        
        .contextMenu {
            Button {
                editSheet = true
            } label: {
                Label("Edit", systemImage: "pencil")
            }
            Button {
                withAnimation {
                    todo.isComplete.toggle()
                    todo.dateUpdated = .now
                }
                try? modelContext.save()
            } label: {
                Label("Complete", systemImage: "checkmark")
            }
            Button(role: .destructive) {
                onDelete()
            } label: {
                Label("Delete", systemImage: "trash")
            }
        }
        
        .swipeActions(edge: .leading, allowsFullSwipe: true) {
            Button {
                withAnimation {
                    todo.isComplete.toggle()
                    todo.dateUpdated = .now
                }
                try? modelContext.save()
            } label: {
                Label("Complete", systemImage: "checkmark")
            }
            .tint(.green)
        }
        .swipeActions(edge: .trailing, allowsFullSwipe: true) {
            Button(role: .destructive) {
                onDelete()
            } label: {
                Label("Delete", systemImage: "trash")
            }
        }
        .sheet(isPresented: $editSheet) {
            TodoFormView(mode: .edit(todo))
        }
        
        .transition(.move(edge: .top).combined(with: .opacity))
        .listRowSeparator(.hidden)
        .listRowBackground(Color.clear)
        .listRowInsets(.init())
    }
}

#Preview {
    List {
        TodoCardView(todo: Todo(
                title: "Testing",
                desc: "This is a testing task",
                isComplete: false
            )
        )
        .transition(.move(edge: .top).combined(with: .opacity))
        .listRowSeparator(.hidden)
        .listRowBackground(Color.clear)
    }
    .listStyle(.plain)
    .scrollContentBackground(.hidden)
}
