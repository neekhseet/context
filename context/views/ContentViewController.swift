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
    private func switchContentView(to newController: NSViewController) {
        
        for child in children {
              child.view.removeFromSuperview()
              child.removeFromParent()
          }

          addChild(newController)

          let newView = newController.view
          newView.translatesAutoresizingMaskIntoConstraints = false
          view.addSubview(newView)
        let safe = view.safeAreaLayoutGuide
          NSLayoutConstraint.activate([
              newView.leadingAnchor.constraint(equalTo: safe.leadingAnchor, constant: 16),
              newView.trailingAnchor.constraint(equalTo: safe.trailingAnchor, constant: -16),
              newView.topAnchor.constraint(equalTo: safe.topAnchor, constant: 40)
          ])
        //
        //        children.forEach { removeChild(at: $0.) }
        //        addChild(newView)
        //
        //        newView.translatesAutoresizingMaskIntoConstraints = false
        //        view.addSubview(newView)
        //
        //        NSLayoutConstraint.activate([
        //            newView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
        //            newView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
        //            newView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
        //            newView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor)
        //        ])
    }
    
    
    
    let label = NSTextField(labelWithString: "Contexts")
    func showSection(section: SidebarSection)
    {
        switch(section)
        {
        case .archive:
            switchContentView(to: ContextViewController())
        case .contexts:
            switchContentView(to: ContextViewController())
        case .history:
            switchContentView(to: ContextViewController())
        }
        
    }
    override func loadView()
    {
        self.view = NSView()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        switchContentView(to: ContextViewController())
    }
}


