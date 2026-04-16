//
//  SoundEffectViewModel.swift
//  BrickBreak
//
//  Created by Dean Martin Garcia on 26/3/26.
//
import Foundation
import AudioToolbox

class SoundEffectViewModel: ObservableObject {
    private var soundIDs: [String: SystemSoundID] = [:]
    
    init() {
        setUpSounds()
    }
    
    private func setUpSounds() {
        let soundNames = ["break_brick_sound", "game_over_sound"]
        
        for soundName in soundNames {
            if let soundURL = Bundle.main.url(forResource: soundName, withExtension: "wav") as CFURL? {
                var soundID: SystemSoundID = 0
                AudioServicesCreateSystemSoundID(soundURL, &soundID)
                soundIDs[soundName] = soundID
            }
        }
    }
    
    func playSound(named soundName: String) {
        if let soundID = soundIDs[soundName] {
            AudioServicesPlaySystemSound(soundID)
        }
    }
    
    func playAlertSound(named soundName: String) {
        if let soundID = soundIDs[soundName] {
            AudioServicesPlayAlertSound(soundID)
        }
    }
}
