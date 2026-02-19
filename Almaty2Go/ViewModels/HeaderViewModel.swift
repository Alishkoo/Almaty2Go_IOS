//
//  HeaderViewModel.swift
//  Almaty2Go
//
//  Created by Alibek Baisholanov on 18.02.2026.
//


import SwiftUI
import Combine

class HeaderViewModel: ObservableObject {
    @Published var user: User
    
    init(user: User = User(name: "Baisholanov Alibek", avatarURL: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTvejP6MWYUXl_ZAr38Z1KaM1JmMyBi0ky0JA&s")) {
        self.user = user
    }
}
