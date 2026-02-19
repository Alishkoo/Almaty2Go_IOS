//
//  CategoryViewModel.swift
//  Almaty2Go
//
//  Created by Alibek Baisholanov on 18.02.2026.
//


import Combine
import SwiftUI

class CategoryViewModel: ObservableObject {
    @Published var categories: [Category] = [
        Category(name: "All Events", iconName: "square.grid.2x2.fill"),
        Category(name: "Concerts", iconName: "music.note"),
        Category(name: "Cinema", iconName: "film"),
        Category(name: "Theater", iconName: "theatermasks.fill")
    ]
    
    @Published var selectedCategoryID: UUID?
    
    func selectCategory(_ category: Category) {
        selectedCategoryID = category.id
    }
}
