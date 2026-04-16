//
//  Untitled.swift
//  BrickBreaker
//
//  Created by Dean Martin Garcia on 23/3/26.
//
import SwiftUI

class Paddle: Sprite {
    
    func moveToPoint(_ point: CGPoint) {
        withAnimation {
            self.center = point
        }
    }
    
    func handleCollision(with ball: Ball) -> Bool {
        if !ball.checkCollisionWith(self.frame) {
            return false
        }
        
        if ball.center.x < center.x - GameConstants.Paddle.centerMargin {
            ball.direction = .upLeft
        } else if ball.center.x > center.x + GameConstants.Paddle.centerMargin {
            ball.direction = .upRight
        } else {
            ball.direction = .up
        }
        
        ball.center.y = frame.minY - ball.height / 2
        return true
    }
}
