//
//  ContentView.swift
//  Memorize
//
//  Created by DTM on 6/1/21.
//  Copyright © 2021 DTM. All rights reserved.
//

import SwiftUI

// the below would probably work if you changed the name of the file to EmojiMemoryGameLayout
//struct EmojiMemoryGameLayout: View {
//
//    let gamespace: EmojiMemorygameView
//
//    var body: some View {
//        VStack {
//            Text("hello")
//            RoundedRectangle(cornerRadius: 1.0)
//            Spacer()
//            gamespace
//        }
//        .padding()
//    }
//}

struct EmojiMemorygameView: View {
    // property wrapper @ObservedObject is counterpart to @Published to redraw everytime ObservableObject changes [& is published]
    @ObservedObject var viewModel: EmojiMemoryGame
    
    var body: some View {
        VStack {
            HStack {
                Button("New Game", action: {
                    self.viewModel.newGame()
                })
                Text(self.viewModel.gameTheme.name())
            }
            Spacer(minLength: 20)
            MyGrid(viewModel.cards) {acard in
                    CardView(card: acard).onTapGesture {
                    self.viewModel.choose(card: acard)
                    }
                    .padding(self.intercardPadding)
                }
                .padding() // spacing between content & grid frame
                .foregroundColor(Color.orange)
        }
    }
    
    //MARK: -Drawing Constants
    let intercardPadding: CGFloat = 7.0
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
                RoundedRectangle(cornerRadius: self.cornerRadius).fill(Color.white)
                RoundedRectangle(cornerRadius: self.cornerRadius).stroke(lineWidth: self.edgeLineWidth)
                Text(self.card.content)
            } else {
                if !self.card.isMatched {
                    RoundedRectangle(cornerRadius: self.cornerRadius).fill()
                }
            }
        }
        .font(Font.system(size: fontSize(for: size)))
    }
    
    // MARK: -Drawing Constants
    let cornerRadius: CGFloat = 10
    let edgeLineWidth: CGFloat = 3
    func fontSize(for size: CGSize)->CGFloat {
        return min(size.width, size.height)*0.75
    }
}



struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        EmojiMemorygameView(viewModel: EmojiMemoryGame())
    }
}
