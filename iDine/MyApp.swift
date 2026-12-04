import SwiftUI

@main struct MyApp: App {
    @StateObject var order = Order()
    @StateObject var favorites = Favorites()

    var body: some Scene {
        WindowGroup {
            MainView()
                .environmentObject(order)
                .environmentObject(favorites)
        }
    }
}
