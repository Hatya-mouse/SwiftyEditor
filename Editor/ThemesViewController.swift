//
//  ThemesViewController.swift
//  SwiftyEditor
//
//  Created by Shuntaro Kasatani on 2020/07/21.
//  Copyright © 2020 Shuntaro Kasatani. All rights reserved.
//

import Cocoa
import Highlightr

class ThemesViewController: NSViewController, NSTableViewDelegate, NSTableViewDataSource {

    @IBOutlet weak var tableView: NSTableView!
    @IBOutlet weak var textSize: NSTextField!
    @IBOutlet weak var numberStepper: NSStepper!
    
    var highlightr = Highlightr()!
    var preVC = ViewController()
    var values = [String]()
    var lightThemes = [
        "vs",
        "brown-paper",
        "atelier-plateau-light",
        "school-book",
        "xcode",
        "paraiso-light",
        "qtcreator_light",
        "a11y-light",
        "atelier-heath-light",
        "kimbie.light",
        "railscasts",
        "atelier-estuary-light",
        "mono-blue",
        "github-gist",
        "atelier-seaside-light",
        "color-brewer",
        "routeros",
        "lightfair",
        "gruvbox-light",
        "idea",
        "tomorrow",
        "atelier-forest-light",
        "arduino-light",
        "purebasic",
        "github",
        "atom-one-light",
        "docco",
        "ascetic",
        "isbl-editor-light",
        "atelier-cave-light",
        "atelier-sulphurpool-light",
        "darkula",
        "solarized-light",
        "atelier-savanna-light",
        "foundation",
        "googlecode",
        "atelier-dune-light",
        "grayscale",
        "atelier-lakeside-light",
        "default"
    ]
    var darkThemes = [
        "railscasts",
        "atelier-seaside-dark",
        "isbl-editor-dark",
        "atelier-sulphurpool-dark",
        "tomorrow-night-blue",
        "vs2015",
        "atelier-heath-dark",
        "rainbow",
        "kimbie.dark",
        "far",
        "atelier-dune-dark",
        "shades-of-purple",
        "solarized-dark",
        "xt256",
        "ocean",
        "tomorrow-night-eighties",
        "atom-one-dark",
        "qtcreator_dark",
        "atelier-savanna-dark",
        "pojoaque",
        "atelier-forest-dark",
        "gml",
        "tomorrow-night",
        "obsidian",
        "atelier-lakeside-dark",
        "gruvbox-dark",
        "dracula",
        "arta",
        "hopscotch",
        "nord",
        "dark",
        "monokai",
        "a11y-dark",
        "atelier-plateau-dark",
        "atelier-cave-dark",
        "ir-black",
        "tomorrow-night-bright",
        "codepen-embed",
        "atelier-estuary-dark",
        "atom-one-dark-reasonable",
        "paraiso-dark",
        "zenburn",
        "androidstudio",
        "sunburst",
        "agate",
        "hybrid",
        "darcula",
        "monokai-sublime",
        "an-old-hope"
    ]
    
    func controlTextDidChange(_ obj: Notification) {
        if let v = Float(self.textSize.stringValue) {
            if v > 4 {
                self.preVC.textView.font = NSFont(name: "SF Mono", size: CGFloat(v))
                self.preVC.markdownView.font = NSFont(name: "SF Mono", size: CGFloat(v))
                UserDefaults.standard.set(v, forKey: "fontSize")
            }
        }
        numberStepper.floatValue = UserDefaults.standard.float(forKey: "fontSize")
    }
    
    @IBAction func setFont(_ sender: Any) {
        if let v = Float(self.textSize.stringValue) {
            if v > 4 {
                self.preVC.textView.font = NSFont(name: "SF Mono", size: CGFloat(v))
                self.preVC.markdownView.font = NSFont(name: "SF Mono", size: CGFloat(v))
                UserDefaults.standard.set(v, forKey: "fontSize")
            } else {
                self.preVC.textView.font = NSFont(name: "SF Mono", size: 5)
                self.preVC.markdownView.font = NSFont(name: "SF Mono", size: 5)
                textSize.stringValue = "5"
                UserDefaults.standard.set(Float(5), forKey: "fontSize")
            }
        } else {
            self.preVC.textView.font = NSFont(name: "SF Mono", size: 13)
            self.preVC.markdownView.font = NSFont(name: "SF Mono", size: 13)
            textSize.stringValue = "13"
            UserDefaults.standard.set(Float(13), forKey: "fontSize")
        }
        numberStepper.floatValue = UserDefaults.standard.float(forKey: "fontSize")
    }
    
    @IBAction func change(_ sender: NSStepper) {
        textSize.stringValue = String(sender.floatValue)
        self.preVC.textView.font = NSFont(name: "SF Mono", size: CGFloat(Float(self.textSize.stringValue) ?? 13))
        self.preVC.markdownView.font = NSFont(name: "SF Mono", size: CGFloat(Float(self.textSize.stringValue) ?? 13))
        UserDefaults.standard.set(Float(self.textSize.stringValue) ?? 13, forKey: "fontSize")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do view setup here.
        values = highlightr.availableThemes()
        numberStepper.minValue = 5
        textSize.stringValue = String(UserDefaults.standard.float(forKey: "fontSize"))
        tableView.selectRowIndexes(IndexSet(arrayLiteral: UserDefaults.standard.integer(forKey: "theme")), byExtendingSelection: true)
        numberStepper.floatValue = UserDefaults.standard.float(forKey: "fontSize")
    }
    
