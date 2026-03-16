//
//  ViewController.swift
//  MatchMoji
//
//  Created by Shreya Rangappagari on 10/03/26.
//

import UIKit

final class ViewController: UIViewController {

    private let startButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Start Game", for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 24)
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .white

        setupUI()
    }

    private func setupUI() {

        view.addSubview(startButton)

        startButton.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([

            startButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            startButton.centerYAnchor.constraint(equalTo: view.centerYAnchor)

        ])

        startButton.addTarget(self,
                              action: #selector(startGameTapped),
                              for: .touchUpInside)
    }

    @objc private func startGameTapped() {

        let gameVC = GameViewController()
        navigationController?.pushViewController(gameVC, animated: true)

    }
}

/*
 
 - if we add fns in extensions -- what is the help ?
 - weak self - where we all need to use ?
 
 */
