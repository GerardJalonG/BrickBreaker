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
        RoundedRectangle(cornerRadius: 6)
            .fill(.orange)
            .frame(width: brick.width, height: brick.height)
            .scaleEffect(brick.isBreaking ? 1.8 : 1.0)
            .rotationEffect(.degrees(brick.isBreaking ? 25 : 0))
            .offset(y: brick.isBreaking ? -20 : 0)
            .opacity(brick.isBreaking ? 0.0 : 1.0)
            .position(x: brick.center.x, y: brick.center.y)
            .animation(.easeOut(duration: 0.35), value: brick.isBreaking)
    }
}
