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
    @Published var bricks: [Brick] = []
    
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
        
        generateBricks()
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
    
    func generateBricks() {
        bricks.removeAll()
        
        let columns = 5
        let rows = 4
        
        let brickWidth: CGFloat = 55
        let brickHeight: CGFloat = 20
        
        let horizontalSpacing: CGFloat = 12
        let verticalSpacing: CGFloat = 12

        let startX: CGFloat = 50
        let startY: CGFloat = 130
        
        for row in 0..<rows {
            for column in 0..<columns {
                let shouldCreateBrick = Int.random(in: 1...100) <= 75
                
                if shouldCreateBrick {
                    let x = startX + CGFloat(column) * (brickWidth + horizontalSpacing)
                    let y = startY + CGFloat(row) * (brickHeight + verticalSpacing)
                    
                    let brick = Brick(
                        center: CGPoint(x: x, y: y),
                        width: brickWidth,
                        height: brickHeight
                    )
                    
                    bricks.append(brick)
                }
            }
        }
    }
}
