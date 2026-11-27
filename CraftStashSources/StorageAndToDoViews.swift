import SwiftUI
import SwiftData

/// Storage tab. The location tree and furniture builder come in a later slice.
struct StorageView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView {
                Label("Storage is coming next", systemImage: "archivebox")
            } description: {
                Text("You'll build rooms, furniture and containers here, then put items away a container at a time.")
            }
            .navigationTitle("Storage")
        }
    }
}

/// To do tab: lists of items that need something from you.
struct ToDoView: View {
    @Query(sort: \Item.name) private var items: [Item]

    private var needsDetails: [Item] { items.filter(\.needsDetails) }
    private var needsLocation: [Item] { items.filter(\.needsLocation) }

    var body: some View {
        NavigationStack {
            List {
                NavigationLink {
                    ItemResults(items: needsDetails).navigationTitle("Needs details")
                } label: {
                    LabeledContent {
                        Text("\(needsDetails.count)")
                    } label: {
                        Label("Needs details", systemImage: "exclamationmark.circle")
                    }
                }
                NavigationLink {
                    ItemResults(items: needsLocation).navigationTitle("Needs a location")
                } label: {
                    LabeledContent {
                        Text("\(needsLocation.count)")
                    } label: {
                        Label("Needs a location", systemImage: "mappin.slash")
                    }
                }
            }
            .navigationTitle("To do")
            .navigationDestination(for: Item.self) { ItemDetailView(item: $0) }
        }
        .badge(needsDetails.count + needsLocation.count)
    }
}
