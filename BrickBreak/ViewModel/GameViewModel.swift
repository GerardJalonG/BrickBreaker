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
    @Published var selectedDifficulty: GameDifficulty = .easy
    @Published var isWaitingForTap = true
    private var displayLink: CADisplayLink?
    private var breakBrickSound = SoundEffectViewModel(soundName: "break_brick_sound")
    private var gameOverSound = SoundEffectViewModel(soundName: "game_over_sound")
    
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
        
        self.ball = Ball(
            center: CGPoint(
                x: initialPaddle.center.x,
                y: initialPaddle.center.y - 25
            ),
            width: 16,
            height: 16,
            direction: randomInitialDirection()
        )
        
        generateBricks()
    }
    
    func startRound() {
        isWaitingForTap = false
    }
    
    func startGameLoop() {
        displayLink = CADisplayLink(target: self, selector: #selector(gameLoop))
        displayLink?.add(to: .current, forMode: .default)
    }
    
    func stopGameLoop() {
        displayLink?.invalidate()
        displayLink = nil
    }
    
    @objc func gameLoop() {
        guard !isWaitingForTap else { return }
        moveBall()
        checkWallCollisions()
        checkPaddleCollision()
        checkBottomCollision()
        checkBrickCollision()
        checkLevelCompleted()
    }
    
    func randomInitialDirection() -> BallDirection {
        let directions: [BallDirection] = [.up, .upLeft, .upRight]
        return directions.randomElement() ?? .upRight
    }
    
    func moveBall() {
        guard let ball = ball else { return }
        
        switch ball.direction {
        case .up:
            ball.center.y -= ball.speed
            
        case .down:
            ball.center.y += ball.speed
            
        case .upLeft:
            ball.center.x -= ball.speed
            ball.center.y -= ball.speed
            
        case .upRight:
            ball.center.x += ball.speed
            ball.center.y -= ball.speed
            
        case .downLeft:
            ball.center.x -= ball.speed
            ball.center.y += ball.speed
            
        case .downRight:
            ball.center.x += ball.speed
            ball.center.y += ball.speed
        }
        
        self.ball = ball
    }
    
    func checkBrickCollision() {
        guard let ball = ball else { return }
        
        for brick in bricks {
            if ball.checkCollisionWith(brick.frame) && !brick.isBreaking {
                gameState.score += selectedDifficulty.pointsPerBrick
                breakBrickSound.playSound()
                
                switch ball.direction {
                case .up:
                    ball.direction = .down
                case .down:
                    ball.direction = .up
                case .upLeft:
                    ball.direction = .downLeft
                case .upRight:
                    ball.direction = .downRight
                case .downLeft:
                    ball.direction = .upLeft
                case .downRight:
                    ball.direction = .upRight
                }
                
                withAnimation(.easeOut(duration: 0.35)) {
                    brick.isBreaking = true
                }
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
                    self.bricks.removeAll { $0.id == brick.id }
                }
                
                self.ball = ball
                break
            }
        }
    }
    
    func checkLevelCompleted() {
        let remainingBricks = bricks.filter { !$0.isBreaking }
        
        if remainingBricks.isEmpty {
            gameState.level += 1
            
            if let ball = ball {
                ball.speed += selectedDifficulty.speedIncreasePerLevel
                self.ball = ball
            }
            
            generateBricks()
            resetPositions()
        }
    }
    
    func checkWallCollisions() {
        guard let ball = ball else { return }
        
        let radius = ball.width / 2
        let screenWidth = UIScreen.main.bounds.width
        
        if ball.center.x - radius <= 0 {
            switch ball.direction {
            case .upLeft:
                ball.direction = .upRight
            case .downLeft:
                ball.direction = .downRight
            default:
                break
            }
        }
        
        if ball.center.x + radius >= screenWidth {
            switch ball.direction {
            case .upRight:
                ball.direction = .upLeft
            case .downRight:
                ball.direction = .downLeft
            default:
                break
            }
        }
        
        if ball.center.y - radius <= 0 {
            switch ball.direction {
            case .up:
                ball.direction = .down
            case .upLeft:
                ball.direction = .downLeft
            case .upRight:
                ball.direction = .downRight
            default:
                break
            }
        }
        
        self.ball = ball
    }
    
    func checkPaddleCollision() {
        guard let ball = ball, let paddle = paddle else { return }
        
        if ball.checkCollisionWith(paddle.frame) {
            let paddleCenterX = paddle.center.x
            let centerMargin: CGFloat = 10
            
            if ball.center.x < paddleCenterX - centerMargin {
                ball.direction = .upLeft
            } else if ball.center.x > paddleCenterX + centerMargin {
                ball.direction = .upRight
            } else {
                ball.direction = .up
            }
            
            ball.center.y = paddle.frame.minY - ball.height / 2
            self.ball = ball
        }
    }
    
    func checkBottomCollision() {
        guard let ball = ball else { return }
        
        let screenHeight = UIScreen.main.bounds.height
        let radius = ball.height / 2
        
        if ball.center.y - radius > screenHeight {
            gameState.lives -= 1
            
            if gameState.lives <= 0 {
                gameState.lives = 0
                gameState.isGameOver = true
                stopGameLoop()
                gameOverSound.playAlertSound()
            } else {
                resetPositions()
            }
        }
    }
    
    func resetPositions() {
        let screen = UIScreen.main.bounds
        let initialSpeed = selectedDifficulty.initialBallSpeed
        let currentSpeed = ball?.speed ?? initialSpeed
        
        let initialPaddle = Paddle(
            center: CGPoint(
                x: screen.midX,
                y: screen.maxY - 150
            ),
            width: 120,
            height: 20
        )
        
        self.paddle = initialPaddle
        
        self.ball = Ball(
            center: CGPoint(
                x: initialPaddle.center.x,
                y: initialPaddle.center.y - 25
            ),
            width: 16,
            height: 16,
            speed: currentSpeed,
            direction: randomInitialDirection()
        )
        
        isWaitingForTap = true
    }
    
    func restartGame() {
        gameState = GameState(
            score: 0,
            lives: selectedDifficulty.initialLives,
            level: 1,
            isGameOver: false
        )
        
        ball = nil
        resetPositions()
        generateBricks()
        startGameLoop()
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
