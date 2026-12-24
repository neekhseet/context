//
//  MainSplitViewController.swift
//  context
//
//  Created by user on 22.12.2026.
//

import AppKit

class MainSplitViewController: NSSplitViewController, SidebarDelegate {
    func didSelectSection(_ section: SidebarSection) {
        contentVC.showSection(section: section)
    }
    
    private let sidebarVC = SidebarViewController()
    private let contentVC = ContentViewController()

    
    override func viewDidLoad() {
        super.viewDidLoad()
        sidebarVC.delegate = self
        
        splitView.isVertical = true
        splitView.dividerStyle = .thin

        let sidebarItem = NSSplitViewItem(
            sidebarWithViewController: sidebarVC
        )

        sidebarItem.minimumThickness = 200
        sidebarItem.canCollapse = false
        addSplitViewItem(sidebarItem)

        let contentItem = NSSplitViewItem(
            viewController: contentVC
        )

        contentItem.minimumThickness = 400
        addSplitViewItem(contentItem)
    }
    
}


class SidebarViewController: NSViewController
{
    @objc func buttonClicked(_ sender: NSButton)
    {
        guard let section = SidebarSection(rawValue: sender.tag)
        else { return }
        delegate?.didSelectSection(section)
    }
    
    weak var delegate: SidebarDelegate?
    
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
            button.action = act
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
    
    private func createWorkspace() -> NSStackView
    {
        let workspaceLabel = NSTextField(labelWithString: "WORKSPACE")
        let contextsButton = createSidebarButton(title: "Contexts", image: "folder", action: #selector(buttonClicked(_:)))
        contextsButton.tag = SidebarSection.contexts.rawValue
        let historyButton = createSidebarButton(title: "History", image: "clock", action: #selector(buttonClicked(_:)))
        historyButton.tag = SidebarSection.history.rawValue
        let archiveButton = createSidebarButton(title: "Archive", image:  "archivebox",  action: #selector(buttonClicked(_:)))
        archiveButton.tag = SidebarSection.archive.rawValue
        let buttonsStack = createSidebarStackView(with: [contextsButton, historyButton, archiveButton], spacing: 8)
        let workspaceStack = createSidebarStackView(with: [workspaceLabel, buttonsStack], spacing: 16)
        
        return workspaceStack
    }
    
    private func createAreas() -> NSStackView
    {
        let areasLabel = NSTextField(labelWithString: "AREAS")
        
        let devButton = createSidebarButton(title: "Development", image: "folder", action: #selector(buttonClicked(_:)))
        let eduButton = createSidebarButton(title: "Education", image: "folder", action: #selector(buttonClicked(_:)))
        let persButton = createSidebarButton(title: "Personal", image: "folder", action: #selector(buttonClicked(_:)))
        
        let addMoreButton = NSButton(title: "Add more", image: NSImage(systemSymbolName: "plus", accessibilityDescription: "Add more")!, target: self, action: #selector(buttonClicked(_:)))
        addMoreButton.bezelStyle = .badge
        
        let buttonsStack = createSidebarStackView(with: [devButton, eduButton, persButton, addMoreButton], spacing: 8)
        let areasStack = createSidebarStackView(with: [areasLabel, buttonsStack], spacing: 16)
        
        return areasStack
    }

    override func loadView()
    {
        let v = NSView()
        let safe = v.safeAreaLayoutGuide
        
        let sidebarSectionsStack = createSidebarStackView(with: [createWorkspace(), createAreas()], spacing: 24)
        sidebarSectionsStack.setHuggingPriority(.required, for: .vertical)
        
        let spacer = NSView()
        spacer.setContentHuggingPriority(.init(1), for: .vertical)
        
        let settingsButton = createSidebarButton(title: "Settings", image: "gear", action: #selector(buttonClicked(_:)))

        let sidebarStack = NSStackView(views: [sidebarSectionsStack, spacer, settingsButton])
        sidebarStack.orientation = .vertical
        sidebarStack.alignment = .leading
        sidebarStack.spacing = 0
        sidebarStack.setHuggingPriority(.init(1), for: .vertical)
        sidebarStack.translatesAutoresizingMaskIntoConstraints = false
        
        v.addSubview(sidebarStack)
        
        NSLayoutConstraint.activate([
            sidebarStack.topAnchor.constraint(equalTo: safe.topAnchor, constant: 20),
            sidebarStack.leadingAnchor.constraint(equalTo: safe.leadingAnchor, constant: 16),
            sidebarStack.trailingAnchor.constraint(equalTo: safe.trailingAnchor, constant: -16),
            sidebarStack.bottomAnchor.constraint(equalTo: safe.bottomAnchor, constant: -20),
        ])
        
        
        self.view = v
    }
}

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
        let v = NSView()
        
        label.translatesAutoresizingMaskIntoConstraints = false
        v.addSubview(label)
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: v.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: v.centerYAnchor),
        ])
        self.view = v
    }
}

enum SidebarSection: Int {
    case contexts, history, archive
}


protocol SidebarDelegate: AnyObject {
    func didSelectSection(_ section: SidebarSection)
}
