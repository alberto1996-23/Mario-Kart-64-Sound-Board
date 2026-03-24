//
//  SoundClip.swift
//  Mario Kart 64 Soundboard
//
//  Created by Alberto Williams on 3/13/26.
//

import Foundation

struct SoundClip {
    let title: String
    let fileName: String
    
    init(title: String, fileName: String? = nil) {
        self.title = title
        self.fileName = fileName ?? title.filter { $0.isLetter || $0.isNumber }
    }
}
