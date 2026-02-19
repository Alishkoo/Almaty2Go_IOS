//
//  EventRepositoryProtocol.swift
//  Almaty2Go
//
//  Created by Alibek Baisholanov on 19.02.2026.
//


import Foundation

// MARK: - Protocol

protocol EventRepositoryProtocol {
    func fetchMovies() async throws -> [MovieDTO]
    func fetchConcerts() async throws -> [ConcertDTO]
    func fetchTheatre() async throws -> [TheatreDTO]
    func fetchStandups() async throws -> [StandupDTO]
    func fetchSessions() async throws -> [SessionDTO]
}


final class EventRepository: EventRepositoryProtocol {
    private let client: APIClientProtocol

    init(client: APIClientProtocol = APIClient.shared) {
        self.client = client
    }

    func fetchMovies() async throws -> [MovieDTO] {
        try await client.fetch(.movies)
    }

    func fetchConcerts() async throws -> [ConcertDTO] {
        try await client.fetch(.concerts)
    }

    func fetchTheatre() async throws -> [TheatreDTO] {
        try await client.fetch(.theatre)
    }

    func fetchStandups() async throws -> [StandupDTO] {
        try await client.fetch(.standups)
    }

    func fetchSessions() async throws -> [SessionDTO] {
        try await client.fetch(.sessions)
    }
}
