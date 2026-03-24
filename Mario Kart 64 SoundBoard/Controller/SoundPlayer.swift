//
//  SoundPlayer.swift
//  Mario Kart 64 SoundBoard
//
//  Created by Alberto Williams on 3/15/26.
//

import Foundation
import AVFoundation

class SoundPlayer {
    
    private var audioPlayer: AVAudioPlayer?
    
    func play(named fileName: String) {
        guard let url = Bundle.main.url(forResource: fileName, withExtension: "wav") else {
            print("Could not find sound file: \(fileName).wav")
            return
        }
        
        do {
            audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer?.prepareToPlay()
            audioPlayer?.play()
        } catch {
            print("Failed to play sound \(fileName): \(error)")
        }
    }
}
