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
                audioPlayer?.volume = 0.01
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
    
    func setVolume(_ volume: Float) {
        audioPlayer?.volume = volume
    }
}
