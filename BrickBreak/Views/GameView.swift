import SwiftUI

struct GameView: View {
    @EnvironmentObject var vm: GameViewModel
    var onBackToMenu: () -> Void
    @StateObject var musicManager = MusicManager(soundName: "game_sound")
    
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
                BrickView(brick: brick)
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
            
            if vm.gameState.isGameOver {
                Color.black.opacity(0.45)
                    .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    Text("Game Over")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.black)
                    
                    Text("¿Qué quieres hacer?")
                        .font(.headline)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                    
                    HStack(spacing: 16) {
                        Button(action: {
                            vm.restartGame()
                            musicManager.playSound()
                        }) {
                            Text("Reiniciar")
                                .font(.headline)
                                .foregroundColor(.black)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 14)
                                .background(Color.gray.opacity(0.25))
                                .cornerRadius(18)
                        }
                        
                        Button(action: {
                            vm.stopGameLoop()
                            vm.gameState.isGameOver = false
                            onBackToMenu()
                        }) {
                            Text("Menú")
                                .font(.headline)
                                .foregroundColor(.red)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 14)
                                .background(Color.gray.opacity(0.25))
                                .cornerRadius(18)
                        }
                    }
                }
                .padding(24)
                .frame(width: 300)
                .background(Color.white)
                .cornerRadius(30)
                .shadow(radius: 20)
            }
        }
        .contentShape(Rectangle())
        .gesture(
            DragGesture()
                .onChanged { value in
                    vm.movePaddle(to: value.location.x)
                }
        )
        .onTapGesture {
            if vm.isWaitingForTap && !vm.gameState.isGameOver {
                vm.startRound()
            }
        }
        .onAppear {
            vm.startGameLoop()
            musicManager.setVolume(0.15)
            musicManager.playSound()
        }
        .onChange(of: vm.gameState.isGameOver) { isGameOver in
            if isGameOver {
                musicManager.stopSound()
            }
        }
    }
}
