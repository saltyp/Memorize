//
//  MemoryGame.swift
//  Memorize
//
//  Created by TrishDan on 6/2/21.
//  Copyright © 2021 DTM. All rights reserved.
//

import Foundation

struct MemoryGame<CardContent> {
    var cards: Array<Card>
    
    mutating func choose(card:Card) {
        // L3 : variables into functions are passed-by-value & so can't change property;
        // need to let Swift know that func changing struct with `mutating`
        let chosenIndex: Int = self.index(of: card)
        self.cards[chosenIndex].isFaceUp = !self.cards[chosenIndex].isFaceUp
        print("card chosen: \(card)")
    }
    
    func index(of card: Card) -> Int {
        for index in 0..<self.cards.count {
            if self.cards[index].id == card.id {
                return index
            }
        }
        return 0  // TODO: bogus !
    }
    
    init(numberOfPairsOfCards: Int, cardContentFactory: (Int) -> CardContent) {
        cards = Array<Card>()
        for pairIndex in 0..<numberOfPairsOfCards{
            let content = cardContentFactory(pairIndex)
            cards.append(Card(content: content, id: 2*pairIndex))
            cards.append(Card(content: content, id: 2*pairIndex+1))
        }
        cards.shuffle()
    }
    
    struct Card: Identifiable { //including Indentifiable protocol
        var isFaceUp: Bool = true // initializing
        var isMatched: Bool = false
        var content: CardContent
        var id: Int //to ensure identifiability
    }
}
