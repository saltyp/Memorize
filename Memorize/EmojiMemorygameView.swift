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
        VStack {
            HStack {
                Button(
                    action: {
                        withAnimation(.easeInOut(duration: 2)) {
                            self.viewModel.newGame()
                        }
                    }, label: {Text("New Game")}
                )
                .padding()
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.blue))
                Text("\(self.viewModel.gameTheme.name())-time!")
                .padding()
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.blue))
                Text("Score: \(self.viewModel.score)")
                .padding()
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.blue))
            }
            Spacer(minLength: 20)
            MyGrid(viewModel.cards) {acard in
                CardView(card: acard).onTapGesture {
                    withAnimation(Animation.linear(duration: 2)) {
                        self.viewModel.choose(card: acard)
                    }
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
    
    @ViewBuilder // turns the below into a list of views, in this case either a ZStack or an empty list 
    private func body(for size: CGSize) -> some View {
        if card.isFaceUp || !card.isMatched {
            ZStack {
                    Pie(startAngle: Angle.degrees(0-90), endAngle: Angle.degrees(110-90), clockwise: true).padding(5).opacity(0.4)
                    Text(self.card.content)
                        .font(Font.system(size: fontSize(for: size)))
                        .rotationEffect(Angle.degrees(card.isMatched ? 180 : 0))
                        .animation(
                            card.isMatched ? Animation.linear(duration: 1).repeatForever(autoreverses: false) : Animation.default)
            }
            .cardify(isFaceUp: card.isFaceUp)
            .transition(.scale)
        }
    }
    
    // MARK: -Drawing Constants
    private func fontSize(for size: CGSize)->CGFloat {
        return min(size.width, size.height)*0.75
    }
}



struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        let game = EmojiMemoryGame()
        game.choose(card: game.cards[0])
        return EmojiMemorygameView(viewModel: game)
    }
}
