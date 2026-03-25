//
//  GameViewModel.swift
//  BrickBreaker
//
//  Created by Dean Martin Garcia on 23/3/26.
//

import Foundation
import SwiftUI

class GameViewModel: ObservableObject {
    @Published var paddle: Paddle?
    @Published var ball: Ball?
    @Published var gameState = GameState()
    
    init() {
        let screen = UIScreen.main.bounds
        
        let initialPaddle = Paddle(
            center: CGPoint(
                x: screen.midX,
                y: screen.maxY - 150
            ),
            width: 120,
            height: 20
        )
        
        self.paddle = initialPaddle
        
        self.ball = Ball (
            center: CGPoint(
                x: initialPaddle.center.x,
                y: initialPaddle.center.y - 25
            ),
            width: 16,
            height: 16
        )
    }
    
    func movePaddle(to x: CGFloat) {
            guard let paddle = paddle else { return }
            
            let halfWidth = paddle.width / 2
            let minX = halfWidth
            let maxX = UIScreen.main.bounds.width - halfWidth
            
            let newX = min(max(x, minX), maxX)
            
            paddle.center = CGPoint(
                x: newX,
                y: paddle.center.y
            )
            
            self.paddle = paddle
        
            if let ball = ball {
                ball.center.x = newX
                self.ball = ball
            }
        }
}
