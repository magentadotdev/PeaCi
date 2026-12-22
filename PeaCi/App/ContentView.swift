import SwiftUI

struct ContentView: View {
    @State private var emulator = EmulatorManager()

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                VStack(spacing: 8) {
                    Image(systemName: "desktopcomputer")
                        .font(.system(size: 48, weight: .light))
                        .foregroundStyle(.tint)

                    Text("PeaCi")
                        .font(.largeTitle.bold())

                    Text("Your PC. Your pocket.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding(.top, 36)

                VStack(alignment: .leading, spacing: 12) {
                    Label("Emulator", systemImage: "cpu")
                        .font(.headline)

                    HStack {
                        Circle()
                            .fill(emulator.isAvailable ? .green : .orange)
                            .frame(width: 9, height: 9)

                        Text(emulator.statusText)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                        Spacer()
                    }

                    Text("The emulator core is not connected yet. This build establishes the native iOS app foundation.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 18))

                Spacer()

                Text("Early development · 0.1.0")
                    .font(.caption)
                    .foregroundStyle(.tertiary)
                    .padding(.bottom, 12)
            }
            .padding(.horizontal, 22)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar(.hidden, for: .navigationBar)
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    ContentView()
}
