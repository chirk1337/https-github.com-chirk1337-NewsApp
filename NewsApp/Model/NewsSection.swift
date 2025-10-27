//
//  NewsSection.swift
//  NewsApp
//
//  Created by Анатолий Чириков on 08.10.2025.
//

import Foundation


enum NewsSection: Hashable, Sendable {
    case featured
    case today
    case yesterday
    case thisWeek
    case earlier
    
    var title: String? {
        switch self {
        case .featured: return nil
        case .today: return "Сегодня"
        case .yesterday: return "Вчера"
        case .thisWeek: return "На этой неделе"
        case .earlier: return "Ранее"
        }
    }
}
