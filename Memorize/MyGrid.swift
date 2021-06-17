//
//  MyGrid.swift
//  Memorize
//
//  Created by TrishDan on 6/14/21.
//  Copyright © 2021 DTM. All rights reserved.
//

import SwiftUI

// have a Generic in mu variables means I specify it in the struct definition <T, U>
struct MyGrid<Item, ItemView>: View where Item: Identifiable, ItemView: View {
    var items: [Item]
    var viewForItem: (Item) -> ItemView
    
    // @escaping as the closure function will be used later after initializer is done, so this allows this fxn to be ref-type now
    init(_ items: [Item], viewForItem: @escaping (Item) -> ItemView) {
        self.items = items
        self.viewForItem = viewForItem
    }
     
    var body: some View {
        GeometryReader {geometry in
            self.body(for: GridLayout(itemCount: self.items.count, in: geometry.size))
        }
    }
    
    func body(for layout: GridLayout) -> some View {
        ForEach(items) { item in
            self.body(for: item, in: layout)
        }
    }
    
    func body(for item: Item, in layout: GridLayout) -> some View {
        let index = self.index(of: item)
        return self.viewForItem(item)
            .frame(width: layout.itemSize.width, height: layout.itemSize.height)
            .position(layout.location(ofItemAt: index))
    }
    
    func index(of item: Item) -> Int {
        for index in 0..<items.count {
            if self.items[index].id == item.id {
                return index
            }
        }
        return 0 // TODO: bogus !
    }
}

