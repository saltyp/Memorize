//
//  GameBanner.swift
//  Memorize
//
//  Created by TrishDan on 7/6/21.
//  Copyright © 2021 DTM. All rights reserved.
//

import SwiftUI

/* the ViewModifier ! */
struct GameBanner: ViewModifier {
    
    struct BannerData {
        var viewModel: EmojiMemoryGame
    }
    
    @Binding var data:BannerData //@Binding allows changing banner over time, since now two-way connection of view to source-of-truth
    
    func body(content: Content) -> some View {
        VStack {
            HStack {
                Button(
                    action: {self.data.viewModel.newGame()},
                    label: {Text("New Game")}
                )
                .padding()
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.blue))
                Text("\(self.data.viewModel.gameTheme.name())-time!")
                .padding()
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.blue))
                Text("Score")
                .padding()
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.blue))
            }
            Spacer(minLength: 20)
            content
        }
    }
}
 

extension View {
    func banner(data:Binding<GameBanner.BannerData>) -> some View {
        self.modifier(GameBanner(data: data))
    }
}

