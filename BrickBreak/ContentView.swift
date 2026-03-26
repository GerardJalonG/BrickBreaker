//
//  ContentView.swift
//  BrickBreak
//
//  Created by Dean Martin Garcia on 26/3/26.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var vm: GameViewModel
    var onBackToMenu: () -> Void
    
    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()
            
            VStack {
                HStack {
                    Text("Score: \(vm.gameState.score)")
                        .foregroundColor(.white)
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    Text("Level: \(vm.gameState.level)")
                        .foregroundColor(.white)
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .center)
                    
                    HStack(spacing: 4) {
                        ForEach(0..<max(vm.gameState.lives, 0), id: \.self) { _ in
                            Image(systemName: "heart.fill")
                                .foregroundColor(.red)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .trailing)
                }
                .padding(.horizontal, 20)
                .padding(.top, 20)
                
                Spacer()
            }
            
            ForEach(vm.bricks) { brick in
                RoundedRectangle(cornerRadius: 6)
                    .fill(.orange)
                    .frame(width: brick.width, height: brick.height)
                    .position(x: brick.center.x, y: brick.center.y)
            }
            
            if let ball = vm.ball {
                Circle()
                    .fill(.white)
                    .frame(width: ball.width, height: ball.height)
                    .position(x: ball.center.x, y: ball.center.y)
            }
            
            if let paddle = vm.paddle {
                RoundedRectangle(cornerRadius: 10)
                    .fill(.blue)
                    .frame(width: paddle.width, height: paddle.height)
                    .position(x: paddle.center.x, y: paddle.center.y)
            }
        }
        .contentShape(Rectangle())
        .gesture(
            DragGesture()
                .onChanged { value in
                    vm.movePaddle(to: value.location.x)
                }
        )
        .onAppear {
            vm.startGameLoop()
        }
        .alert(isPresented: $vm.gameState.isGameOver) {
            Alert(
                title: Text("Game Over"),
                message: Text("¿Qué quieres hacer?"),
                primaryButton: .default(Text("Reiniciar")) {
                    vm.restartGame()
                },
                secondaryButton: .destructive(Text("Menú")) {
                    onBackToMenu()
                }
            )
        }
    }
}
