//
//  EmojiMemoryGame.swift
//  Memorize
//
//  Created by TrishDan on 6/2/21.
//  Copyright © 2021 DTM. All rights reserved.
//
// the ViewModel for the MemoryGame

import SwiftUI


class EmojiMemoryGame: ObservableObject {
    // add Property wrapper @Published around `model` so that will emit ObjectWillSend everytime model changes
    @Published private(set) var model: MemoryGame<String> = EmojiMemoryGame.createMemoryGame()
    
    // static func as used by initializer (can't have an imethod if no instance exists yet)
    static func createMemoryGame() -> MemoryGame<String> {
        let theme: Theme = newTheme()
        let emojis: Array<String> = theme.emojis()
        return MemoryGame<String>(numberOfPairsOfCards: emojis.count) {pairIndex in
            return emojis[pairIndex]
        }
    }
    
    // MARK: - Access to Model
    var cards: Array<MemoryGame<String>.Card> {
        model.cards
    }
    
    // MARK: - Intent(s)
    func choose(card: MemoryGame<String>.Card) {
        objectWillChange.send()
        model.choose(card:card)
    }
    
    static func newTheme()-> Theme {
        let chosenTheme = Theme.allCases.randomElement()
        return chosenTheme!
    }
    
    /* this is an instance method, which allows me to set the ivar model to a new value.
     If this was declared as a class method (static), then this wouldn't work,
     as then attempting to change an ivar in the context of a static scope
     */
    func newGame()-> () {
        self.model = EmojiMemoryGame.createMemoryGame()
    }
}
