//
//  GameDifficulty.swift
//  BrickBreak
//
//  Created by Dean Martin Garcia on 26/3/26.
//
import Foundation
import SwiftUI

enum GameDifficulty: String, Identifiable {
    case easy
    case hard
    
    var id: String { rawValue }
    
    var title: String {
        switch self {
        case .easy:
            return "Easy"
        case .hard:
            return "Hard"
        }
    }
    
    var initialLives: Int {
        switch self {
        case .easy:
            return 3
        case .hard:
            return 1
        }
    }
    
    var pointsPerBrick: Int {
        switch self {
        case .easy:
            return 10
        case .hard:
            return 20
        }
    }
    
    var initialBallSpeed: CGFloat {
        switch self {
        case .easy:
            return 2
        case .hard:
            return 3
        }
    }
    
    var speedIncreasePerLevel: CGFloat {
        return 1
    }
}
