import SwiftUI

@main
struct DeveloperToolsApp: App {
    @AppStorage("appTheme") private var appTheme: String = "dark"
    
    var colorScheme: ColorScheme? {
        switch appTheme {
        case "light": return .light
        case "dark": return .dark
        default: return nil
        }
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(colorScheme)
        }
    }
}
