//
//  Array+Safe.swift
//  MatchMoji
//
//  Created by Shreya Rangappagari on 16/03/26.
//

extension Array {

    subscript(safe index: Int) -> Element? {

        guard index >= 0 && index < count else {
            return nil
        }

        return self[index]
    }
}
