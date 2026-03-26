//
//  SoundEffectViewModel.swift
//  BrickBreak
//
//  Created by Dean Martin Garcia on 26/3/26.
//

import Foundation
import SwiftUI
import AudioToolbox

class SoundEffectViewModel: ObservableObject {
    private var soundID: SystemSoundID = 0
    
    init(soundName: String) {
        setUpSounds(soundName: soundName)
    }
    
    private func setUpSounds(soundName: String) {
        if let soundURL: CFURL = Bundle.main.url(forResource: soundName, withExtension: "mp3") as CFURL? {
            AudioServicesCreateSystemSoundID(soundURL, &soundID)
        }
    }
    
    func playSound() {
        AudioServicesPlaySystemSound(soundID)
    }
    
    func playAlertSound() {
        AudioServicesPlayAlertSound(soundID)
    }
}
