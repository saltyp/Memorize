//
//  ContentView.swift
//  Memorize
//
//  Created by DTM on 6/1/21.
//  Copyright © 2021 DTM. All rights reserved.
//

import SwiftUI

struct EmojiMemorygameView: View {
    // property wrapper @ObservedObject is counterpart to @Published to redraw everytime ObservableObject changes [& is published]
    @ObservedObject var viewModel: EmojiMemoryGame
    
    var body: some View {
        MyGrid(viewModel.cards) {acard in
                CardView(card: acard).onTapGesture {
                self.viewModel.choose(card: acard)
                }
            .padding() // padding of cards within grid ?
            }
            .padding() // spacing between content & grid frame
            .foregroundColor(Color.orange)
    }
}


struct CardView : View {
    var card: MemoryGame<String>.Card    
    var body: some View {
        GeometryReader {geometry in
            self.body(for: geometry.size)
        }
    }
    
    func body(for size: CGSize) -> some View {
        ZStack {
            if self.card.isFaceUp {
                RoundedRectangle(cornerRadius: self.cornerRadius).fill(Color.white).aspectRatio(self.myAspectRatio, contentMode: .fit)
                RoundedRectangle(cornerRadius: self.cornerRadius).stroke(lineWidth: self.edgeLineWidth).aspectRatio(self.myAspectRatio, contentMode: .fit)
                Text(self.card.content)
            } else {
                if !self.card.isMatched {
                    RoundedRectangle(cornerRadius: self.cornerRadius).fill().aspectRatio(self.myAspectRatio, contentMode: .fit)
                }
                
            }
        }
        .font(Font.system(size: fontSize(for: size)))
    }
    
    // MARK: -Drawing Constants
    let cornerRadius: CGFloat = 10
    let edgeLineWidth: CGFloat = 3
    let myAspectRatio: CGFloat = 0.67
    func fontSize(for size: CGSize)->CGFloat {
        return min(size.width, size.height)*0.75
    }
}



struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        EmojiMemorygameView(viewModel: EmojiMemoryGame())
    }
}
