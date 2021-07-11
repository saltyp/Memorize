//
//  MyGrid.swift
//  Memorize
//
//  Created by TrishDan on 6/14/21.
//  Copyright © 2021 DTM. All rights reserved.
//

import SwiftUI

// have a Generic in my variables means I specify it in the struct definition <T, U>
struct MyGrid<Item, ItemView>: View where Item: Identifiable, ItemView: View {
    private var items: [Item] // private : initializer exists so no need for these to be accessed
    private var viewForItem: (Item) -> ItemView
    
    // @escaping as the closure function will be used later after initializer is done, so this allows this fxn to be ref-type (ie in heap now
    init(_ items: [Item], viewForItem: @escaping (Item) -> ItemView) {
        self.items = items
        self.viewForItem = viewForItem
    }
     
    var body: some View {
        GeometryReader {geometry in
            self.body(for: GridLayout(itemCount: self.items.count, in: geometry.size))
        }
    }
    
    private func body(for layout: GridLayout) -> some View {
        ForEach(items) { item in
            self.body(for: item, in: layout)
        }
    }
    
    private func body(for item: Item, in layout: GridLayout) -> some View {
        let index = items.firstIndex(matching: item)! //force crash if not index matched
        return viewForItem(item)
            .frame(width: layout.itemSize.width, height: layout.itemSize.height)
            .position(layout.location(ofItemAt: index))
    }
}


