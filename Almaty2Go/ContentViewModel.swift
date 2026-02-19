//
//  ContentViewModel.swift
//  Almaty2Go
//
//  Created by Alibek Baisholanov on 19.02.2026.
//


import Foundation
import Combine

@MainActor
final class ContentViewModel: ObservableObject {

    @Published var popularEvents: [Event] = []
    @Published var standups: [CompactEvent] = []
    @Published var theatre: [CompactEvent] = []

    @Published var isLoading = false
    @Published var errorMessage: String?

    private let repository: EventRepositoryProtocol

    init(repository: EventRepositoryProtocol = EventRepository()) {
        self.repository = repository
    }

    // MARK: - Load

    func loadAll() async {
        isLoading = true
        errorMessage = nil

        await withTaskGroup(of: Void.self) { group in
            group.addTask { await self.loadConcerts() }
            group.addTask { await self.loadStandups() }
            group.addTask { await self.loadTheatre() }
        }

        isLoading = false
    }

    // MARK: - Private

    private func loadConcerts() async {
        do {
            let dtos = try await repository.fetchConcerts()
            popularEvents = dtos.map { EventMapper.toEvent($0) }
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private func loadStandups() async {
        do {
            let dtos = try await repository.fetchStandups()
            standups = dtos.map { EventMapper.toCompactEvent($0) }
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private func loadTheatre() async {
        do {
            let dtos = try await repository.fetchTheatre()
            theatre = dtos.map { EventMapper.toCompactEvent($0) }
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
