//
//  EventCardViewModel.swift
//  Almaty2Go
//
//  Created by Alibek Baisholanov on 19.02.2026.
//


import Foundation
import Combine

@MainActor
final class EventCardViewModel: ObservableObject {
    @Published private(set) var event: CompactEvent

    init(event: CompactEvent) {
        self.event = event
    }


    var title: String { event.title }
    var description: String { event.description }
    var imageURL: String { event.imageURL }
    var ageRestriction: String? { event.ageRestriction }
    var dateText: String { event.date }
    var subtitleText: String { "\(event.time) • \(event.venue)" }
    var buyButtonText: String { "Buy $\(event.price)" }

    // MARK: - Actions

    func buyTapped() {
       
        print("Buy tapped for: \(event.title)")
    }
}
