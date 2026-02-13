//
// Generated from: How to Access the App Delegate in Swift
// Article: https://bleepingswift.com/blog/access-app-delegate-swift
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        Button("Trigger App Delegate Method") {
            if let appDelegate = UIApplication.shared.delegate as? AppDelegate {
                appDelegate.performBackgroundTask()
            }
        }
    }
}
