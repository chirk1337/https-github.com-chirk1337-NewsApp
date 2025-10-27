//
//  NewsItem.swift
//  NewsApp
//
//  Created by Анатолий Чириков on 08.10.2025.
//

import Foundation

struct NewsItem: Hashable, Sendable {
    let id: UUID
    let title: String
    let publishedAt: Date
    let isFeatured: Bool
    
    init(id: UUID = UUID(), title: String, publishedAt: Date, isFeatured: Bool = false) {
        self.id = id
        self.title = title
        self.publishedAt = publishedAt
        self.isFeatured = isFeatured
    }
    
    static func == (lhs: NewsItem, rhs: NewsItem) -> Bool { lhs.id == rhs.id }
        func hash(into hasher: inout Hasher) { hasher.combine(id) }
}
