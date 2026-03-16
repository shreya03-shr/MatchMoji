//
//  LeaderboardViewController.swift
//  MatchMoji
//
//  Created by Shreya Rangappagari on 11/03/26.
//
import UIKit
final class LeaderboardViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        title = "Leaderboard"
        
        let label = UILabel()
        
        label.text = "Leaderboard will be updated soon"
        label.font = .systemFont(ofSize: 24)
        label.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(label)
        
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
}
