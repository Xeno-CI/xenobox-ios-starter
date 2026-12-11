import SwiftUI

@main
struct StarterApp: App {
    var body: some Scene {
        WindowGroup { ContentView() }
    }
}

struct Counter {
    private(set) var value = 0
    mutating func increment() { value += 1 }
}

struct ContentView: View {
    @State private var counter = Counter()

    var body: some View {
        VStack(spacing: 16) {
            Text("Hello from XenoBox").font(.largeTitle).bold()
            Text("Count \(counter.value)").font(.title2).accessibilityIdentifier("count")
            Button("Tap me") { counter.increment() }.buttonStyle(.borderedProminent)
        }
        .padding()
    }
}
