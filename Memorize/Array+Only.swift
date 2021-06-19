//
//  Array+Only.swift
//  Memorize
//
//  Created by TrishDan on 6/17/21.
//  Copyright © 2021 DTM. All rights reserved.
//

import Foundation

extension Array {
    var only: Element? {
        count == 1 ? first : nil
    }    
}
