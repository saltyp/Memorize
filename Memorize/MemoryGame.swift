//
//  MemoryGame.swift
//  Memorize
//
//  Created by TrishDan on 6/2/21.
//  Copyright © 2021 DTM. All rights reserved.
//

import Foundation

struct MemoryGame<CardContent> where CardContent: Equatable{ // could also write <CardContent: Equatable> { // 
    private(set) var cards: Array<Card>
    private var indexOfTheOneAndOnlyFaceUpCard: Int? {
        get { return cards.indices.filter { cards[$0].isFaceUp }.only
        }
        set {
            for index in cards.indices {
                cards[index].isFaceUp = index == newValue //newValue synctatic sugar in set method
            }
        }
    }
    private(set) var score: Int
    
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
                    print("Extra 2 points : (match) : \(score)")
                } else {
                    // penalize if unmatched card has previously been seen
                    score += (cards[chosenIndex].previouslySeen == true ? -1 : 0)
                    score += (cards[potentialMatchIndex].previouslySeen == true ? -1 : 0)
                    cards[chosenIndex].previouslySeen = true
                    cards[potentialMatchIndex].previouslySeen = true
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
    }
    
    struct Card: Identifiable { //including Indentifiable protocol
        var isFaceUp: Bool = false {
            didSet {
                if isFaceUp {
                    startUsingBonusTime()
                } else {
                    stopUsingBonusTime()
                }
            }
        }
        var isMatched: Bool = false {
            didSet { // property observer!
                stopUsingBonusTime()
            }
        }
        var content: CardContent
        var id: Int //to ensure identifiability
        var previouslySeen: Bool = false
        
        // MARK: - Bonus Time
        
        // this could give matching bonus points
        // if the user matches the cards
        // before a certain amount of time passes during which the card is face up
        
        // can be zero which means "no bonus available" for this card
        var bonusTimeLimit: TimeInterval = 6
        
        // how long this card has ever been face up
        private var faceUpTime: TimeInterval {
            if let lastFaceUpDate = self.lastFaceUpDate {
                return pastFaceUpTime + Date().timeIntervalSince(lastFaceUpDate)
            } else {
                return pastFaceUpTime
            }
        }
        // the last time this card was turned face up (and is still face up)
        var lastFaceUpDate: Date?
        // the accumulated time this card has been face up in the past
        // (ie not including the current time it s been face up if it is currently so)
        var pastFaceUpTime: TimeInterval = 0
        
        var bonusTimeRemaining: TimeInterval {
            max(0, bonusTimeLimit - faceUpTime)
        }
            
        var bonusRemaining: Double {
            (bonusTimeLimit > 0 && bonusTimeRemaining > 0) ? bonusTimeRemaining/bonusTimeLimit : 0
        }
        
        var hasEarnedBonus: Bool {
            isMatched && bonusTimeRemaining > 0
        }
        
        var isConsumingBonusTime: Bool {
            isFaceUp && !isMatched && bonusTimeRemaining > 0
        }
        
        // called when the card tranisitions to face up state
        private mutating func startUsingBonusTime() {
            if isConsumingBonusTime, lastFaceUpDate == nil {
                lastFaceUpDate = Date()
            }
        }
        
        // called when the card goes back face down or gets matched
        private mutating func stopUsingBonusTime() {
            pastFaceUpTime = faceUpTime
            self.lastFaceUpDate = nil
        }
    }
    
}
