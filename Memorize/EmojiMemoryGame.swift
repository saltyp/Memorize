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
    private(set) var gameTheme: Theme
    @Published private(set) var model: MemoryGame<String>
    
    // adding an init instead of default properties var gameTheme: Theme = EmojiMemoryGame.newTheme(),
    // as you can't provide a default value for a stored property (model) that depends on another ivar (gameTheme).
    init() {
        self.gameTheme = EmojiMemoryGame.newTheme()
        self.model = EmojiMemoryGame.createMemoryGame(theme: self.gameTheme)
    }
    
    // static func as used by initializer (can't have an imethod if no instance exists yet)
    // OBS: since class method, can't access ivars
    // private since the view model creates the model
    private static func createMemoryGame(theme: Theme) -> MemoryGame<String> {
        let emojis: Array<String> = theme.emojis()
        return MemoryGame<String>(numberOfPairsOfCards: emojis.count) {pairIndex in
            return emojis[pairIndex]
        }
    }
    
    // MARK: - Access to Model
    var cards: Array<MemoryGame<String>.Card> {
        model.cards
    }
    var score: Int {
        model.score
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
        self.gameTheme = EmojiMemoryGame.newTheme()
        self.model = EmojiMemoryGame.createMemoryGame(theme: self.gameTheme)
    }
}
