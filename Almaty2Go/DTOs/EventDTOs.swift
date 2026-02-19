//
//  MovieDTO.swift
//  Almaty2Go
//
//  Created by Alibek Baisholanov on 19.02.2026.
//


import Foundation

// MARK: - MovieDTO

struct MovieDTO: Codable, Identifiable {
    let id: Int
    let movie_id: Int
    let event_type_id: Int
    let title: String
    let title_original: String?
    let rating: Double?
    let age_restriction: Int?
    let duration: Int?
    let genres: String?
    let premiere_date: String?
    let poster: String?
    let is_pre_sales: Bool
    let movie_url: String?
}

// MARK: - ConcertDTO

struct ConcertDTO: Codable, Identifiable {
    let id: Int
    let concert_id: Int
    let event_type_id: Int
    let title: String
    let title_ru: String?
    let url: String
    let poster: String?
    let type: String?
    let date: String?
    let place: String?
    let hall: String?
    let city: String?
    let price: Double?
    let currency: String?
    let category_id: Int?
    let last_modified: String?
}

// MARK: - TheatreDTO

struct TheatreDTO: Codable, Identifiable {
    let id: Int
    let play_id: Int
    let partner_name: String?
    let event_type_id: Int
    let name: String
    let age_restriction: Int?
    let premiere_kaz: String?
    let next_session_date: String?
    let small_poster: String?
    let event_url: String?
    let price_from: Int?
}

// MARK: - StandupDTO

struct StandupDTO: Codable, Identifiable {
    let id: Int
    let standup_id: Int
    let event_type_id: Int
    let title: String
    let url: String
    let image: String?
    let image_mobile: String?
    let type: String?
    let address: String?
    let city: String?
    let category: String?
    let description: String?
    let content: String?
    let price: Int?
    let event_dates: String?
    let card_info: String?
    let card_ticket_url: String?
}

// MARK: - SessionDTO

struct SessionDTO: Codable, Identifiable {
    let id: Int
    let session_id: Int
    let time: String?
    let date: String?
    let language: String?
    let is_3d: Bool
    let is_imax: Bool
    let is_atmos: Bool
    let adult: Int?
    let child: Int?
    let student: Int?
    let vip: Int?
    let movie_id: Int
}