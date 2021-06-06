//
//  ContentView.swift
//  Memorize
//
//  Created by DTM on 6/1/21.
//  Copyright © 2021 DTM. All rights reserved.
//

import SwiftUI

struct ContentView: View {
    var viewModel: EmojiMemoryGame
    var body: some View {
        HStack {
            ForEach(viewModel.cards) {acard in
                CardView(card: acard).onTapGesture {
                    self.viewModel.choose(card: acard)
                }
            }
        }
        .padding()
        .foregroundColor(Color.orange)
        .font(viewModel.cards.count == 5 ? Font.title : Font.largeTitle)
//        .aspectRatio(0.67, contentMode: .fit)
    }
}


struct CardView : View {
    var card: MemoryGame<String>.Card
    
    var body: some View {
        ZStack {
            if card.isFaceUp {
                RoundedRectangle(cornerRadius: 10.0).fill(Color.white).aspectRatio(0.67, contentMode: .fit)
                RoundedRectangle(cornerRadius: 10.0).stroke(lineWidth: 3).aspectRatio(0.67, contentMode: .fit)
                Text(card.content)
            } else {
                RoundedRectangle(cornerRadius: 10.0).fill().aspectRatio(0.67, contentMode: .fit)
            }
        }
    }
}



struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView(viewModel: EmojiMemoryGame())
    }
}
