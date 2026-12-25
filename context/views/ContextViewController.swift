//
//  ContextViewController.swift
//  context
//
//  Created by user on 25.12.2026.
//

import AppKit

class ContextViewController: NSViewController {
    
    @objc func addContextButtonClicked(_ sender: NSButton)
    {
        print(sender)
    }
    private func setupUI()
    {
        let label = NSTextField(labelWithString: "Contexts")
        let addContextButton = NSButton(title: "Add context", image: NSImage(systemSymbolName: "plus", accessibilityDescription: "Add context")!, target: self, action: #selector(addContextButtonClicked(_:)))
        let headerStack = NSStackView(views: [label, addContextButton])
        view.addSubview(headerStack)
    }
    
    override func loadView()
    {
        self.view = NSView()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
}
