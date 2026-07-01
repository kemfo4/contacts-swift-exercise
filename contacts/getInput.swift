//
//  getInput.swift
//  contacts
//
//  Created by Mateusz Kmieć on 01/07/2026.
//

import Foundation
func getInput() -> String {
    var input: Int = Int(getchar())
    var output = ""
    while input != 10 {
        output+=String(Character(UnicodeScalar(input) ?? "0"))
        print(output.last!, terminator: "")
        input=Int(getchar())
    }
    
    return output
}
