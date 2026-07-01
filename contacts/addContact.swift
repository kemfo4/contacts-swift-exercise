//
//  addContact.swift
//  contacts
//
//  Created by Mateusz Kmieć on 30/06/2026.
//

import Foundation

func addContact() {
    var Data: [(String, String)] = [("Imię", ""), ("Region", ""), ("Numer","")]
    var currentlyOn = 0
    
    print("\u{001B}[?25l", terminator: "")
    
    repeat {
        clearScreen()
        for (i, (name, text)) in Data.enumerated() {
            print("Podaj \(name): \(text)", terminator: "")
            if i == currentlyOn {
                print("\u{001B}[0;47m \u{001B}[0;0m")
            } else {
                print()
            }
        }
        
        let input = Int(getchar())
        switch input {
        case 10:
            currentlyOn+=1
            
        case (8 | 127):
            if currentlyOn > 0 && Data[currentlyOn].1.isEmpty {
                currentlyOn-=1
            } else {
                Data[currentlyOn].1.popLast()
            }
            
        default:
            Data[currentlyOn].1 += String(Character(UnicodeScalar(input) ?? "0"))
        }
    } while currentlyOn < 3
    
    print("\u{001B}[?25h", terminator: "")
    
    Contacts.append(Contact(Nickname: Data[0].1, Region: UInt8(Data[1].1) ?? 48, Number: Data[2].1))
}
