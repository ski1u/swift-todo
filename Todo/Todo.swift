import SwiftUI
internal import Combine

class Todos : ObservableObject {
    @Published var todos = [
//        Todo(title: "Testing", desc: "This is a testing task", isComplete: false),
//        Todo(title: "Testing", desc: "This is a testing task", isComplete: false),
//        Todo(title: "Testing", desc: "This is a testing task", isComplete: false),
//        Todo(title: "Testing", desc: "This is a testing task", isComplete: false),
//        Todo(title: "Testing", desc: "This is a testing task", isComplete: false)
    ]
}

struct Todo : Identifiable, Equatable {
    var title: String
    var desc: String
    var isComplete: Bool = false
    
    var dateCreated: Date = .now
    var dateUpdated: Date = .now
    
    var id = UUID()
}
