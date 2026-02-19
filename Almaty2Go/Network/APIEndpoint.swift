//
//  APIEndpoint.swift
//  Almaty2Go
//
//  Created by Alibek Baisholanov on 19.02.2026.
//


import Foundation

enum APIEndpoint {
    case movies
    case concerts
    case theatre
    case standups
    case sessions

    var path: String {
        switch self {
        case .movies:   return "/movies/"
        case .concerts: return "/concerts/"
        case .theatre:  return "/theatre/"
        case .standups: return "/standups/"
        case .sessions: return "/sessions/"
        }
    }

    var url: URL {
        URL(string: APIConstants.baseURL + path)!
    }
}

enum APIConstants {
    static let baseURL = "http://localhost:8000" 
}
