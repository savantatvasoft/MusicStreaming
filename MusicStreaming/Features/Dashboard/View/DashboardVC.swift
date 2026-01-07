//
//  HomeVC.swift
//  MusicStreaming
//
//  Created by MACM72 on 27/11/25.
//

import UIKit
import SwiftUI


final class DashboardVC: UIViewController {
    
    private let headerView = CustomSearchHeaderView()
    private let viewModel = DashboardVM()
    
    private let tableView: UITableView = {
        let table = UITableView(frame: .zero, style: .plain)
        table.showsVerticalScrollIndicator = false
        table.separatorStyle = .none
        table.backgroundColor = .systemBackground
        table.translatesAutoresizingMaskIntoConstraints = false
        return table
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemBackground
        setupUI()
        setConstraints()
        setupTableView()
    }
    
    private func setupUI() {
        headerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(headerView)
        view.addSubview(tableView)
    }
    
    private func setConstraints() {
        NSLayoutConstraint.activate([
            headerView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            headerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            headerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            headerView.heightAnchor.constraint(equalToConstant: 60),
            
            tableView.topAnchor.constraint(equalTo: headerView.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func setupTableView() {
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(TabBarCell.self, forCellReuseIdentifier: TabBarCell.identifier)
        tableView.register(PodcastSectionCell.self, forCellReuseIdentifier: PodcastSectionCell.identifier)
    }
}

// MARK: - TableView DataSource & Delegate
extension DashboardVC: UITableViewDataSource, UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return viewModel.sections.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let section = viewModel.sections[indexPath.section]
        
        switch section {
        case .tabs:
            let cell = tableView.dequeueReusableCell(withIdentifier: TabBarCell.identifier, for: indexPath) as! TabBarCell
            cell.tabBar.configure(with: viewModel.tabs)
            cell.tabBar.onTabSelected = { [weak self] index in
                self?.viewModel.selectTab(at: index)
                print("Selected tab: \(index)")
            }
            return cell
            
        case .trendingPodcasts, .recommendedPodcasts, .recentlyPlayed:
            let cell = tableView.dequeueReusableCell(withIdentifier: PodcastSectionCell.identifier, for: indexPath) as! PodcastSectionCell
            let title = viewModel.getSectionTitle(for: section)
            let podcasts = viewModel.getPodcasts(for: section)
            cell.configure(title: title, podcasts: podcasts)
            cell.onSeeAllTapped = {
                print("See All tapped for: \(title)")
            }
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let section = viewModel.sections[indexPath.section]
        switch section {
        case .tabs:
            return 66
        case .trendingPodcasts, .recommendedPodcasts, .recentlyPlayed:
            return UITableView.automaticDimension
        }
    }
}


#if DEBUG


struct DashboardVCPreview: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> some UIViewController {
        return DashboardVC()
    }
    
    func updateUIViewController(_ uiViewController: UIViewControllerType, context: Context) {}
}

#Preview {
    DashboardVCPreview()
}
#endif
