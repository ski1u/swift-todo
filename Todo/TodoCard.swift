
import SwiftUI

struct TodoCardView: View {
    let todo: Todo
    
    var body: some View {
        VStack {
            VStack(alignment: .leading) {
                Text(todo.title)
                    .textFieldStyle(.plain)
                    .bold()
                    .foregroundColor(.white)
                    .background(Color.clear)
                Divider()
                    .foregroundColor(.white)
                    .padding(.bottom, 8)
                Text(todo.desc)
                    .font(.caption)
            }
            .frame(maxWidth: 175)
            .padding()
            .background(Color(hex: "#444"))
            .cornerRadius(12)
        }
        .padding()
    }
}

#Preview {
    TodoCardView(todo: Todo(title: "Testing", desc: "This is a testing task"))
}
