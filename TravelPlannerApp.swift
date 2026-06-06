import SwiftUI

@main
struct TravelPlannerApp: App {
    @StateObject private var store = TravelStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
        }
    }
}
