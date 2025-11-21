import SwiftUI

struct Logo: View {
    var body: some View {
        Text("todo.")
            .font(.largeTitle)
            .foregroundColor(.white)
            .tracking(-3)
            .bold()
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        Logo()
    }
}
