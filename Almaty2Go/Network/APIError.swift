//
//  APIError.swift
//  Almaty2Go
//
//  Created by Alibek Baisholanov on 19.02.2026.
//


import Foundation

enum APIError: LocalizedError {
    case invalidURL
    case noData
    case decodingFailed(Error)
    case serverError(Int)
    case unknown(Error)

    var errorDescription: String? {
        switch self {
        case .invalidURL:               return "Invalid URL"
        case .noData:                   return "No data received"
        case .decodingFailed(let e):    return "Decoding failed: \(e.localizedDescription)"
        case .serverError(let code):    return "Server error: \(code)"
        case .unknown(let e):           return e.localizedDescription
        }
    }
}