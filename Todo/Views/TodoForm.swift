import SwiftUI
import SwiftData

struct TodoFormView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    // @EnvironmentObject var data: Todos
    
    let mode: Mode
    
    @State private var title: String = ""
    @State private var desc: String = ""
    
    var isEditing: Bool {
        if case .edit = mode { return true }
        else { return false }
    }
    
    @State var editedTodo: Todo = Todo(title: "", desc: "")
    @State private var titleError: String? = nil
    
    @FocusState private var focusedField: Field?
    enum Field { case title, desc }
    enum Mode {
        case create
        case edit(Todo)
    }
    
    var body: some View {
        NavigationStack {
            ZStack(alignment: .top) {
                Color(.systemBackground).ignoresSafeArea()
                VStack(alignment: .leading) {
                    ZStack(alignment: .leading) {
                        if editedTodo.title.isEmpty {
                            Text("Task Title")
                                .foregroundColor(.secondary)
                                .bold()
                                .font(.title)
                        }
                        TextField("Task Title", text: $editedTodo.title)
                            .textFieldStyle(.plain)
                            .font(.title)
                            .foregroundColor(.primary)
                            .bold()
                            .background(Color.clear)
                            .scrollContentBackground(.hidden)
                            .focused($focusedField, equals: .title)
                            .onChange(of: editedTodo.title) {
                                validateTitle()
                            }
                            .onSubmit {
                                if validateTitle() {
                                    focusedField = .desc
                                }
                            }
                    }
                    Divider().background(.white)
                    ZStack(alignment: .topLeading) {
                        if editedTodo.desc.isEmpty {
                            Text("Task Description")
                                .foregroundColor(Color(hex: "#999"))
                                .padding(.leading, 4)
                                .padding(.top, 8)
                        }
                        TextEditor(text: $editedTodo.desc)
                            .frame(maxHeight: 200)
                            .foregroundColor(.secondary)
                            .scrollContentBackground(.hidden)
                            .background(Color.clear)
                            .focused($focusedField, equals: .desc)
                    }
                }
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel") { dismiss() }
                    }
                    ToolbarItem(placement: .confirmationAction) {
                        Button {
                            commit()
                        } label: {
                            Text(isEditing ? "Save" : "Create")
                                .foregroundColor(.white)
                        }
                        .buttonStyle(.borderedProminent)
                        .disabled(!isFormValid)
                        .controlSize(.regular)
                    }
                }
                .onAppear {
                    switch mode {
                    case .create:
                        editedTodo = Todo(title: "", desc: "")
                    case .edit(let todo):
                        editedTodo = todo
                    }
                }
                .padding()
            }
        }
    }
}

extension TodoFormView {
    @discardableResult
    func validateTitle() -> Bool {
        if editedTodo.title.trimmingCharacters(in: .whitespaces).isEmpty {
            titleError = "Title cannot be empty."
            return false
        }
        titleError = nil
        return true
    }
    
    func commit() -> Void {
        guard isFormValid else { return }
        
        switch mode {
        case .create:
            withAnimation(.spring) {
                let new = Todo(
                    title: editedTodo.title,
                    desc: editedTodo.desc,
                    isComplete: false,
                    dateCreated: .now,
                    dateUpdated: .now
                )
                // data.todos.insert(editedTodo, at: 0)
                modelContext.insert(new)
            }
        case .edit(let todo):
            todo.title = editedTodo.title
            todo.desc = editedTodo.desc
            todo.dateUpdated = .now
            
        }
        try? modelContext.save()
        dismiss()
    }

    var isFormValid: Bool {
        !editedTodo.title.trimmingCharacters(in: .whitespaces).isEmpty
    }
}

#Preview {
    TodoFormView(mode: TodoFormView.Mode.edit(Todo(
        title: "Testing",
        desc: "Testing task"
    )))
}
