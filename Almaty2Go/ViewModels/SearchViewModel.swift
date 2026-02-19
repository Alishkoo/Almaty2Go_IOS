//
//  SearchViewModel.swift
//  Almaty2Go
//
//  Created by Alibek Baisholanov on 18.02.2026.
//


import SwiftUI
import Combine

class SearchViewModel: ObservableObject {
    @Published var search = SearchModel()
}