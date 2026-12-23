//
//  MainSplitViewController.swift
//  context
//
//  Created by user on 22.12.2026.
//

import Cocoa

class MainSplitViewController: NSSplitViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do view setup here.
    }
    
}


class SidebarViewController: NSViewController {
    @objc func buttonClicked(_ sender: NSButton) {
        print("Нажали кнопку: \(sender.title)")
    }

    override func loadView() {
        let v = NSView()
        let label = NSTextField(labelWithString: "WORKSPACE")
        
        let button = NSButton(title: "Contexts", target: self, action: #selector(buttonClicked(_:)))
        button.image = NSImage(systemSymbolName: "folder", accessibilityDescription: "Contexts")
        button.imagePosition = .imageLeading
        
        let stack = NSStackView(views: [label, button])
        stack.orientation = .vertical
        stack.alignment = .leading
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false
        
         v.addSubview(stack)
        
        let safe = v.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: safe.leadingAnchor, constant: 12),
            stack.topAnchor.constraint(equalTo: safe.topAnchor, constant: 12)
        ])
        self.view = v
    }
}

class ContentViewController: NSViewController {
    override func loadView() {
        let v = NSView()
        let label = NSTextField(labelWithString: "Content")
        label.translatesAutoresizingMaskIntoConstraints = false
        v.addSubview(label)
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: v.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: v.centerYAnchor),
        ])
        self.view = v
    }
}
