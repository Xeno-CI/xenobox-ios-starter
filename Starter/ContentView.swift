import SwiftUI

struct ContentView: View{
    var body: some View {
        VStack(spacing: 16){
            Image(systemName: "building.two.fill")
                .font(.system(size: 64, weight: .semibold))
                .foregroundColor(.accent)
            Text("My first iOS build!")
                .font(.title2.bold())
            Text("Built with SwiftUI and XenoBox")
                .foregroundColor(.secondary)
        }
        .padding(32)
    }
}
