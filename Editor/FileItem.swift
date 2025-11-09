//
//  FileItem.swift
//  SwiftyEditor
//
//  Created by Shuntaro Kasatani on 2020/07/20.
//  Copyright © 2020 Shuntaro Kasatani. All rights reserved.
//

import Cocoa

class FileNode: NSObject {
    var path: String?
    var name: String?
    var children: [FileNode]?
    var isDirectory: Bool?
    init(_ path: String, children: [FileNode]?) {
        self.path = path
        name = NSString(string: path).lastPathComponent
        if let children = children {
            self.children = children
            self.isDirectory = true
        } else {
            self.children = nil
            self.isDirectory = false
        }
    }
}
