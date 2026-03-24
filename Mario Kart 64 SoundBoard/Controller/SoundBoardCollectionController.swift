import UIKit

class SoundBoardCollectionController: NSObject, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    var character: Character
    let soundPlayer: SoundPlayer
    
    init(character: Character, soundPlayer: SoundPlayer) {
        self.character = character
        self.soundPlayer = soundPlayer
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return character.sounds.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SoundClipCollectionViewCell", for: indexPath) as! SoundClipCollectionViewCell
        let sound = character.sounds[indexPath.item]
        cell.configure(imageName: character.imageName, title: sound.title)
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let sound = character.sounds[indexPath.item]
        soundPlayer.play(named: sound.fileName)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        let columns: CGFloat = 2
        let leftInset: CGFloat = 16
        let rightInset: CGFloat = 16
        let interItemSpacing: CGFloat = 12
        
        let totalSpacing = leftInset + rightInset + (interItemSpacing * (columns - 1))
        let width = floor((collectionView.bounds.width - totalSpacing) / columns)
        
        return CGSize(width: width, height: width + 35)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 12
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 12
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 12, left: 16, bottom: 12, right: 16)
    }
}
