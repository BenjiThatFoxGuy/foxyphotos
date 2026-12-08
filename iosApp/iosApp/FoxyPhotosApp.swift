import SwiftUI

@main
struct FoxyPhotosApp: App {
    init() {
        #if os(iOS)
        // BGTaskScheduler handlers must be registered before launch completes,
        // otherwise the app cannot submit background work later.
        IOSBackgroundJobs.register()
        #endif
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
