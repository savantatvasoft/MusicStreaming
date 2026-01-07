//
//  TabBarCell.swift
//  MusicStreaming
//
//  Created by MACM72 on 28/11/25.
//

import UIKit

final class TabBarCell: UITableViewCell {
    static let identifier = "TabBarCell"
    
    let tabBar = HorizontalTabBar()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    private func setupUI() {
        selectionStyle = .none
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        
        tabBar.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(tabBar)
        
        NSLayoutConstraint.activate([
            tabBar.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            tabBar.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            tabBar.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            tabBar.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            tabBar.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
}
