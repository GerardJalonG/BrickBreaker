//
//  WelcomeView.swift
//  BrickBreak
//
//  Created by Dean Martin Garcia on 26/3/26.
//
import SwiftUI

struct WelcomeView: View {
    @Binding var selectedDifficulty: GameDifficulty
    var onStart: () -> Void
    @StateObject var musicManager = MusicManager(soundName: "menu_sound")
    
    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()
            
            VStack(spacing: GameConstants.WelcomeView.verticalSpacing) {
                Spacer()
                
                Image("brickbreaker_icon")
                    .resizable()
                    .scaledToFit()
                    .frame(
                        width: GameConstants.WelcomeView.iconSize,
                        height: GameConstants.WelcomeView.iconSize
                    )
                    .cornerRadius(GameConstants.WelcomeView.iconCornerRadius)
                
                Text("Brick Breaker")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Text("Seleccionar Dificultad")
                    .font(.headline)
                    .foregroundColor(.white)
                
                VStack(spacing: GameConstants.WelcomeView.difficultyButtonsSpacing) {
                    Button(action: {
                        selectedDifficulty = .easy
                    }) {
                        HStack {
                            Text("Fácil")
                                .foregroundColor(.white)
                                .font(.headline)
                            
                            Spacer()
                            
                            if selectedDifficulty == .easy {
                                Image(systemName: "checkmark")
                                    .foregroundColor(.white)
                            }
                        }
                        .padding()
                        .background(
                            selectedDifficulty == .easy
                            ? Color.blue
                            : Color.gray.opacity(GameConstants.WelcomeView.unselectedOpacity)
                        )
                        .cornerRadius(GameConstants.WelcomeView.buttonCornerRadius)
                    }
                    
                    Button(action: {
                        selectedDifficulty = .hard
                    }) {
                        HStack {
                            Text("Dificíl")
                                .foregroundColor(.white)
                                .font(.headline)
                            
                            Spacer()
                            
                            if selectedDifficulty == .hard {
                                Image(systemName: "checkmark")
                                    .foregroundColor(.white)
                            }
                        }
                        .padding()
                        .background(
                            selectedDifficulty == .hard
                            ? Color.blue
                            : Color.gray.opacity(GameConstants.WelcomeView.unselectedOpacity)
                        )
                        .cornerRadius(GameConstants.WelcomeView.buttonCornerRadius)
                    }
                }
                .padding(.horizontal, GameConstants.WelcomeView.horizontalPadding)
                
                Button(action: {
                    musicManager.stopSound()
                    onStart()
                }) {
                    Text("Comenzar Partida")
                        .font(.headline)
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(GameConstants.WelcomeView.buttonCornerRadius)
                }
                .padding(.horizontal, GameConstants.WelcomeView.horizontalPadding)
                
                Spacer()
            }
        }
        .onAppear {
            musicManager.playSound()
        }
    }
}
