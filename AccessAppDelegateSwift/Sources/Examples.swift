//
// Generated from: How to Access the App Delegate in Swift
// Article: https://bleepingswift.com/blog/access-app-delegate-swift
//

import UIKit

if let appDelegate = UIApplication.shared.delegate as? AppDelegate {
    // Access your app delegate properties and methods
    appDelegate.someProperty = "value"
    appDelegate.someMethod()
}
