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
            
            VStack(spacing: 24) {
                Spacer()
                
                Image("brickbreaker_icon")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 120, height: 120)
                    .cornerRadius(24)
                
                Text("Brick Breaker")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Text("Select difficulty")
                    .font(.headline)
                    .foregroundColor(.white)
                
                VStack(spacing: 12) {
                    Button(action: {
                        selectedDifficulty = .easy
                    }) {
                        HStack {
                            Text("Easy")
                                .foregroundColor(.white)
                                .font(.headline)
                            
                            Spacer()
                            
                            if selectedDifficulty == .easy {
                                Image(systemName: "checkmark")
                                    .foregroundColor(.white)
                            }
                        }
                        .padding()
                        .background(selectedDifficulty == .easy ? Color.blue : Color.gray.opacity(0.3))
                        .cornerRadius(10)
                    }
                    
                    Button(action: {
                        selectedDifficulty = .hard
                    }) {
                        HStack {
                            Text("Hard")
                                .foregroundColor(.white)
                                .font(.headline)
                            
                            Spacer()
                            
                            if selectedDifficulty == .hard {
                                Image(systemName: "checkmark")
                                    .foregroundColor(.white)
                            }
                        }
                        .padding()
                        .background(selectedDifficulty == .hard ? Color.blue : Color.gray.opacity(0.3))
                        .cornerRadius(10)
                    }
                }
                .padding(.horizontal, 40)
                
                Button(action: {
                    musicManager.stopSound()
                    onStart()
                }) {
                    Text("Start Game")
                        .font(.headline)
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(10)
                }
                .padding(.horizontal, 40)
                
                Spacer()
            }
        }
        .onAppear {
            musicManager.playSound()
        }
    }
}
