//
//  GameViewController.swift
//  MatchMoji
//
//  Created by Shreya Rangappagari on 11/03/26.
//

import UIKit

final class GameViewController: UIViewController {

    private let viewModel = GameViewModel()

    private let targetEmojiLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 50)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let instructionLabel: UILabel = {
        let label = UILabel()
        label.text = "Find the matching card"
        label.font = .systemFont(ofSize: 18, weight: .medium)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let timerLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 20)
        label.textAlignment = .center
        label.text = "00:00"
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let collectionView: UICollectionView = {

        let layout = UICollectionViewFlowLayout()

        layout.minimumLineSpacing = 10
        layout.minimumInteritemSpacing = 10

        let cv = UICollectionView(frame: .zero,
                                  collectionViewLayout: layout)

        cv.translatesAutoresizingMaskIntoConstraints = false
        cv.backgroundColor = .clear
        cv.alwaysBounceVertical = true

        return cv
    }()

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .white

        setupUI()

        collectionView.register(CardCell.self,
                                forCellWithReuseIdentifier: "CardCell")

        collectionView.dataSource = self
        collectionView.delegate = self

        viewModel.startGame()
        viewModel.startTimer()

        targetEmojiLabel.text = viewModel.getTargetEmoji()

        viewModel.timerUpdate = { [weak self] seconds in

            DispatchQueue.main.async {

                let minutes = seconds / 60
                let remainingSeconds = seconds % 60

                let formatted = String(format: "%02d:%02d",
                                       minutes,
                                       remainingSeconds)

                self?.timerLabel.text = formatted
            }
        }

        viewModel.gameWon = { [weak self] seconds in
            DispatchQueue.main.async {
                self?.showWinAlert(time: seconds)
            }
        }
    }
}

private extension GameViewController {

    func setupUI() {

        view.addSubview(targetEmojiLabel)
        view.addSubview(instructionLabel)
        view.addSubview(timerLabel)
        view.addSubview(collectionView)

        NSLayoutConstraint.activate([

            targetEmojiLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            targetEmojiLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            instructionLabel.topAnchor.constraint(equalTo: targetEmojiLabel.bottomAnchor, constant: 4),
            instructionLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            timerLabel.topAnchor.constraint(equalTo: instructionLabel.bottomAnchor, constant: 20),
            timerLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            collectionView.topAnchor.constraint(equalTo: timerLabel.bottomAnchor, constant: 30),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            collectionView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20)
        ])
    }
    
    func numberOfColumns() -> Int {

            let count = viewModel.numberOfCards

            if count <= 9 {
                return 3
            } else if count <= 16 {
                return 4
            } else {
                return 5
            }
        }

    func showWinAlert(time: Int) {
        
        let minutes = time / 60
        let seconds = time % 60
        let minuteText = minutes == 1 ? "min" : "mins"
        let secondText = seconds == 1 ? "sec" : "secs"
        let message: String

            if minutes > 0 {
                message = "Time: \(minutes) \(minuteText) \(seconds) \(secondText)"
            } else {
                message = "Time: \(seconds) \(secondText)"
            }

        let alert = UIAlertController(
                title: "🎉 You Won!",
                message: message,
                preferredStyle: .alert
            )

        let playAgain = UIAlertAction(title: "Play Again", style: .default) { [weak self] _ in

            guard let self = self else { return }

            for cell in self.collectionView.visibleCells {

                UIView.transition(with: cell.contentView,
                                  duration: 0.4,
                                  options: .transitionFlipFromRight,
                                  animations: {

                    if let cardCell = cell as? CardCell {
                        cardCell.configure(with: nil, isFlipped: false)
                    }
                })
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {

                self.viewModel.resetGame()
                self.viewModel.startGame()
                self.viewModel.startTimer()

                self.targetEmojiLabel.text = self.viewModel.getTargetEmoji()

                self.collectionView.reloadData()
            }
        }

        alert.addAction(playAgain)

        present(alert, animated: true)
    }
}

extension GameViewController: UICollectionViewDataSource {

    func collectionView(_ collectionView: UICollectionView,
                        numberOfItemsInSection section: Int) -> Int {

        return viewModel.numberOfCards
    }

    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {

        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: "CardCell",
            for: indexPath
        ) as? CardCell else {
            return UICollectionViewCell()
        }

        guard let card = viewModel.cards[safe: indexPath.item] else {
            return cell
        }

        cell.configure(with: card.emoji,
                       isFlipped: card.isFlipped)

        return cell
    }
}

extension GameViewController: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView,
                        didSelectItemAt indexPath: IndexPath) {
        guard let card = viewModel.cards[safe: indexPath.item] else {
            return
        }

        if card.isFlipped {
            return
        }

        viewModel.flipCard(at: indexPath.item)

        guard let updatedCard = viewModel.cards[safe: indexPath.item] else {
            return
        }

        if let cell = collectionView.cellForItem(at: indexPath) as? CardCell {

            UIView.transition(with: cell.contentView,
                              duration: 0.4,
                              options: .transitionFlipFromLeft,
                              animations: {

                cell.configure(with: updatedCard.emoji,
                               isFlipped: updatedCard.isFlipped)

            })
        }
    }
}

extension GameViewController: UICollectionViewDelegateFlowLayout {

    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {

        let columns: CGFloat = 4
        let spacing: CGFloat = 10
        let totalSpacing = (columns - 1) * spacing
        let width = (collectionView.bounds.width - totalSpacing) / columns

        return CGSize(width: width, height: width)
    }
}
