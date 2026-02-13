//
// Generated from: How to Access the App Delegate in Swift
// Article: https://bleepingswift.com/blog/access-app-delegate-swift
//

import SwiftUI

// AppDelegate.swift

class AppDelegate: NSObject, UIApplicationDelegate {
    var networkManager = NetworkManager()

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
        networkManager.configure()
        return true
    }
}

// In your SwiftUI app
@main
struct MyApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

// Accessing from a SwiftUI view
struct DataView: View {
    @State private var data: [String] = []

    var body: some View {
        List(data, id: \.self) { item in
            Text(item)
        }
        .task {
            if let appDelegate = UIApplication.shared.delegate as? AppDelegate {
                data = await appDelegate.networkManager.fetchData()
            }
        }
    }
}

@main
struct MyApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appDelegate.networkManager)
        }
    }
}

struct DataView: View {
    @EnvironmentObject var networkManager: NetworkManager

    var body: some View {
        // Use networkManager directly
    }
}
