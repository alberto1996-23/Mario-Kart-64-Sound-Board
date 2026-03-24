//
//  ViewController.swift
//  Mario Kart 64 SoundBoard
//
//  Created by Alberto Williams on 3/14/26.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var characterMenuButton: UIButton!
    
    var selectedCharacter = SoundLibrary.characters[0]
    var collectionController: SoundBoardCollectionController!
    let soundPlayer = SoundPlayer()
    
    var fakeSplashController: FakeSplashScreenController!

    override func viewDidLoad() {
        super.viewDidLoad()
        configureUI()
    }
    
    func configureUI() {
        setupCollectionView()
        setupCharacterMenuButton()
        refreshSelectedCharacterUI()
        setupCharacterMenu()
        
        fakeSplashController = FakeSplashScreenController(hostView: view, soundPlayer: soundPlayer)
        fakeSplashController.showSplash()
    }
    
    func setupCollectionView() {
        collectionController = SoundBoardCollectionController(
            character: selectedCharacter,
            soundPlayer: soundPlayer
        )
        
        collectionView.dataSource = collectionController
        collectionView.delegate = collectionController
        
        let nib = UINib(nibName: "SoundClipCollectionViewCell", bundle: nil)
        collectionView.register(nib, forCellWithReuseIdentifier: "SoundClipCollectionViewCell")
        
        if let flowLayout = collectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            flowLayout.estimatedItemSize = .zero
        }
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        fakeSplashController.playWelcomeSequenceIfNeeded()
    }
    
    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        collectionView.collectionViewLayout.invalidateLayout()
    }
    
    func refreshSelectedCharacterUI() {
        applyThemeForSelectedCharacter()
        collectionController.character = selectedCharacter
        collectionView.reloadData()
    }
    
    func applyThemeForSelectedCharacter() {
        if let baseColor = UIColor(named: selectedCharacter.themeColorName) {
            
            view.backgroundColor = baseColor
            collectionView.backgroundColor = .clear
            
            let darkerButtonColor = baseColor.darker(by: 0.10)
            
            if var config = characterMenuButton.configuration {
                
                config.title = "\(selectedCharacter.name) ▼"
                config.baseBackgroundColor = darkerButtonColor
                config.baseForegroundColor = .white
                config.cornerStyle = .large
                characterMenuButton.configuration = config
                
            } else {
                
                characterMenuButton.setTitle("\(selectedCharacter.name) ▼", for: .normal)
                characterMenuButton.backgroundColor = darkerButtonColor
                characterMenuButton.setTitleColor(.white, for: .normal)
                characterMenuButton.tintColor = .white
                
            }
        }
    }
    
    func setupCharacterMenu() {
        characterMenuButton.menu = CharacterMenuBuilder.makeMenu(selectedCharacter: selectedCharacter) { [weak self] character in self?.changeCharacter(to: character) }

            characterMenuButton.showsMenuAsPrimaryAction = true
    }
    
    func setupCharacterMenuButton() {
        characterMenuButton.layer.cornerRadius = 16
        characterMenuButton.clipsToBounds = true
        characterMenuButton.addTarget(self, action: #selector(playMenuOpenSound), for: .touchDown)
    }
    
    func changeCharacter(to character: Character) {
        
        selectedCharacter = character
        refreshSelectedCharacterUI()
        setupCharacterMenu()
        
    }
    
    @objc func playMenuOpenSound() {
        soundPlayer.play(named: "SelectYourPlayer")
    }
    
}