    func numberOfRows(in tableView: NSTableView) -> Int {
        return values.count
    }
    
    func tableView(_ tableView: NSTableView, viewFor tableColumn: NSTableColumn?, row: Int) -> NSView? {
        let cell = tableView.makeView(withIdentifier: NSUserInterfaceItemIdentifier(rawValue: "Cell"), owner: self) as? NSTableCellView
        if let textField = cell?.textField {
            textField.stringValue = values[row]
        }
        return cell
    }
    
    @IBAction func done(_ sender: Any) {
        let row = tableView.selectedRow
        if -1 < row {
            preVC.currentTheme = row
            preVC.theme = values[row]
            print("theme: \(values[row])")
            preVC.highlightr!.setTheme(to: values[row])
            highlightr.setTheme(to: values[row])
            if darkThemes.firstIndex(of: values[row]) != nil {
                if let textView = preVC.textView {
                    textView.backgroundColor = NSColor(named: "DarkEditorColor")!
                }
                if let markdownView = preVC.markdownView {
                    markdownView.backgroundColor = NSColor(named: "DarkEditorColor")!
                }
                preVC.textView.textColor = .white
                preVC.markdownView.textColor = .white
                preVC.textView.insertionPointColor = .white
                preVC.markdownView.insertionPointColor = .white
                preVC.scrollTextView.scrollerKnobStyle = .light
                preVC.markdownView.enclosingScrollView?.scrollerKnobStyle = .light
                preVC.scrollTextView.backgroundColor = NSColor(named: "DarkEditorColor")!
            } else if lightThemes.firstIndex(of: values[row]) != nil {
                preVC.textView.backgroundColor = .white
                preVC.textView.textColor = .black
                preVC.markdownView.backgroundColor = .white
                preVC.markdownView.textColor = .black
                preVC.textView.insertionPointColor = .black
                preVC.markdownView.insertionPointColor = .black
                preVC.scrollTextView.scrollerKnobStyle = .dark
                preVC.markdownView.enclosingScrollView?.scrollerKnobStyle = .dark
                preVC.scrollTextView.backgroundColor = .white
            }
            if NSString(string: preVC.selectedFilePath).pathExtension == "md" || NSString(string: preVC.selectedFilePath).pathExtension == "html" || NSString(string: preVC.selectedFilePath).pathExtension == "htm" {
                let string = preVC.markdownView.string
                let queue = DispatchQueue(label: "HighlightrQueue")
                queue.async {
                    if let highlightrdString = self.highlightr.highlight(string) {
                        DispatchQueue.main.async {
                            self.preVC.markdownView.string = ""
                            self.preVC.markdownView.textStorage?.append(highlightrdString)
                            UserDefaults.standard.set(row, forKey: "theme")
                            self.preVC.textView.font = NSFont(name: "SF Mono", size: CGFloat(Float(self.textSize.stringValue) ?? 13))
                            self.preVC.markdownView.font = NSFont(name: "SF Mono", size: CGFloat(Float(self.textSize.stringValue) ?? 13))
                        }
                    }
                }
            } else {
                let string = preVC.textView.string
                let queue = DispatchQueue(label: "HighlightrQueue")
                queue.async {
                    if let highlightrdString = self.highlightr.highlight(string) {
                        DispatchQueue.main.async {
                            self.preVC.textView.string = ""
                            self.preVC.textView.textStorage?.append(highlightrdString)
                            UserDefaults.standard.set(row, forKey: "theme")
                            self.preVC.textView.font = NSFont(name: "SF Mono", size: CGFloat(Float(self.textSize.stringValue) ?? 13))
                            self.preVC.markdownView.font = NSFont(name: "SF Mono", size: CGFloat(Float(self.textSize.stringValue) ?? 13))
                        }
                    }
                }
            }
            if let v = Float(self.textSize.stringValue) {
                if v > 4 {
                    self.preVC.textView.font = NSFont(name: "SF Mono", size: CGFloat(v))
                    self.preVC.markdownView.font = NSFont(name: "SF Mono", size: CGFloat(v))
                    UserDefaults.standard.set(v, forKey: "fontSize")
                } else {
                    self.preVC.textView.font = NSFont(name: "SF Mono", size: 5)
                    textSize.stringValue = "5"
                    self.preVC.markdownView.font = NSFont(name: "SF Mono", size: 5)
                    UserDefaults.standard.set(Float(5), forKey: "fontSize")
                }
            } else {
                self.preVC.textView.font = NSFont(name: "SF Mono", size: 13)
                self.preVC.markdownView.font = NSFont(name: "SF Mono", size: 13)
                textSize.stringValue = "13"
                UserDefaults.standard.set(Float(13), forKey: "fontSize")
            }
            numberStepper.floatValue = UserDefaults.standard.float(forKey: "fontSize")
            dismiss(self)
        }
    }
}
