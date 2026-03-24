//
//  FakeSplashScreenController.swift
//  Mario Kart 64 SoundBoard
//
//  Created by Alberto Williams on 3/16/26.
//

import UIKit

class FakeSplashScreenController {
    
    private weak var hostView: UIView?
    private let soundPlayer: SoundPlayer
    private var hasPlayedWelcomeSound = false
    private var splashView: UIView?

    init(hostView: UIView, soundPlayer: SoundPlayer) {
        self.hostView = hostView
        self.soundPlayer = soundPlayer
    }
    
    func showSplash() {
        if hostView == nil {
            return
        }
        
        if splashView != nil {
            return
        }
        
        let hostView = hostView!
        
        let splash = UIView(frame: hostView.bounds)
        splash.backgroundColor = .black
        splash.translatesAutoresizingMaskIntoConstraints = false
        
        let logoImageView = UIImageView()
        logoImageView.translatesAutoresizingMaskIntoConstraints = false
        logoImageView.image = UIImage(named: "launch_logo")
        logoImageView.contentMode = .scaleAspectFit
        
        splash.addSubview(logoImageView)
        hostView.addSubview(splash)
        
        NSLayoutConstraint.activate([
            splash.topAnchor.constraint(equalTo: hostView.topAnchor),
            splash.bottomAnchor.constraint(equalTo: hostView.bottomAnchor),
            splash.leadingAnchor.constraint(equalTo: hostView.leadingAnchor),
            splash.trailingAnchor.constraint(equalTo: hostView.trailingAnchor),
            
            logoImageView.centerXAnchor.constraint(equalTo: splash.centerXAnchor),
            logoImageView.centerYAnchor.constraint(equalTo: splash.centerYAnchor),
            logoImageView.widthAnchor.constraint(equalTo: splash.widthAnchor, multiplier: 0.6),
            logoImageView.heightAnchor.constraint(equalTo: splash.heightAnchor, multiplier: 0.3)
        ])
        
        splashView = splash
    }
    
    func playWelcomeSequenceIfNeeded() {
        if hasPlayedWelcomeSound {
            return
        }

        hasPlayedWelcomeSound = true
        soundPlayer.play(named: "WelcomeToMarioKart")

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.8) { [weak self] in
            self?.hideSplash()
        }
    }
    
    func hideSplash() {
        if let splashView = splashView {
            UIView.animate(withDuration: 0.4, animations: { splashView.alpha = 0 }) { _ in
                splashView.removeFromSuperview()
                self.splashView = nil
            }
        }
    }
}
