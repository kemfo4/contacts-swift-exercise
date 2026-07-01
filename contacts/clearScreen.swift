//
//  clearScreen.swift
//  contacts
//
//  Created by Mateusz Kmieć on 29/06/2026.
//

import Foundation

func clearScreen() {
    print("\u{001B}[2J\u{001B}[H", terminator: "")
}
