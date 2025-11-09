//
//  DropDownMenu.swift
//  SwiftyEditor
//
//  Created by Shuntaro Kasatani on 2020/07/28.
//  Copyright © 2020 Shuntaro Kasatani. All rights reserved.
//

import Cocoa

protocol CompletionViewDataSource {
    func numberOfRows(in completionView: CompletionView) -> Int
    func completionView(_ completionView: CompletionView, itemForRow row: Int) -> String
}

protocol CompletionViewDelegate {
    func completionView(_ completionView: CompletionView, didChangeSelectionAt row: Int, in section: Int)
    func completionView(_ completionView: CompletionView, didEnterRowAt row: Int, in section: Int)
}

extension CompletionViewDataSource {
    func completionView(_ completionView: CompletionView, didChangeSelectionAt row: Int, in section: Int) {}
    func completionView(_ completionView: CompletionView, didEnterRowAt row: Int, in section: Int) {}
}

class CompletionView: NSView, NSTableViewDelegate, NSTableViewDataSource {
    
    var tableView = NSTableView()
    var scrollView = NSScrollView()
    var returnButton = NSButton()
    var escapeButton = NSButton()
    var tabButton = NSButton()
    
    var dataSource: CompletionViewDataSource?
    var delegate: CompletionViewDelegate?
    
    override func draw(_ dirtyRect: NSRect) {
        super.draw(dirtyRect)
        // Drawing code here.
        escapeButton.keyEquivalent = "\u{1b}"
        returnButton.keyEquivalent = "\r"
        tabButton.keyEquivalent = "\u{09}"
        escapeButton.frame = frame
        returnButton.frame = frame
        tabButton.frame = frame
        addSubview(returnButton)
        addSubview(escapeButton)
        addSubview(tabButton)
        scrollView.frame = self.frame
        addSubview(scrollView)
        scrollView.topAnchor.constraint(equalTo: topAnchor).isActive = true
        scrollView.bottomAnchor.constraint(equalTo: bottomAnchor).isActive = true
        scrollView.leftAnchor.constraint(equalTo: leftAnchor).isActive = true
        scrollView.rightAnchor.constraint(equalTo: rightAnchor) .isActive = true
    }
    
    func reloadData() {
        tableView.reloadData()
    }
    
    func numberOfRows(in tableView: NSTableView) -> Int {
        return dataSource?.numberOfRows(in: self) ?? 0
    }
    
    func tableView(_ tableView: NSTableView, viewFor tableColumn: NSTableColumn?, row: Int) -> NSView? {
        let view = NSTableCellView()
        view.textField?.stringValue = dataSource?.completionView(self, itemForRow: row) ?? ""
        return view
    }
    
}
