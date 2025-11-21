import SwiftUI

struct TodoFormView: View {
    @State var todo = Todo(title: "", desc: "")
    @EnvironmentObject var data: Todos
    
    @State private var titleError: String? = nil
    @State private var descError: String? = nil
    
    @FocusState private var focusedField: Field?
    enum Field {
        case title
        case desc
    }
    
    var body: some View {
        VStack {
            VStack(alignment: .leading) {
                ZStack(alignment: .leading) {
                    if todo.title.isEmpty {
                        Text("Task Title")
                            .foregroundColor(Color(hex: "#999"))
                            .bold()
                            .font(.headline)
                    }
                    TextField("Task Title", text: $todo.title)
                        .textFieldStyle(.plain)
                        .font(.headline)
                        .foregroundColor(.white)
                        .bold()
                        .background(Color.clear)
                        .scrollContentBackground(.hidden)
                        .focused($focusedField, equals: .title)
                        .onChange(of: todo.title) {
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
                    if todo.desc.isEmpty {
                        Text("Task Description")
                            .foregroundColor(Color(hex: "#999"))
                            .font(.callout)
                            .padding(.leading, 4)
                            .padding(.top, 8)
                    }
                    
                    TextEditor(text: $todo.desc)
                        .frame(maxHeight: 75)
                        .foregroundColor(.white)
                        .font(.callout)
                        .scrollContentBackground(.hidden)
                        .background(Color.clear)
                        .focused($focusedField, equals: .desc)
                        .onChange(of: todo.desc) {
                            validateDesc()
                        }
                }
                Divider().background(.white)
                Button(action: handleSubmit) {
                    Text("Submit")
                        .foregroundColor(.white)
                        .bold()
                }
                .buttonStyle(.borderedProminent)
                .disabled(!isFormValid)
                .controlSize(.regular)
                .padding(.top, 8)
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(hex: "#444"))
            .cornerRadius(20)
            .shadow(color: Color.black.opacity(0.3), radius: 12, y: 6)
        }
    }
}

extension TodoFormView {
    func validateTitle() -> Bool {
        if todo.title.trimmingCharacters(in: .whitespaces).isEmpty {
            titleError = "Title cannot be empty."
            return false
        }
        titleError = nil
        return true
    }

    func validateDesc() -> Bool {
        if todo.desc.trimmingCharacters(in: .whitespaces).isEmpty {
            descError = "Description cannot be empty."
            return false
        }
        descError = nil
        return true
    }
    
    func handleSubmit() -> Void {
        guard isFormValid else { return }
        
        withAnimation(.spring) {
            data.todos.insert(todo, at: 0)
        }
    
        todo = Todo(title: "", desc: "")
    }

    var isFormValid: Bool {
        validateTitle() && validateDesc()
    }
}


#Preview {
    TodoFormView()
}
