//
//  AppDelegate.swift
//  context
//
//  Created by user on 22.12.2026.
//

import AppKit

@MainActor
class AppDelegate: NSObject, NSApplicationDelegate {

    private var window: NSWindow!

    func applicationDidFinishLaunching(
        _ notification: Notification
    ) {
        print("Application launched")
        window = NSWindow(
            contentRect: NSRect(
                x: 0, y: 0,
                width: 1200, height: 800
            ),
            styleMask: [
                .titled,
                .closable,
                .miniaturizable,
                .resizable
            ],
            backing: .buffered,
            defer: false
        )

        window.title = "context"
        window.contentViewController = MainSplitViewController()
        window.center()
        window.makeKeyAndOrderFront(nil)
        
        NSApp.activate()
    }
}
