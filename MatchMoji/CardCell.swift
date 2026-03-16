//
//  CardCell.swift
//  MatchMoji
//
//  Created by Shreya Rangappagari on 15/03/26.
//

import UIKit

final class CardCell: UICollectionViewCell {

    private let emojiLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 36)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)

        contentView.backgroundColor = .systemGray5
        contentView.layer.cornerRadius = 12
        contentView.layer.borderWidth = 1
        contentView.layer.borderColor = UIColor.systemGray3.cgColor

        contentView.addSubview(emojiLabel)

        NSLayoutConstraint.activate([
            emojiLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            emojiLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor)
        ])
    }

    required init?(coder: NSCoder) {
        fatalError()
    }

    func configure(with emoji: String?, isFlipped: Bool) {

            if isFlipped {
                emojiLabel.text = emoji
                contentView.backgroundColor = .white
            } else {
                emojiLabel.text = ""
                contentView.backgroundColor = .systemGray5
            }
        }
}
