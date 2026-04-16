//
//  BrickView.swift
//  BrickBreak
//
//  Created by Dean Martin Garcia on 26/3/26.
//
import SwiftUI

struct BrickView: View {
    @ObservedObject var brick: Brick
    
    var body: some View {
        RoundedRectangle(cornerRadius: GameConstants.Bricks.cornerRadius)
            .fill(.orange)
            .frame(width: brick.width, height: brick.height)
            .scaleEffect(
                brick.isBreaking
                ? GameConstants.Bricks.breakingScale
                : GameConstants.Bricks.normalScale
            )
            .opacity(
                brick.isBreaking
                ? GameConstants.Bricks.breakingOpacity
                : GameConstants.Bricks.normalOpacity
            )
            .position(x: brick.center.x, y: brick.center.y)
            .animation(
                .easeOut(duration: GameConstants.Bricks.breakingAnimationDuration),
                value: brick.isBreaking
            )
    }
}
