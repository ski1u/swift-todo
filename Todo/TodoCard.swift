
import SwiftUI

struct TodoCardView: View {
    var todo: Todo
    
    var body: some View {
        VStack {
            VStack(alignment: .leading) {
                Text(todo.title)
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                Divider()
                    .background(.white)
                    .padding(.bottom, 8)
                Text(todo.desc)
                    .font(.callout)
                    .foregroundColor(.white)
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(hex: "#444"))
            .cornerRadius(20)
            .shadow(color: Color.black.opacity(0.3), radius: 12, y: 6)
        }
    }
}

extension TodoCardView {
    func toggleCompletion() -> Void {
        // todo.isComplete.toggle()
    }
}

#Preview {
    TodoCardView(todo: Todo(title: "Testing", desc: "This is a testing task"))
}
