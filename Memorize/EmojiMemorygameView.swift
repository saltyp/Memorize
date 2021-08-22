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
                        withAnimation(.easeInOut(duration: newGameDuration)) {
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
                    withAnimation(Animation.linear(duration: cardFlipDuration)) {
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
    let cardFlipDuration: Double = 0.75
    let newGameDuration: Double = 2.0
}


struct CardView : View {
    var card: MemoryGame<String>.Card
    var body: some View {
        GeometryReader {geometry in
            self.body(for: geometry.size)
        }
    }
    
    // [temporary] State wrapper to animate the pie
    @State private var animatedBonusRemaining: Double = 0
    
    // helper function to sync up animation of pie
    private func startBonusTimeAnimation() {
        animatedBonusRemaining = card.bonusRemaining
        withAnimation(.linear(duration: card.bonusTimeRemaining)) {
            animatedBonusRemaining = 0
        }
    }
    
    @ViewBuilder // turns the below into a list of views, in this case either a ZStack or an empty list 
    private func body(for size: CGSize) -> some View {
        if card.isFaceUp || !card.isMatched {
            ZStack {
                Group {
                    if card.isConsumingBonusTime {
                        Pie(startAngle: Angle.degrees(0-90), endAngle: Angle.degrees(-animatedBonusRemaining*360-90), clockwise: true)
                            .onAppear { self.startBonusTimeAnimation() }
                    } else {
                        Pie(startAngle: Angle.degrees(0-90), endAngle: Angle.degrees(-card.bonusRemaining*360-90), clockwise: true)
                    }
                }
                .padding(5).opacity(0.4)
                
                
                Text(self.card.content)
                    .font(Font.system(size: fontSize(for: size)))
                    .rotationEffect(Angle.degrees(card.isMatched ? 360 : 0))
                    .animation(
                        card.isMatched ? Animation.linear(duration: 1).repeatForever(autoreverses: false) : .default)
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
