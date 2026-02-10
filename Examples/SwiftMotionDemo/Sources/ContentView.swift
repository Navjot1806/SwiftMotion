import SwiftUI
import SwiftMotion

struct ContentView: View {
    @State private var screen: String? = nil

    var body: some View {
        NavigationStack {
            Group {
                switch screen {
                case "animations": AnimationsDemo()
                case "transitions": TransitionsDemo()
                case "loading": LoadingDemo()
                case "buttons": ButtonsDemo()
                case "cards": CardsDemo()
                case "gestures": GesturesDemo()
                case "particles": ParticlesDemo()
                default: homeList
                }
            }
        }
        .onAppear {
            if let arg = ProcessInfo.processInfo.environment["DEMO_SCREEN"] {
                screen = arg
            }
        }
    }

    private var homeList: some View {
        List {
            NavigationLink("Animations") { AnimationsDemo() }
            NavigationLink("Transitions") { TransitionsDemo() }
            NavigationLink("Loading Indicators") { LoadingDemo() }
            NavigationLink("Buttons") { ButtonsDemo() }
            NavigationLink("Cards") { CardsDemo() }
            NavigationLink("Gestures") { GesturesDemo() }
            NavigationLink("Particles") { ParticlesDemo() }
        }
        .navigationTitle("SwiftMotion")
    }
}
