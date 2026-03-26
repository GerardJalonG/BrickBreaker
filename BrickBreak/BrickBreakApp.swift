//
//  BrickBreakApp.swift
//  BrickBreak
//
//  Created by alumne on 23/03/2026.
//

import SwiftUI

@main
struct BrickBreakApp: App {
    @StateObject var vm = GameViewModel()
    var body: some Scene {
        WindowGroup {
            ContentView().environmentObject(vm)
        }
    }
}
