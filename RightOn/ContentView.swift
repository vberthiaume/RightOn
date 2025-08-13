import SwiftUI

struct ContentView: View {

    //@State is a property wrapper -- if it changes the view will recompute its body
    @State private var animateGradient = false

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    animateGradient ? .blue : .purple,
                    animateGradient ? .yellow : .blue
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            .animation(.easeInOut(duration: 5).repeatForever(autoreverses: true), value: animateGradient)

            VStack {
                Image(systemName: "globe")
                    .imageScale(.large)
                    .foregroundStyle(.white)
                Text("Hello, world!")
                    .foregroundColor(.white)
            }
            .padding()
        }
        .onAppear {
            animateGradient.toggle()
        }
    }
}

#Preview {
    ContentView()
}
