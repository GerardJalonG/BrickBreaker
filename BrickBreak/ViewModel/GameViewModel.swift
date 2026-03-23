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
    
    init() {
        let screen = UIScreen.main.bounds
        
        paddle = Paddle(
            center: CGPoint(
                x: screen.midX,
                y: screen.maxY - 150
            ),
            width: 120,
            height: 20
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
        }
}
