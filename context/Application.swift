//
//  Application.swift
//  context
//
//  Created by user on 22.12.2026.
//

import Foundation
import AppKit

@main
struct Application {
    @MainActor
    static func main() {
        let app = NSApplication.shared
        let delegate = AppDelegate()

        app.delegate = delegate
        app.setActivationPolicy(.regular)
        app.run()
    }
}
