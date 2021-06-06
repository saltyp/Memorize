//
//  EmojiMemoryGame.swift
//  Memorize
//
//  Created by TrishDan on 6/2/21.
//  Copyright © 2021 DTM. All rights reserved.
//
// the ViewModel for the MemoryGame

import Foundation


class EmojiMemoryGame {
    private var model: MemoryGame<String> = EmojiMemoryGame.createMemoryGame()
    
    // static func as used by initializer
    static func createMemoryGame() -> MemoryGame<String> {
        var emojis: Array<String> = ["👻","🎃","🕷","🙀","👹","🤪","🕸","😱","🤡","💀","😺","🚀","🦊","🍄","🌙"]
        emojis.shuffle()
        return MemoryGame<String>(numberOfPairsOfCards: Int.random(in: 2...5)) {pairIndex in
            return emojis[pairIndex]
        }
    }
        
    // MARK: - Access to Model
    var cards: Array<MemoryGame<String>.Card> {
        model.cards
    }
    
    // MARK: - Intent(s)
    func choose(card: MemoryGame<String>.Card) {
        model.choose(card:card)
    }
    
    
}
