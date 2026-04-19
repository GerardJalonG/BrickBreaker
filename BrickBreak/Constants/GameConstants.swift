//
//  GameConstants.swift
//  BrickBreak
//
//  Created by Dean Martin Garcia on 16/4/26.
//

import Foundation
import SwiftUI

enum GameConstants {
    
    enum Bricks {
        static let columns = 5
        static let rows = 4
        static let width: CGFloat = 55
        static let height: CGFloat = 20
        static let horizontalSpacing: CGFloat = 12
        static let verticalSpacing: CGFloat = 12
        static let startX: CGFloat = 50
        static let startY: CGFloat = 130
        static let creationChance = 75
        
        static let cornerRadius: CGFloat = 6
        static let breakingScale: CGFloat = 1.8
        static let breakingOpacity: CGFloat = 0.0
        static let normalScale: CGFloat = 1.0
        static let normalOpacity: CGFloat = 1.0
        static let breakingAnimationDuration: Double = 0.35
    }
    
    enum Paddle {
        static let width: CGFloat = 120
        static let height: CGFloat = 20
        static let bottomMargin: CGFloat = 150
        static let centerMargin: CGFloat = 10
        static let cornerRadius: CGFloat = 10
    }
    
    enum Ball {
        static let size: CGFloat = 16
        static let paddleSpacing: CGFloat = 25
    }
    
    enum WelcomeView {
        static let verticalSpacing: CGFloat = 24
        static let difficultyButtonsSpacing: CGFloat = 12
        static let horizontalPadding: CGFloat = 40
        static let iconSize: CGFloat = 120
        static let iconCornerRadius: CGFloat = 24
        static let buttonCornerRadius: CGFloat = 10
        static let unselectedOpacity: CGFloat = 0.3
    }
    
    enum GameView {
        static let topHorizontalPadding: CGFloat = 20
        static let topPadding: CGFloat = 20
        static let heartsSpacing: CGFloat = 4
        
        static let overlayOpacity: CGFloat = 0.45
        static let popupSpacing: CGFloat = 20
        static let popupButtonsSpacing: CGFloat = 16
        static let popupPadding: CGFloat = 24
        static let popupWidth: CGFloat = 300
        static let popupCornerRadius: CGFloat = 30
        static let popupShadowRadius: CGFloat = 20
        static let popupButtonVerticalPadding: CGFloat = 14
        static let popupButtonCornerRadius: CGFloat = 18
        
        static let musicVolume: Float = 0.01
    }
}
