//
//  LocationViewModel.swift
//  Almaty2Go
//
//  Created by Alibek Baisholanov on 18.02.2026.
//


import SwiftUI
import Combine

class LocationViewModel: ObservableObject {
    @Published var location: Location
    
    init(location: Location = Location(city: "Almaty", country: "Kazakhstan")) {
        self.location = location
    }
}