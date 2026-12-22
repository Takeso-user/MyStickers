import SwiftUI

struct ContentView: View {
    private let names = [
        "01-hello", "02-heart", "03-thumbs-up", "04-wow",
        "05-ice-cream", "06-laugh", "07-kiss", "08-sleepy",
        "09-sad", "10-thanks", "11-angry", "12-thinking",
        "13-ok", "14-hug", "15-party", "16-shrug"
    ]
    private let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                Text("Mini Elza")
                    .font(.largeTitle.bold())
                Text("Открой Messages, зайди в чат, нажми + и выбери «Mini Elza».")
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.secondary)
                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(names, id: \.self) { name in
                        if let image = stickerImage(name) {
                            Image(uiImage: image)
                                .resizable()
                                .scaledToFit()
                        }
                    }
                }
            }
            .padding()
        }
    }

    private func stickerImage(_ name: String) -> UIImage? {
        guard let path = Bundle.main.path(forResource: name, ofType: "png") else { return nil }
        return UIImage(contentsOfFile: path)
    }
}
