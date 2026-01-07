//
//  HorizontalTabBar.swift
//  MusicStreaming
//
//  Created by MACM72 on 28/11/25.
//

import UIKit

final class HorizontalTabBar: UIView {
    
    private var tabs: [TabItem] = []
    private var buttons: [UIButton] = []
    var onTabSelected: ((Int) -> Void)?
    
    private let scrollView: UIScrollView = {
        let sv = UIScrollView()
        sv.showsHorizontalScrollIndicator = false
        sv.translatesAutoresizingMaskIntoConstraints = false
        return sv
    }()
    
    private let stackView: UIStackView = {
        let sv = UIStackView()
        sv.axis = .horizontal
        sv.spacing = 32
        sv.translatesAutoresizingMaskIntoConstraints = false
        return sv
    }()
    
    private let underlineView: UIView = {
        let view = UIView()
        view.backgroundColor = .systemRed
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private var underlineLeadingConstraint: NSLayoutConstraint?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    private func setupUI() {
        addSubview(scrollView)
        scrollView.addSubview(stackView)
        addSubview(underlineView)
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            stackView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            stackView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor, constant: -16),
            stackView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor, constant: -4),
            stackView.heightAnchor.constraint(equalTo: scrollView.heightAnchor, constant: -4),
            
            underlineView.heightAnchor.constraint(equalToConstant: 3),
            underlineView.bottomAnchor.constraint(equalTo: bottomAnchor),
            underlineView.widthAnchor.constraint(equalToConstant: 40)
        ])
    }
    
    func configure(with tabs: [TabItem]) {
        self.tabs = tabs
        stackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
        buttons.removeAll()
        
        for (index, tab) in tabs.enumerated() {
            let button = UIButton(type: .system)
            button.setTitle(tab.title, for: .normal)
            button.titleLabel?.font = tab.isSelected ?
                UIFont.systemFont(ofSize: 17, weight: .semibold) :
                UIFont.systemFont(ofSize: 17, weight: .regular)
            button.setTitleColor(tab.isSelected ? .label : .systemGray, for: .normal)
            button.tag = index
            button.addTarget(self, action: #selector(tabTapped(_:)), for: .touchUpInside)
            
            stackView.addArrangedSubview(button)
            buttons.append(button)
            
            if tab.isSelected {
                DispatchQueue.main.async {
                    self.updateUnderline(for: button)
                }
            }
        }
    }
    
    @objc private func tabTapped(_ sender: UIButton) {
        let index = sender.tag
        
        buttons.enumerated().forEach { idx, btn in
            let isSelected = idx == index
            btn.titleLabel?.font = isSelected ?
                UIFont.systemFont(ofSize: 17, weight: .semibold) :
                UIFont.systemFont(ofSize: 17, weight: .regular)
            btn.setTitleColor(isSelected ? .label : .systemGray, for: .normal)
        }
        
        updateUnderline(for: sender, animated: true)
        onTabSelected?(index)
    }
    
    private func updateUnderline(for button: UIButton, animated: Bool = false) {
        underlineLeadingConstraint?.isActive = false
        underlineLeadingConstraint = underlineView.centerXAnchor.constraint(equalTo: button.centerXAnchor)
        underlineLeadingConstraint?.isActive = true
        
        if animated {
            UIView.animate(withDuration: 0.25) {
                self.layoutIfNeeded()
            }
        }
    }
}
