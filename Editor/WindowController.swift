//
//  WindowController.swift
//  SwiftyEditor
//
//  Created by Shuntaro Kasatani on 2020/07/19.
//  Copyright © 2020 Shuntaro Kasatani. All rights reserved.
//

import Cocoa

class WindowController: NSWindowController {
    override func windowDidLoad() {
        super.windowDidLoad()
        // Implement this method to handle any initialization after your window controller's window has been loaded from its nib file.
    }

    @IBAction func new(_ sender: Any) {
        NotificationCenter.default.post(name: .newNotifyName, object: nil)
    }
    
    @IBAction func save(_ sender: Any) {
        NotificationCenter.default.post(name: .saveNotifyName, object: nil)
    }
}
