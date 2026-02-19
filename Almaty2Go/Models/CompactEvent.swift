//
//  CompactEvent.swift
//  Almaty2Go
//
//  Created by Alibek Baisholanov on 19.02.2026.
//


import Foundation

struct CompactEvent: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let imageURL: String
    let date: String
    let time: String
    let venue: String
    let price: Int
    let ageRestriction: String?  
}

extension CompactEvent {
    static let sample = CompactEvent(
        title: "Stand-up: Nurlan Saburov",
        description: "New material, special guest performance",
        imageURL: "https://images.unsplash.com/photo-1585699324551-f6c309eedeca?ixlib=rb-4.0.3&auto=format&fit=crop&w=400&q=80",
        date: "Fri, Oct 13",
        time: "20:00",
        venue: "Almaty Arena",
        price: 30,
        ageRestriction: "18+"
    )

    static let samples: [CompactEvent] = [
        .sample,
        CompactEvent(
            title: "Jazz Evening with Dimash",
            description: "An intimate evening of jazz and soul music",
            imageURL: "https://images.unsplash.com/photo-1415201364774-f6f0bb35f28f?auto=format&fit=crop&w=400&q=80",
            date: "Sat, Oct 14",
            time: "19:00",
            venue: "Esentai Hall",
            price: 45,
            ageRestriction: nil
        ),
        CompactEvent(
            title: "Tech Conference 2024",
            description: "AI, startups and future of Kazakhstan tech scene",
            imageURL: "https://images.unsplash.com/photo-1540575467063-178a50c2df87?auto=format&fit=crop&w=400&q=80",
            date: "Sun, Oct 15",
            time: "10:00",
            venue: "KIMEP University",
            price: 15,
            ageRestriction: nil
        )
    ]
}
