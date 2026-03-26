//
//  Ball.swift
//  BrickBreak
//
//  Created by Dean Martin Garcia on 25/3/26.
//
import SwiftUI

enum BallDirection {
    case up
    case down
    case upLeft
    case upRight
    case downLeft
    case downRight
}

class Ball: Sprite {
    var speed: CGFloat
    var direction: BallDirection
    
    init(
        center: CGPoint,
        width: CGFloat,
        height: CGFloat,
        speed: CGFloat = 4,
        direction: BallDirection = .upRight
    ) {
        self.speed = speed
        self.direction = direction
        super.init(center: center, width: width, height: height)
    }
}
