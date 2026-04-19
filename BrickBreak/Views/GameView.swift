import SwiftUI

struct GameView: View {
    @EnvironmentObject var vm: GameViewModel
    var onBackToMenu: () -> Void
    @StateObject var soundEffectViewModel = SoundEffectViewModel()
    @StateObject var musicManager = MusicManager(soundName: "game_sound")
    
    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()
            
            VStack {
                HStack {
                    Text("Puntuación: \(vm.gameState.score)")
                        .foregroundColor(.white)
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    Text("Nivel: \(vm.gameState.level)")
                        .foregroundColor(.white)
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .center)
                    
                    HStack(spacing: GameConstants.GameView.heartsSpacing) {
                        ForEach(0..<max(vm.gameState.lives, 0), id: \.self) { _ in
                            Image(systemName: "heart.fill")
                                .foregroundColor(.red)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .trailing)
                }
                .padding(.horizontal, GameConstants.GameView.topHorizontalPadding)
                .padding(.top, GameConstants.GameView.topPadding)
                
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
                RoundedRectangle(cornerRadius: GameConstants.Paddle.cornerRadius)
                    .fill(.blue)
                    .frame(width: paddle.width, height: paddle.height)
                    .position(x: paddle.center.x, y: paddle.center.y)
            }
            
            if vm.gameState.isGameOver {
                Color.black.opacity(GameConstants.GameView.overlayOpacity)
                    .ignoresSafeArea()
                
                VStack(spacing: GameConstants.GameView.popupSpacing) {
                    Text("Fin de la Partida")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.black)
                    
                    Text("¿Qué quieres hacer")
                        .font(.headline)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                    
                    HStack(spacing: GameConstants.GameView.popupButtonsSpacing) {
                        Button(action: {
                            vm.restartGame()
                            musicManager.playSound()
                        }) {
                            Text("Reiniciar")
                                .font(.headline)
                                .foregroundColor(.black)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, GameConstants.GameView.popupButtonVerticalPadding)
                                .background(Color.gray.opacity(0.25))
                                .cornerRadius(GameConstants.GameView.popupButtonCornerRadius)
                        }
                        
                        Button(action: {
                            vm.stopGameLoop()
                            vm.gameState.isGameOver = false
                            onBackToMenu()
                        }) {
                            Text("Volver al Menú")
                                .font(.headline)
                                .foregroundColor(.red)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, GameConstants.GameView.popupButtonVerticalPadding)
                                .background(Color.gray.opacity(0.25))
                                .cornerRadius(GameConstants.GameView.popupButtonCornerRadius)
                        }
                    }
                }
                .padding(GameConstants.GameView.popupPadding)
                .frame(width: GameConstants.GameView.popupWidth)
                .background(Color.white)
                .cornerRadius(GameConstants.GameView.popupCornerRadius)
                .shadow(radius: GameConstants.GameView.popupShadowRadius)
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
            musicManager.setVolume(GameConstants.GameView.musicVolume)
            musicManager.playSound()
        }
        .onChange(of: vm.gameState.isGameOver) { isGameOver in
            if isGameOver {
                musicManager.stopSound()
                soundEffectViewModel.playSound(named: "game_over_sound")
            }
        }
    }
}
