import SwiftUI

struct TodoFormView: View {
    @State private var title: String = ""
    @State private var desc: String = ""
    
    var body: some View {
        VStack {
            VStack(alignment: .leading) {
                TextField("Task Title", text: $title)
                    .textFieldStyle(.plain)
                    .bold()
                    .foregroundColor(.white)
                    .background(Color.clear)
                Divider()
                    .foregroundColor(.white)
                ZStack(alignment: .topLeading) {
                    if desc.isEmpty {
                        Text("Task Desc")
                            .foregroundColor(.gray)
                            .font(.caption)
                            .padding(.leading, 4)
                    }
                    
                    TextEditor(text: $desc)
                        .frame(maxHeight: 75)
                        .scrollContentBackground(.hidden)
                        .background(Color.clear)
                }
                Divider().foregroundColor(.white)
                Button("Submit") {
                    
                }
                .background(.blue)
                .cornerRadius(6)
                .padding(.top, 6)
            }
            .frame(maxWidth: 175)
            .padding()
            .background(Color(hex: "#444"))
            .cornerRadius(12)
        }
    }
}

#Preview {
    TodoFormView()
}
