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
    
    // animate both sides of the pie
//    var animatableData: AnimatablePair<Double,Double> {
//        get {
//            AnimatablePair(startAngle.radians, endAngle.radians)
//        }
//        set {
//            startAngle = Angle.radians(newValue.first)
//            endAngle = Angle.radians(newValue.second)
//        }
//    }
    
    // just animate one side of the pie
    var animatableData: Double {
        get { endAngle.radians }
        set { endAngle = Angle.radians(newValue) }
    }
    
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
