//
//  Brick.swift
//  BrickBreak
//
//  Created by Dean Martin Garcia on 25/3/26.
//
import SwiftUI

class Brick: Sprite, Identifiable, ObservableObject {
    let id = UUID()
    @Published var isBreaking = false
}
