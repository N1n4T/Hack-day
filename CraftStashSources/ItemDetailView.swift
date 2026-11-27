import SwiftUI
import SwiftData

/// Item page: image, name and where it's kept at the top, then details.
struct ItemDetailView: View {
    @Bindable var item: Item

    var body: some View {
        List {
            Section {
                ItemImage(item: item)
                    .frame(maxWidth: .infinity)
                    .frame(height: 240)
                    .listRowInsets(EdgeInsets())
                VStack(alignment: .leading, spacing: 4) {
                    Text(item.name)
                        .font(.title2.bold())
                    Text([item.brand, item.productLine].filter { !$0.isEmpty }.joined(separator: " · "))
                        .foregroundStyle(.secondary)
                }
            }

            Section("Where it's kept") {
                if item.stockLines.isEmpty {
                    Label("Needs a location", systemImage: "mappin.slash")
                        .foregroundStyle(.orange)
                } else {
                    ForEach(item.stockLines) { line in
                        LabeledContent(line.location?.path ?? "Unknown place", value: "× \(line.quantity)")
                    }
                }
                Stepper("Quantity: \(item.quantity)", value: $item.quantity, in: 0...999)
            }

            Section("Details") {
                LabeledContent("Category", value: "\(item.category) › \(item.typeName)")
                if !item.productCode.isEmpty {
                    LabeledContent("Product code", value: item.productCode)
                }
                if !item.themes.isEmpty {
                    LabeledContent("Themes", value: item.themes.joined(separator: ", "))
                }
                LabeledContent("Added from", value: item.source)
                if item.needsDetails {
                    Label("Category or details to check", systemImage: "exclamationmark.circle")
                        .foregroundStyle(.orange)
                }
            }

            if let link = item.productPageURL, let url = URL(string: link) {
                Section {
                    Link(destination: url) {
                        Label("Open product page", systemImage: "safari")
                    }
                }
            }
        }
        .navigationTitle(item.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
