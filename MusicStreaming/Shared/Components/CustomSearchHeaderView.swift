import UIKit

final class CustomSearchHeaderView: UIView {
    
    private let container: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(red: 0.96, green: 0.96, blue: 0.97, alpha: 1.0)
        view.layer.cornerRadius = 12
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let searchIcon: UIImageView = {
        let img = UIImageView(image: UIImage(systemName: "magnifyingglass"))
        img.tintColor = UIColor(red: 0.34, green: 0.34, blue: 0.36, alpha: 1.0)
        img.translatesAutoresizingMaskIntoConstraints = false
        img.contentMode = .scaleAspectFit
        return img
    }()
    
    private let placeholderLabel: UILabel = {
        let label = UILabel()
        label.text = "Search Songs, Playlists & Podcasts"
        label.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        label.textColor = UIColor(red: 0.46, green: 0.46, blue: 0.50, alpha: 1.0)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let micIcon: UIImageView = {
        let img = UIImageView(image: UIImage(systemName: "mic.fill"))
        img.tintColor = UIColor(red: 0.34, green: 0.34, blue: 0.36, alpha: 1.0)
        img.translatesAutoresizingMaskIntoConstraints = false
        img.contentMode = .scaleAspectFit
        return img
    }()
    
    private let profileImage: UIImageView = {
        let img = UIImageView()
        img.image = UIImage(systemName: "person.crop.circle.fill")
        img.tintColor = UIColor(red: 0.34, green: 0.34, blue: 0.36, alpha: 1.0)
        img.translatesAutoresizingMaskIntoConstraints = false
        img.contentMode = .scaleAspectFit
        return img
    }()
    
    private let coinBadge: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(red: 0.37, green: 0.36, blue: 1.0, alpha: 1.0)
        view.layer.cornerRadius = 10
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let coinLabel: UILabel = {
        let lbl = UILabel()
        lbl.text = "2k"
        lbl.font = UIFont.systemFont(ofSize: 11, weight: .bold)
        lbl.textColor = .white
        lbl.textAlignment = .center
        lbl.translatesAutoresizingMaskIntoConstraints = false
        return lbl
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .clear
        setupUI()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
    
    private func setupUI() {
        addSubview(container)
        container.addSubview(searchIcon)
        container.addSubview(placeholderLabel)
        container.addSubview(micIcon)
        container.addSubview(profileImage)
        addSubview(coinBadge)
        coinBadge.addSubview(coinLabel)
        
        placeholderLabel.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            // Container
            container.topAnchor.constraint(equalTo: topAnchor),
            container.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            container.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            container.heightAnchor.constraint(equalToConstant: 40),
            container.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            // Search icon
            searchIcon.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            searchIcon.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            searchIcon.widthAnchor.constraint(equalToConstant: 22),
            searchIcon.heightAnchor.constraint(equalToConstant: 22),
            
            // Placeholder Label
            placeholderLabel.leadingAnchor.constraint(equalTo: searchIcon.trailingAnchor, constant: 12),
            placeholderLabel.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            placeholderLabel.trailingAnchor.constraint(lessThanOrEqualTo: micIcon.leadingAnchor, constant: -12),
            
            // Mic Icon
            micIcon.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            micIcon.widthAnchor.constraint(equalToConstant: 22),
            micIcon.heightAnchor.constraint(equalToConstant: 22),
            micIcon.trailingAnchor.constraint(equalTo: profileImage.leadingAnchor, constant: -16),
            
            // Profile image
            profileImage.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            profileImage.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -14),
            profileImage.widthAnchor.constraint(equalToConstant: 34),
            profileImage.heightAnchor.constraint(equalToConstant: 34),
            
            // Coin badge - overlaps profile
            coinBadge.centerYAnchor.constraint(equalTo: profileImage.centerYAnchor),
            coinBadge.leadingAnchor.constraint(equalTo: profileImage.trailingAnchor, constant: -12),
            coinBadge.widthAnchor.constraint(equalToConstant: 34),
            coinBadge.heightAnchor.constraint(equalToConstant: 20),
            
            // Coin label
            coinLabel.centerXAnchor.constraint(equalTo: coinBadge.centerXAnchor),
            coinLabel.centerYAnchor.constraint(equalTo: coinBadge.centerYAnchor)
        ])
    }
}
