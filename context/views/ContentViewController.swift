//
//  ContentViewController.swift
//  context
//
//  Created by user on 25.12.2026.
//

import Foundation
import AppKit

class ContentViewController: NSViewController
{
    private func switchContentView(to newView: NSView) {
        view.subviews.forEach { $0.removeFromSuperview() }
        
        newView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(newView)
        
        NSLayoutConstraint.activate([
            newView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            newView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            newView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            newView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor)
        ])
    }
    let label = NSTextField(labelWithString: "Contexts")
    func showSection(section: SidebarSection)
    {
        let alabel = NSTextField(labelWithString: "Contexts")
        let blabel = NSTextField(labelWithString: "History")
        let clabel = NSTextField(labelWithString: "Archive")
        
        switch(section)
        {
        case .archive:
            switchContentView(to: alabel)
        case .contexts:
            switchContentView(to: blabel)
        case .history:
            switchContentView(to: clabel)
        }
        
    }
    override func loadView()
    {
        self.view = NSView()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        switchContentView(to: label)
    }
}


