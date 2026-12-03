import SwiftUI

@main
struct WebsiteFrameApp: App {
    var body: some Scene {
        WindowGroup {
            WebViewScreen()
                .statusBarHidden(true)
        }
    }
}
