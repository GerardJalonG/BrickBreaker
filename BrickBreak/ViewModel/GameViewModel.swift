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
    private var soundEffectViewModel = SoundEffectViewModel()
     
    init() {
        let screen = UIScreen.main.bounds
        
        let initialPaddle = Paddle(
            center: CGPoint(
                x: screen.midX,
                y: screen.maxY - GameConstants.Paddle.bottomMargin
            ),
            width: GameConstants.Paddle.width,
            height: GameConstants.Paddle.height
        )
        
        self.paddle = initialPaddle
        
        self.ball = Ball(
            center: CGPoint(
                x: initialPaddle.center.x,
                y: initialPaddle.center.y - GameConstants.Ball.paddleSpacing
            ),
            width: GameConstants.Ball.size,
            height: GameConstants.Ball.size,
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
            if ball.handleBrickCollision(with: brick) {
                gameState.score += selectedDifficulty.pointsPerBrick
                soundEffectViewModel.playSound(named: "break_brick_sound")
                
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
        
        let screenWidth = UIScreen.main.bounds.width
        ball.handleWallCollision(screenWidth: screenWidth)
        self.ball = ball
    }
    
    func checkPaddleCollision() {
        guard let ball = ball, let paddle = paddle else { return }
        
        if paddle.handleCollision(with: ball) {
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
                y: screen.maxY - GameConstants.Paddle.bottomMargin
            ),
            width: GameConstants.Paddle.width,
            height: GameConstants.Paddle.height
        )
        
        self.paddle = initialPaddle
        
        self.ball = Ball(
            center: CGPoint(
                x: initialPaddle.center.x,
                y: initialPaddle.center.y - GameConstants.Ball.paddleSpacing
            ),
            width: GameConstants.Ball.size,
            height: GameConstants.Ball.size,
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
        
        if isWaitingForTap, let ball = ball {
            ball.center.x = newX
            ball.center.y = paddle.center.y - GameConstants.Ball.paddleSpacing
            self.ball = ball
        }
    }
    
    func generateBricks() {
        bricks.removeAll()
        
        for row in 0..<GameConstants.Bricks.rows {
            for column in 0..<GameConstants.Bricks.columns {
                let shouldCreateBrick = Int.random(in: 1...100) <= GameConstants.Bricks.creationChance
                
                if shouldCreateBrick {
                    let x = GameConstants.Bricks.startX + CGFloat(column) * (GameConstants.Bricks.width + GameConstants.Bricks.horizontalSpacing)
                    let y = GameConstants.Bricks.startY + CGFloat(row) * (GameConstants.Bricks.height + GameConstants.Bricks.verticalSpacing)
                    
                    let brick = Brick(
                        center: CGPoint(x: x, y: y),
                        width: GameConstants.Bricks.width,
                        height: GameConstants.Bricks.height
                    )
                    
                    bricks.append(brick)
                }
            }
        }
    }
}
