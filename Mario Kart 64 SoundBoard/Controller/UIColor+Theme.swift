//
//  UIColor+Theme.swift
//  Mario Kart 64 SoundBoard
//
//  Created by Alberto Williams on 3/16/26.
//

import UIKit

extension UIColor {
    func darker(by amount: CGFloat = 0.15) -> UIColor {
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        var alpha: CGFloat = 0

        if getRed(&red, green: &green, blue: &blue, alpha: &alpha) {
            return UIColor(
                red: max(red - amount, 0.0),
                green: max(green - amount, 0.0),
                blue: max(blue - amount, 0.0),
                alpha: alpha
            )
        }

        return self
    }
}
