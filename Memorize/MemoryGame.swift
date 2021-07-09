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
    var score: Int
    var previouslySeen: Set<Int>
    
    // L3 : variables into functions are passed-by-value & so can't change property;
    // need to let Swift know that func changing struct with `mutating`
    mutating func choose(card:Card) {
        print("card chosen: \(card)")
        if let chosenIndex: Int = cards.firstIndex(matching: card), // the chosen card has an index
                                !cards[chosenIndex].isFaceUp, // not clicking an already face-up card
                                !cards[chosenIndex].isMatched { // not clicking an already matched card
            // if only one faceup card, then check for match;
            if let potentialMatchIndex = indexOfTheOneAndOnlyFaceUpCard {
                // if content is same, both cards are matched ....
                if cards[chosenIndex].content == cards[potentialMatchIndex].content {
                    cards[chosenIndex].isMatched = true
                    cards[potentialMatchIndex].isMatched = true
                    score += 2
                    print("Score updated : (match) : \(score)")
                } else {
                    // penalize if unmatched card has previously been seen
                    if previouslySeen.contains(potentialMatchIndex) || previouslySeen.contains(cards[chosenIndex].id){
                        score -= 1
                        print("Score updated : (previously seen) : \(score)")
                    } else {
                        previouslySeen.insert(potentialMatchIndex)
                        previouslySeen.insert(cards[chosenIndex].id)
                    }
                }
                // , regardless if matched or not, set new card to be a faceUp card
                self.cards[chosenIndex].isFaceUp = true
            } else { //;otherwise (eg 2 cards) make chosen card the only face up card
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
        score = 0
        previouslySeen = []
    }
    
    struct Card: Identifiable { //including Indentifiable protocol
        var isFaceUp: Bool = false // initializing
        var isMatched: Bool = false
        var content: CardContent
        var id: Int //to ensure identifiability
    }
}
