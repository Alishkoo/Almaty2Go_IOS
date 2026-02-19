//
//  Event.swift
//  Almaty2Go
//
//  Created by Alibek Baisholanov on 18.02.2026.
//

import Foundation

struct Event: Identifiable {
    let id = UUID()
    let title: String
    let location: String
    let date: String
    let imageURL: String
    let priceFrom: Int
    let joinedCount: String
    let isPopular: Bool
    var isFavorite: Bool
}

extension Event {
    static let sample = Event(
        title: "Imagine Dragons Tour",
        location: "Almaty Arena",
        date: "12 July, 2024",
        imageURL: "https://images.unsplash.com/photo-1540039155733-5bb30b53aa14?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80",
        priceFrom: 50,
        joinedCount: "+2k joined",
        isPopular: true,
        isFavorite: false
    )
}
