//
//  PodcastCard.swift
//  MusicStreaming
//
//  Created by MACM72 on 28/11/25.
//

import UIKit

final class PodcastCard: UIView {
    
    private let imageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.layer.cornerRadius = 12
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()
    
    private let badgeIcon: UIImageView = {
        let iv = UIImageView(image: UIImage(systemName: "play.circle.fill"))
        iv.tintColor = .white
        iv.backgroundColor = .systemRed
        iv.contentMode = .center
        iv.layer.cornerRadius = 16
        iv.clipsToBounds = true
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()
    
    private let titleLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        lbl.textColor = .label
        lbl.numberOfLines = 2
        lbl.translatesAutoresizingMaskIntoConstraints = false
        return lbl
    }()
    
    private let languageLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        lbl.textColor = .systemGray
        lbl.translatesAutoresizingMaskIntoConstraints = false
        return lbl
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    private func setupUI() {
        addSubview(imageView)
        imageView.addSubview(badgeIcon)
        addSubview(titleLabel)
        addSubview(languageLabel)
        
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: topAnchor),
            imageView.leadingAnchor.constraint(equalTo: leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: trailingAnchor),
            imageView.heightAnchor.constraint(equalTo: imageView.widthAnchor, multiplier: 0.75),
            
            badgeIcon.widthAnchor.constraint(equalToConstant: 32),
            badgeIcon.heightAnchor.constraint(equalToConstant: 32),
            badgeIcon.trailingAnchor.constraint(equalTo: imageView.trailingAnchor, constant: -8),
            badgeIcon.bottomAnchor.constraint(equalTo: imageView.bottomAnchor, constant: -8),
            
            titleLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 8),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor),
            
            languageLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 4),
            languageLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            languageLabel.trailingAnchor.constraint(equalTo: trailingAnchor),
            languageLabel.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
    
    func configure(with podcast: PodcastItem) {
        titleLabel.text = podcast.title
        languageLabel.text = podcast.language
        imageView.backgroundColor = podcast.backgroundColor
    }
}
