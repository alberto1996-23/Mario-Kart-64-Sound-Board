//
//  CharacterMenuBuiler.swift
//  Mario Kart 64 SoundBoard
//
//  Created by Alberto Williams on 3/16/26.
//

import UIKit

struct CharacterMenuBuilder {
    static func makeMenu(
        selectedCharacter: Character,
        onSelect: @escaping (Character) -> Void
    ) -> UIMenu {
        let actions = SoundLibrary.characters.map { character in
            UIAction(
                title: character.name,
                image: UIImage(named: character.imageName),
                state: character.name == selectedCharacter.name ? .on : .off
            ) { _ in
                onSelect(character)
            }
        }

        return UIMenu(title: "Select Your Player", children: actions)
    }
}
