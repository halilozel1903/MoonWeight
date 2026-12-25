import SwiftUI

struct WeightView: View {
    @State private var text = ""
    @FocusState private var isEditing: Bool

    private var weight: Double? { parseWeight(text) }

    var body: some View {
        NavigationStack {
            List {
                Section("Your weight on the Earth") {
                    HStack {
                        TextField("For example 72", text: $text)
                            .keyboardType(.decimalPad)
                            .focused($isEditing)
                            .accessibilityIdentifier("weight")
                        Text("kg").foregroundStyle(.secondary)
                    }
                    if weight == nil, !text.isEmpty {
                        Text("Enter a number above zero.").foregroundStyle(.red)
                    }
                }
                Section("On the Moon") {
                    Label {
                        Text(result(on: .moon)).font(.largeTitle.bold())
                    } icon: {
                        Image(systemName: "moon.fill").foregroundStyle(.yellow)
                    }
                    .padding(.vertical, 8)
                }
                Section("On the planets") {
                    ForEach(World.allCases.filter { $0 != .moon }) { world in
                        LabeledContent(world.rawValue, value: result(on: world))
                    }
                }
            }
            .navigationTitle("Moon Weight")
            .toolbar {
                ToolbarItemGroup(placement: .keyboard) {
                    Spacer()
                    Button("Done") { isEditing = false }
                }
            }
        }
    }

    private func result(on world: World) -> String {
        guard let weight else { return "–" }
        return world.weight(for: weight).formatted(.number.precision(.fractionLength(1))) + " kg"
    }
}

#Preview {
    WeightView()
}
