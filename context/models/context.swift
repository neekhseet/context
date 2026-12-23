//
//  context.swift
//  context
//
//  Created by user on 23.12.2026.
//

import Foundation
import AppKit

struct Context: Identifiable {
    let id = UUID()
    
    var image: String
    var title: String
    var description: String
    
    var appsPID: [String]
    
    var lastSaved: Date
    var isRunning: Bool
    
    var whereStopped: String
    var notes: [String]
}
