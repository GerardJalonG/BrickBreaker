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
        speed: CGFloat = 5,
        direction: BallDirection = .up
    ) {
        self.speed = speed
        self.direction = direction
        super.init(center: center, width: width, height: height)
    }
    
    func handleWallCollision(screenWidth: CGFloat) {
        let radius = width / 2
        
        if center.x - radius <= 0 {
            switch direction {
            case .upLeft:
                direction = .upRight
            case .downLeft:
                direction = .downRight
            default:
                break
            }
        }
        
        if center.x + radius >= screenWidth {
            switch direction {
            case .upRight:
                direction = .upLeft
            case .downRight:
                direction = .downLeft
            default:
                break
            }
        }
        
        if center.y - radius <= 0 {
            switch direction {
            case .up:
                direction = .down
            case .upLeft:
                direction = .downLeft
            case .upRight:
                direction = .downRight
            default:
                break
            }
        }
    }
    
    func handleBrickCollision(with brick: Brick) -> Bool {
            if !checkCollisionWith(brick.frame) || brick.isBreaking {
                return false
            }
            
            switch direction {
            case .up:
                direction = .down
            case .down:
                direction = .up
            case .upLeft:
                direction = .downLeft
            case .upRight:
                direction = .downRight
            case .downLeft:
                direction = .upLeft
            case .downRight:
                direction = .upRight
            }
            
            return true
        }
}
