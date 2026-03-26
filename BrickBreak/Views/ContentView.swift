//
//  ContentView.swift
//  BrickBreak
//
//  Created by Dean Martin Garcia on 26/3/26.
//
import SwiftUI

struct ContentView: View {
    @EnvironmentObject var vm: GameViewModel
    
    @State private var isGameStarted = false
    @State private var selectedDifficulty: GameDifficulty = .easy
    
    var body: some View {
        if isGameStarted {
            GameView(onBackToMenu: {
                vm.stopGameLoop()
                vm.gameState.isGameOver = false
                isGameStarted = false
            })
            .environmentObject(vm)
        } else {
            WelcomeView(
                selectedDifficulty: $selectedDifficulty,
                onStart: {
                    vm.selectedDifficulty = selectedDifficulty
                    vm.restartGame()
                    isGameStarted = true
                }
            )
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .environmentObject(GameViewModel())
    }
}
