//
//  SoundClipCollectionViewCell.swift
//  Mario Kart 64 Soundboard
//
//  Created by Alberto Williams on 3/14/26.
//

import UIKit

class SoundClipCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()

        backgroundColor = .clear
        contentView.backgroundColor = .clear
        titleLabel.backgroundColor = UIColor.white.withAlphaComponent(0.65)
    }
    
    func configure(imageName: String, title: String) {
        imageView.image = UIImage(named: imageName)
        titleLabel.text = title
    }

}
