//import SwiftUI
//internal import Combine
//
//class Todos : ObservableObject {
//    @Published var todos = [
//        Todo(title: "Testing Task.", desc: "This is a testing task!"),
//    ]
//}
//
//struct Todo : Identifiable, Equatable {
//    var title: String
//    var desc: String
//    var isComplete: Bool = false
//    
//    var dateCreated: Date = .now
//    var dateUpdated: Date = .now
//    
//    var id = UUID()
//}

// ---

 import SwiftUI
 import SwiftData

 @Model
 final class Todo {
     var title: String
     var desc: String
     var isComplete: Bool
     
     var dateCreated: Date
     var dateUpdated: Date
     
     init(
         title: String,
         desc: String,
         isComplete: Bool = false,
         dateCreated: Date = .now,
         dateUpdated: Date = .now
     ) {
         self.title = title
         self.desc = desc
         self.isComplete = isComplete
         self.dateCreated = dateCreated
         self.dateUpdated = dateUpdated
     }
 }
