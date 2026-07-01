//
//  main.swift
//  contacts
//
//  Created by Mateusz Kmieć on 28/06/2026.
//

import Foundation

struct Contact {
    var Nickname: String;
    var Region: UInt8;
    var Number: String;
}

var Contacts: [Contact] = []
var running = true
var selected: Int = 0
var options: [(String, () -> Void)] = [("Add contact", addContact), ("Show contacts", showContacts),  ("Exit", exit)]

var old = termios()
var new = termios()
tcgetattr(STDIN_FILENO, &old)

new = old
new.c_lflag &= ~UInt(ICANON | ECHO)

tcsetattr(STDIN_FILENO, TCSANOW, &new)
repeat {
    clearScreen()
    print("Choose your option:")
    for (i, (text, _)) in options.enumerated() {
        if selected == i {
            print("\u{001B}[0;47m", terminator: "")
        }
        print("\t\(i). \(text)")
        print("\u{001B}[0;0m", terminator: "")
    }

    if getchar() == 10 {
        options[selected].1()
    } else {
        getchar()
        let action = getchar()
        if action == 65 && selected > 0 {
            selected -= 1
        } else if action == 66 && selected < options.count-1{
            selected = selected+1
        }
    }

} while running
tcsetattr(STDIN_FILENO, TCSANOW, &old)
