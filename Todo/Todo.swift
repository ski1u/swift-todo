import SwiftUI
internal import Combine

class Todos : ObservableObject {
    @Published var todos = [
        Todo(title: "Testing", desc: "This is a testing task", isComplete: false),
    ]
}

struct Todo : Identifiable {
    var title: String
    var desc: String
    var isComplete: Bool = false
    
    var id = UUID()
}
