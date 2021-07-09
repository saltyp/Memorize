//
//  Themes.swift
//  Memorize
//
//  Created by TrishDan on 6/19/21.
//  Copyright © 2021 DTM. All rights reserved.
//

import SwiftUI

// create enum defining 6 different themes
// each theme contains name, set of emoji to use, number of cards to show (one for which is *not* random)
// and color for back of cards
// in the game, *which* theme is to be shown is definied in the ViewModel for the game

enum Theme: CaseIterable {
    case halloween
    case summer
    case winter
//    case sailing
//    case sports
//    case music
    
    func name()-> String {
        switch self {
            case .halloween : return "Halloween"
            case .summer : return "Summer"
            case .winter : return "Winter"
//            case .sailing : return "sailing"
//            case .sports : return "sports"
//            case .music : return "music"
        }
    }
    
    func emojiSet() -> Array<String> {
        switch self {
            case .halloween : return ["👻","🎃","🕷","🙀","👹","🕸","😱","🤡","💀","😺","🍄","🌙"]
            case .summer : return ["🤿","🏌️‍♂️","🏄‍♀️","🏖","🌊","🍦","😎"]
            case .winter : return ["🏂","🎿","⛷","❄️","☃️", "🏒","⛸"]
//            case .sailing : return "sailing"
//            case .sports : return "sports"
//            case .music : return "music"
        }
    }
    
    func cardColor() -> Color {
        switch self {
        case .halloween: return Color.orange
        case .summer: return Color.yellow
        case .winter: return Color.white
        }
    }
    
    private func numToShow() -> Int {
        switch self {
            case .halloween : return 4
            default: return Int.random(in: 3...6)
        }
    }
    
    func emojis() -> Array<String> {
        var emojis = self.emojiSet()
        emojis.shuffle()
        return Array(emojis[0...self.numToShow()])
    }
}





