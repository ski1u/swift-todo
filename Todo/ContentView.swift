import SwiftUI

struct ContentView: View {
    @EnvironmentObject var data: Todos
    
    var body: some View {
        VStack {
            Logo()
            TodoFormView()
            VStack {
                if data.todos.isEmpty {
                    Text("Seems like there's no tasks here.. Try adding one!")
                } else {
                    ForEach(data.todos) {todo in
                        TodoCardView(todo: todo)
                    }
                }
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
        .environmentObject(Todos())
}
