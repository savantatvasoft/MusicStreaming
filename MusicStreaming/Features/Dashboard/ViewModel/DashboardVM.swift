//
//  DashboardVM.swift
//  MusicStreaming
//
//  Created by MACM72 on 27/11/25.
//

import Foundation
import UIKit

final class DashboardVM{
    
    let sections: [DashboardSection] = [
        .tabs,
        .trendingPodcasts,
        .recommendedPodcasts,
        .recentlyPlayed
    ]
    
    private(set) var tabs: [TabItem] = [
        TabItem(title: "All", isSelected: true),
        TabItem(title: "Stories", isSelected: false),
        TabItem(title: "Motivation", isSelected: false),
        TabItem(title: "Devotional", isSelected: false)
    ]
    
    private(set) var trendingPodcasts: [PodcastItem] = [
        PodcastItem(id: "1", title: "Ikk Kudi With J...", language: "Hindi", imageURL: nil,
                    backgroundColor: UIColor(red: 0.1, green: 0.1, blue: 0.15, alpha: 1.0)),
        PodcastItem(id: "2", title: "Bold Thots", language: "English", imageURL: nil,
                    backgroundColor: UIColor(red: 0.0, green: 0.7, blue: 0.8, alpha: 1.0)),
        PodcastItem(id: "3", title: "Chaupai Sahib", language: "Punjabi", imageURL: nil,
                    backgroundColor: UIColor(red: 0.3, green: 0.3, blue: 0.7, alpha: 1.0)),
        PodcastItem(id: "4", title: "Tech Talks", language: "English", imageURL: nil,
                    backgroundColor: UIColor(red: 0.8, green: 0.2, blue: 0.3, alpha: 1.0))
    ]
    
    private(set) var recommendedPodcasts: [PodcastItem] = [
        PodcastItem(id: "5", title: "Morning Vibes", language: "English", imageURL: nil,
                    backgroundColor: UIColor(red: 0.95, green: 0.6, blue: 0.2, alpha: 1.0)),
        PodcastItem(id: "6", title: "Sukhmani Sahib", language: "Punjabi", imageURL: nil,
                    backgroundColor: UIColor(red: 0.2, green: 0.5, blue: 0.3, alpha: 1.0)),
        PodcastItem(id: "7", title: "Life Stories", language: "Hindi", imageURL: nil,
                    backgroundColor: UIColor(red: 0.6, green: 0.3, blue: 0.7, alpha: 1.0)),
        PodcastItem(id: "8", title: "Daily Dose", language: "English", imageURL: nil,
                    backgroundColor: UIColor(red: 0.1, green: 0.4, blue: 0.6, alpha: 1.0))
    ]
    
    private(set) var recentlyPlayed: [PodcastItem] = [
        PodcastItem(id: "9", title: "Night Tales", language: "English", imageURL: nil,
                    backgroundColor: UIColor(red: 0.2, green: 0.2, blue: 0.3, alpha: 1.0)),
        PodcastItem(id: "10", title: "Gurbani Vichar", language: "Punjabi", imageURL: nil,
                    backgroundColor: UIColor(red: 0.8, green: 0.5, blue: 0.1, alpha: 1.0)),
        PodcastItem(id: "11", title: "Bhakti Sangeet", language: "Hindi", imageURL: nil,
                    backgroundColor: UIColor(red: 0.9, green: 0.3, blue: 0.4, alpha: 1.0))
    ]
    
    func selectTab(at index: Int) {
        tabs = tabs.enumerated().map { idx, tab in
            TabItem(title: tab.title, isSelected: idx == index)
        }
    }
    
    func getSectionTitle(for section: DashboardSection) -> String {
        switch section {
        case .tabs: return ""
        case .trendingPodcasts: return "Trending Podcasts"
        case .recommendedPodcasts: return "Recommended For You"
        case .recentlyPlayed: return "Recently Played"
        }
    }
    
    func getPodcasts(for section: DashboardSection) -> [PodcastItem] {
        switch section {
        case .tabs: return []
        case .trendingPodcasts: return trendingPodcasts
        case .recommendedPodcasts: return recommendedPodcasts
        case .recentlyPlayed: return recentlyPlayed
        }
    }
}
