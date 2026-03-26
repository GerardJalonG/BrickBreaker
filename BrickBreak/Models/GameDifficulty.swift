//
//  GameDifficulty.swift
//  BrickBreak
//
//  Created by Dean Martin Garcia on 26/3/26.
//

import Foundation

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
}
