//
//  MainSplitViewController.swift
//  context
//
//  Created by user on 22.12.2026.
//

import AppKit

class MainSplitViewController: NSSplitViewController {
    
    private let sidebarVC = SidebarViewController()
    private let contentVC = ContentViewController()

    
    override func viewDidLoad() {
        super.viewDidLoad()

        splitView.isVertical = true
        splitView.dividerStyle = .thin

        let sidebarItem = NSSplitViewItem(
            sidebarWithViewController: sidebarVC
        )

        sidebarItem.minimumThickness = 200
        sidebarItem.canCollapse = true
        addSplitViewItem(sidebarItem)

        let contentItem = NSSplitViewItem(
            viewController: contentVC
        )

        contentItem.minimumThickness = 400
        addSplitViewItem(contentItem)
    }
    
}


class SidebarViewController: NSViewController {
    @objc func buttonClicked(_ sender: NSButton) {
        print("Нажали кнопку: \(sender.title)")
    }
    
    private func createSidebarButton(title: String, image: String?, action: Selector?) -> NSButton
    {
        let button = NSButton()
        button.title = title
        
        button.isBordered = false
        button.wantsLayer = true
        button.layer?.backgroundColor = NSColor.clear.cgColor
        
        if let img = image {
            button.image = NSImage(systemSymbolName: img, accessibilityDescription: title)
            button.imagePosition = .imageLeading
        }
        if let act = action {
            button.target = self
            button.action = action
        }
        
        
        return button
    }
    
    private func createSidebarStackView(with views: [NSView], spacing: CGFloat) -> NSStackView
    {
        let stack = NSStackView(views: views)
        stack.orientation = .vertical
        stack.alignment = .leading
        stack.spacing = spacing
        return stack
    }
    
    private func createWorkspace(parent view: NSView, safe area: NSLayoutGuide)
    {
        let workspaceLabel = NSTextField(labelWithString: "WORKSPACE")
        let contextsButton = createSidebarButton(title: "Contexts", image: "folder", action: #selector(buttonClicked(_:)))
        let historyButton = createSidebarButton(title: "History", image: "clock", action: #selector(buttonClicked(_:)))
        let archiveButton = createSidebarButton(title: "Archive", image:  "archivebox",  action: #selector(buttonClicked(_:)))
        
        let workspaceStack = NSStackView(views: [workspaceLabel, buttonsStack])
        workspaceStack.orientation = .vertical
        workspaceStack.spacing = 16
        workspaceStack.alignment = .leading
        workspaceStack.translatesAutoresizingMaskIntoConstraints = false
        v.addSubview(workspaceStack)
        
        NSLayoutConstraint.activate([
            workspaceStack.leadingAnchor.constraint(equalTo: safe.leadingAnchor, constant: 10),
            workspaceStack.topAnchor.constraint(equalTo: safe.topAnchor, constant: 20)
        ])
    }

    override func loadView() {
        var v = NSView()
        // note workspace section is here
        let safe = v.safeAreaLayoutGuide
        createWorkspace(parent: v, safe: safe)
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
