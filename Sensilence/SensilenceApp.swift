import SwiftUI
import SwiftData

@main
struct SensilenceApp: App {
    let container: ModelContainer

    init() {
        do {
            let schema = Schema([
                AlbumModel.self,
                SongModel.self,
            ])
            let config = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
            let modelContainer = try ModelContainer(for: schema, configurations: [config])
            self.container = modelContainer

            // Populate fallback data immediately on launch if database is empty
            APIClient.shared.populateFallbackDataIfNeeded(modelContext: modelContainer.mainContext)

            #if DEBUG
            let validation = CatalogValidator.validateDataIntegrity()
            if !validation.isValid {
                print("Data Integrity Assertion Failed: \(validation.report)")
            } else {
                print("Catalog Data Integrity Verified:\n\(validation.report)")
            }
            #endif
        } catch {
            fatalError("Failed to initialize SwiftData ModelContainer: \(error)")
        }
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(.dark)
                .task {
                    await APIClient.shared.syncCatalog(modelContext: container.mainContext)
                }
        }
        .modelContainer(container)
    }
}
