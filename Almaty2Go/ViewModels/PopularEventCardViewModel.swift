//
//  EventViewModel.swift
//  Almaty2Go
//
//  Created by Alibek Baisholanov on 18.02.2026.
//

import Foundation
import Combine

@MainActor
final class PopularEventCardViewModel: ObservableObject {
    @Published var event: Event

    init(event: Event) {
        self.event = event
    }

    func toggleFavorite() {
        event.isFavorite.toggle()
    }
}
