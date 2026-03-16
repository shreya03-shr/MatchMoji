//
//  GameViewModel.swift
//  MatchMoji
//
//  Created by Shreya Rangappagari on 10/03/26.
//

import Foundation

final class GameViewModel {
    
    private(set) var cards: [Card] = []
    private(set) var targetEmoji: String = ""
    var numberOfCards: Int = 16
    var gameWon: ((Int) -> Void)?
    private var timer: Timer?
    private var seconds: Int = 0
    var timerUpdate: ((Int) -> Void)?
    
    func startGame() {
        targetEmoji = EmojiData.emojis.randomElement() ?? "😀"
        
        cards.removeAll()
        for _ in 0..<numberOfCards {
            
            let randomEmoji = EmojiData.emojis.randomElement() ?? "😀"
            
            let card = Card(emoji: randomEmoji)
            
            cards.append(card)
        }
        let randomIndex = Int.random(in: 0..<numberOfCards)
        cards[randomIndex] = Card(emoji: targetEmoji)
    }
    
    
    func flipCard(at index: Int) {
        guard cards.indices.contains(index) else { return }
        
        cards[index].isFlipped = true
        
        if cards[index].emoji == targetEmoji {
            
            timer?.invalidate()
            
            gameWon?(seconds)
        }
    }
    
    
    func startTimer() {
        
        seconds = 0
        
        timer = Timer.scheduledTimer(withTimeInterval: 1.0,
                                     repeats: true) { [weak self] _ in
            
            guard let self = self else { return }
            
            self.seconds += 1
            
            self.timerUpdate?(self.seconds)
        }
    }
    
    
    func stopTimer() {
        
        timer?.invalidate()
        timer = nil
    }
    
    
    func resetGame() {
        
        stopTimer()
        
        seconds = 0
        
        cards.removeAll()
    }
    
    
    func getTargetEmoji() -> String {
        return targetEmoji
    }
}
