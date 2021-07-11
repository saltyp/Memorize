//
//  Pie.swift
//  Memorize
//
//  Created by TrishDan on 7/11/21.
//  Copyright © 2021 DTM. All rights reserved.
//

// illustrates use of Shape
import SwiftUI

struct Pie:Shape {
    
    var startAngle: Angle
    var endAngle: Angle
    var clockwise: Bool = false
    
    // start at center of given rectangle, move up and around according to startAngle & endAngle
    func path(in rect: CGRect) -> Path {
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let radius = min(rect.width, rect.height) / 2
        let start = CGPoint (
            x: center.x + radius*cos(CGFloat(startAngle.radians)),
            y: center.x + radius*sin(CGFloat(startAngle.radians))
        )
        //draw path
        var p = Path()
        p.move(to: center)
        p.addLine(to: start)
        p.addArc(center: center,
                 radius: radius,
                 startAngle: startAngle,
                 endAngle: endAngle,
                 clockwise: clockwise)
        p.addLine(to: center)
        return p
    }
}
