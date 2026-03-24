//
//  SoundLibrary.swift
//  Mario Kart 64 Soundboard
//
//  Created by Alberto Williams on 3/13/26.
//

import Foundation

struct SoundLibrary {
    static let characters: [Character] = [
        Character(
            name: "Mario",
            imageName: "mario",
            themeColorName: "marioRed",
            sounds: [
                SoundClip(title: "Hee Hee, I Got It!", fileName: "HeeHeeIGotIt"),
                SoundClip(title: "Lets-a-Go!", fileName: "LetsAGo"),
                SoundClip(title: "Mamma Mia!", fileName: "MarioMammaMia"),
                SoundClip(title: "Okeee Dokee!"),
                SoundClip(title: "Ow Wow Wow Wow!"),
                SoundClip(title: "Whee Hee!"),
                SoundClip(title: "Whoa Oh Oh!"),
                SoundClip(title: "Whoo Hoo!"),
                SoundClip(title: "Yeah Ha Ha Ha!", fileName: "MarioYeahHaHaHa"),
                SoundClip(title: "Yippeee!")
            ]
        ),
        Character(
            name: "Luigi",
            imageName: "luigi",
            themeColorName: "luigiGreen",
            sounds: [
                SoundClip(title: "Bingo! Oh Ho Ho!", fileName: "BingoOhHoHo"),
                SoundClip(title: "Here We Go!", fileName: "LuigiHereWeGo"),
                SoundClip(title: "Ho Hoh!"),
                SoundClip(title: "I'm-a-Luigi, Number 1!", fileName: "ImLuigiNumber1"),
                SoundClip(title: "Mamma Miaaa!"),
                SoundClip(title: "Owowowowow!"),
                SoundClip(title: "Yahoo!", fileName: "LuigiYahoo")
            ]
        ),
        Character(
            name: "Peach",
            imageName: "peach",
            themeColorName: "peachPink",
            sounds: [
                SoundClip(title: "Aaiieee!"),
                SoundClip(title: "All Right!", fileName: "AllRight"),
                SoundClip(title: "Bingo Bye Bye!", fileName: "BingoByeBye"),
                SoundClip(title: "Here We Gooo!", fileName: "PeachHereWeGooo"),
                SoundClip(title: "Lets Go!", fileName: "LetsGo"),
                SoundClip(title: "Peachy!"),
                SoundClip(title: "Take That!", fileName: "TakeThat"),
                SoundClip(title: "Yeah, Peach Has Got It!", fileName: "YeahPeachHasGotIt")
            ]
        ),
        Character(
            name: "Toad",
            imageName: "toad",
            themeColorName: "toadLightBlue",
            sounds: [
                SoundClip(title: "Aaaaaaaah!"),
                SoundClip(title: "Aaa Wowowow!", fileName: "AaaWowowow"),
                SoundClip(title: "Here We Go!", fileName: "ToadHereWeGo"),
                SoundClip(title: "I'm The Best!", fileName: "ImTheBest"),
                SoundClip(title: "Okay!"),
                SoundClip(title: "Woo!"),
                SoundClip(title: "Yahoo!", fileName: "ToadYahoo"),
                SoundClip(title: "Yeah, Ha Ha Ha!", fileName: "YeahHaHaHa")
            ]
        ),
        Character(
            name: "Yoshi",
            imageName: "yoshi",
            themeColorName: "yoshiLightGreen",
            sounds: [
                SoundClip(title: "Yoshi 01", fileName: "Yoshi01"),
                SoundClip(title: "Yoshi 02", fileName: "Yoshi02"),
                SoundClip(title: "Yoshi 03", fileName: "Yoshi03"),
                SoundClip(title: "Yoshi 04", fileName: "Yoshi04"),
                SoundClip(title: "Yoshi 05", fileName: "Yoshi05"),
                SoundClip(title: "Yoshi 06", fileName: "Yoshi06"),
                SoundClip(title: "Yoshi 07", fileName: "Yoshi07")
            ]
        ),
        Character(
            name: "DK",
            imageName: "dk",
            themeColorName: "dkBrown",
            sounds: [
                SoundClip(title: "DK 01", fileName: "DK01"),
                SoundClip(title: "DK 02", fileName: "DK02"),
                SoundClip(title: "DK 03", fileName: "DK03"),
                SoundClip(title: "DK 04", fileName: "DK04"),
                SoundClip(title: "DK 05", fileName: "DK05"),
                SoundClip(title: "DK 06", fileName: "DK06")
            ]
        ),
        Character(
            name: "Wario",
            imageName: "wario",
            themeColorName: "warioPurple",
            sounds: [
                SoundClip(title: "Aiyayaya!"),
                SoundClip(title: "Eh Heh Heh!", fileName: "EhHehHeh"),
                SoundClip(title: "Fire!"),
                SoundClip(title: "Here I Go!", fileName: "HereIGo"),
                SoundClip(title: "I'm-a-Wario! I'm-a-gonna Win!", fileName: "ImAWarioImAGonnaWin"),
                SoundClip(title: "Wahhh!")
            ]
        ),
        Character(
            name: "Bowser",
            imageName: "bowser",
            themeColorName: "bowserOrange",
            sounds: [
                SoundClip(title: "Bowser 01", fileName: "Bowser01"),
                SoundClip(title: "Bowser 02", fileName: "Bowser02"),
                SoundClip(title: "Bowser 03", fileName: "Bowser03")
            ]
        )
    ]
}
