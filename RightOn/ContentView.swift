import SwiftUI

struct ContentView: View {

    //@State is a property wrapper -- if it changes the view will recompute its body
    @State private var animateGradient = false

    //these are both variables
    var activities = ["Archery", "Baseball", "Basketball", "Bowling", "Boxing", "Cricket", "Curling", "Fencing", "Golf", "Hiking", "Lacrosse", "Rugby", "Squash"]
    var selected = "Archery"

    var body: some View {
        //ZStack is our background
        ZStack {
            //the background is actually a linear gradient
            LinearGradient(
                gradient: Gradient(colors: [
                    animateGradient ? .blue : .purple,  //i don't understand why we need animatedGradient here
                    animateGradient ? .yellow : .orange
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            //this animation will be started when the watched value is toggled (when .onAppear() is called)
            //and will reverse when it's done
            .animation(.easeInOut(duration: 5).repeatForever(autoreverses: true), value: animateGradient)

            //then we have a vstack in the middle
            VStack {
                //the top thing in our vstack is a title
                Text("HERE'S A TITLE BRO")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)

                //then we have another vstack with an image and some more text
                VStack {
                    // this image is an SF symbol: https://developer.apple.com/sf-symbols/
                    //i have an app called SF Symbols that shows them all
                    Image(systemName: "guitars")
                        .font(.system(size: 100))//you can control the size of these images just like if they were a font
                        .foregroundStyle(.white)

                    //this: \(variableName), is how we access the content of a variable
                    Text("I LOVE ME SOME \(selected) BRO!")
                        .foregroundColor(.white)
                }
                .padding()

                Button("here's a button") {

                    //var is for a variable
                    var myVariable = 42
                    //which you can edit
                    myVariable = 50
                    //but let is for constants, which you don't have to set at compile time but can only set exactly once
                    let myConstant = myVariable
                }
                .buttonStyle(.borderedProminent)
            }
        }
        //when the view appears, toggle this, which will trigger a recalculation of the view body
        .onAppear {
            animateGradient.toggle()
        }
    }
}

#Preview {
    ContentView()
}
