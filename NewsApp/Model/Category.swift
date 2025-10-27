//
//  Category.swift
//  NewsApp
//
//  Created by Анатолий Чириков on 07.10.2025.
//

import Foundation


enum Category: String, CaseIterable {
    case all = "All news"
    case business = "Business"
    case technology = "Technology"
    case entertainment = "Entertainment"
    case sports = "Sports"
    
    var displayTitile: String { rawValue }
    
    var gnewsTopic: String {
        switch self {
        case .all: return "general"
        case .technology: return "technology"
        case .business: return "business"
        case .entertainment: return "entertainment"
        case .sports: return "sports"
        }
    }
}
