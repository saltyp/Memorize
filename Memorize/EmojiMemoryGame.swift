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
    
    // static func as used by initializer
    static func createMemoryGame() -> MemoryGame<String> {
        let theme: Theme = newGame()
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
    
    static func newGame()-> Theme {
        let chosenTheme = Theme.allCases.randomElement()
        return chosenTheme!
    }
}

struct EmojiMemoryGame_Previews: PreviewProvider {
    static var previews: some View {
        /*@START_MENU_TOKEN@*/Text("Hello, World!")/*@END_MENU_TOKEN@*/
    }
}

