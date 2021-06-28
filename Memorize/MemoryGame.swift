//
//  MemoryGame.swift
//  Memorize
//
//  Created by TrishDan on 6/2/21.
//  Copyright © 2021 DTM. All rights reserved.
//

import Foundation

struct MemoryGame<CardContent> where CardContent: Equatable{
    var cards: Array<Card>
    var indexOfTheOneAndOnlyFaceUpCard: Int? {
        get { return cards.indices.filter { cards[$0].isFaceUp }.only
        }
        set {
            for index in cards.indices {
                cards[index].isFaceUp = index == newValue //newValue synctatic sugar in set method
            }
        }
    }
    
    // L3 : variables into functions are passed-by-value & so can't change property;
    // need to let Swift know that func changing struct with `mutating`
    mutating func choose(card:Card) {
        print("card chosen: \(card)")
        if let chosenIndex: Int = cards.firstIndex(matching: card), !cards[chosenIndex].isFaceUp, !cards[chosenIndex].isMatched {
            // if only one faceup card, then check for match; otherwise (eg 2 cards) make chosen card the only face up card
            if let potentialMatchIndex = indexOfTheOneAndOnlyFaceUpCard {
                // if content is same, both cards are matched, else set new card to be the faceUp card
                if cards[chosenIndex].content == cards[potentialMatchIndex].content {
                    cards[chosenIndex].isMatched = true
                    cards[potentialMatchIndex].isMatched = true
                }
                self.cards[chosenIndex].isFaceUp = true
            } else {
                indexOfTheOneAndOnlyFaceUpCard = chosenIndex
            }
        }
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
        var isFaceUp: Bool = false // initializing
        var isMatched: Bool = false
        var content: CardContent
        var id: Int //to ensure identifiability
    }
}
