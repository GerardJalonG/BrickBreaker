//
//  MusicManager.swift
//  BrickBreak
//
//  Created by Dean Martin Garcia on 26/3/26.
//

import Foundation
import AVFoundation

class MusicManager: ObservableObject {
    private var audioPlayer: AVAudioPlayer?
    
    init(soundName: String) {
        setUpSounds(soundName: soundName)
    }
    
    private func setUpSounds(soundName: String) {
        if let soundURL = Bundle.main.url(forResource: soundName, withExtension: "mp3") {
            do {
                audioPlayer = try AVAudioPlayer(contentsOf: soundURL)
                audioPlayer?.prepareToPlay()
                audioPlayer?.numberOfLoops = -1
            } catch {
                fatalError("AVAudioPlayer error")
            }
        }
    }
    
    func playSound() {
        audioPlayer?.play()
    }
    
    func pauseSound() {
        audioPlayer?.pause()
    }
    
    func stopSound() {
        audioPlayer?.stop()
        audioPlayer?.currentTime = 0
    }
}
