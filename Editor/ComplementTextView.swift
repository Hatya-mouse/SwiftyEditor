//
//  ComplementTextView.swift
//  SwiftyEditor
//
//  Created by Shuntaro Kasatani on 2020/07/21.
//  Copyright © 2020 Shuntaro Kasatani. All rights reserved.
//

import Cocoa

public class ComplementTextView: NSTextView {
    
    // タグの候補（簡単のため固定のものを配列で用意）
    var candidates = [
        "class - Subclass",
        "final - class Attribute",
        "as ",
        "as? ",
        "as! ",
        "let - Let Declaration",
        "var - Var Declaration",
        "String",
        "Character",
        "struct - Struct",
        "Dictionary",
        "Int",
        "UInt",
        "URL",
        "Float",
        "Double",
        "typealias - Typealias Declaration",
        "import - Import Declaration",
        "private ",
        "init - Initializer Declaration",
        "required init - Required Initializer Declaration",
        "static ",
        "Array",
        "func - Function Statement",
        "required ",
        "override ",
        "if - If Statement",
        "if let - If-Let Statement",
        "guard - Guard Declaration",
        "guard let - Guard-Let Declaration",
        "return",
        "super",
        "break",
        "try ",
        "try? ",
        "try! ",
        "is",
        "in",
        "case ",
        "Bool",
        "true",
        "false",
        "else ",
        "Error",
        "self",
        "switch ",
        "enum - Enumerated Type Declaration",
        "protocol ",
        "objc ",
        "extension ",
        "didSet ",
        "set",
        "get",
        "weak ",
        "public ",
        "rethrows",
        "throws",
        "throw",
        "catch ",
        "do - Do-Catch Declaration" ,
        "for - For-In Loop",
        "while - While Loop",
        "repeat - Repeat-While Loop",
        "#selector",
        "Selector",
        "default",
        "open"
    ]

    var hontoCandidates = [
        "class ",
        "final ",
        "as ",
        "as? ",
        "as! ",
        "let ",
        "var ",
        "String",
        "Character",
        "struct ",
        "Dictionary",
        "Int",
        "UInt",
        "URL",
        "Float",
        "Double",
        "typealias ",
        "import ",
        "private ",
        "init",
        "required init",
        "static ",
        "Array",
        "func ",
        "required ",
        "override ",
        "if ",
        "if let ",
        "guard ",
        "guard let ",
        "return",
        "super",
        "break",
        "try ",
        "try? ",
        "try! ",
        "is",
        "in",
        "case ",
        "Bool",
        "true",
        "false",
        "else ",
        "Error",
        "self",
        "switch ",
        "enum ",
        "protocol ",
        "@objc func ",
        "extension ",
        "didSet ",
        "set",
        "get",
        "weak ",
        "public ",
        "rethrows",
        "throws",
        "throw",
        "catch ",
        "do ",
        "for ",
        "while ",
        "repeat ",
        "#selector",
        "Selector",
        "default",
        "open "
    ]
    
    typealias Tag = (text: String, range: NSRange)
    
    // 現在補完候補のテーブルが出ているかどうか判断するフラグ
    private var isComplementing: Bool = false
    private var complementRange = NSRange()
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        font = NSFont(name: "SF Mono", size: 20)
    }
    
    // ここから下が重要
    private func extractTags() -> [Tag] {
        let text = string
        let pattern = "()([A-z]+)"
        guard let regex = try? NSRegularExpression(pattern: pattern) else { return [] }
        let matches = regex.matches(in: text, options: [], range: NSRange(location: 0, length: text.count))
        return matches.map { (result) -> Tag in
            let text = (text as NSString).substring(with: result.range(at: 2))
            return (text, result.range(at: 2))
        }
    }
    
    public override func keyUp(with event: NSEvent) {
        super.keyUp(with: event)
        let caretPosition = selectedRanges.first?.rangeValue.location
        let tags = extractTags()
        tags.forEach { (tag) in
            if tag.range.upperBound == caretPosition {
                complementRange = NSRange(
                                      location: tag.range.location,
                                      length: tag.range.length
                                  )
            }
        }
        if complementRange.length > 0 && !isComplementing {
            isComplementing = true
            complete(self)
        }
    }
    
    // 置換する領域
    public override var rangeForUserCompletion: NSRange {
        return complementRange
    }
    
    // 補完候補を指定するやつ
    public override func completions(forPartialWordRange charRange: NSRange, indexOfSelectedItem index: UnsafeMutablePointer<Int>) -> [String]? {
        guard let range = Range(charRange, in: string) else { return nil }
        let candidates = getCandidates(String(string[range]))
        if candidates.isEmpty {
            isComplementing = false
            complementRange = NSRange()
        }
        return candidates
    }
    
    // 補完候補一覧テーブルに対して操作を行った時に呼ばれるもの
    // movement から操作が決定操作だったのか，矢印キーによる選択操作だったのか判別可能
    public override func insertCompletion(_ word: String, forPartialWordRange charRange: NSRange, movement: Int, isFinal flag: Bool) {
        if flag {
            isComplementing = false
            complementRange = NSRange()
            guard let tm = NSTextMovement(rawValue: movement) else { return }
            switch tm {
                case .return, .tab: // returnキーまたはtabキーが押された時
                    if let index = candidates.firstIndex(of: word) {
                        let newWord = hontoCandidates[index]
                        insertText(newWord, replacementRange: charRange)
                    }
                case .left: // ←キーが押された時
                    let newLocation = max(0, charRange.upperBound - 1)
                    setSelectedRange(NSRange(location: newLocation, length: 0))
                case .right: // →キーが押された時
                    let maximum = (string as NSString).length
                    let newLocation = min(charRange.upperBound + 1, maximum)
                    setSelectedRange(NSRange(location: newLocation, length: 0))
                default: break
            }
        }
    }
    
    // キーワードから候補を返す
    private func getCandidates(_ keyword: String) -> [String] {
        return candidates.filter({ (str) -> Bool in
            if let index = candidates.firstIndex(of: keyword) {
                let newWord = hontoCandidates[index]
                return newWord.localizedCaseInsensitiveContains(keyword)
            }
            return str.localizedCaseInsensitiveContains(keyword)
        })
    }
}
