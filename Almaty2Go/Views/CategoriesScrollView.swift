//
//  CategoriesScrollView.swift
//  Almaty2Go
//
//  Created by Alibek Baisholanov on 18.02.2026.
//

import SwiftUI
import Combine


struct CategoriesScrollView: View {
    @ObservedObject var viewModel: CategoryViewModel
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(viewModel.categories) { category in
                    Button(action: {
                        viewModel.selectCategory(category)
                    }) {
                        HStack(spacing: 6) {
                            Image(systemName: category.iconName)
                                .font(.system(size: 14))
                            Text(category.name)
                                .font(.subheadline)
                                .fontWeight(.medium)
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(
                            viewModel.selectedCategoryID == category.id
                                ? Color.black
                                : Color.white
                        )
                        .foregroundColor(
                            viewModel.selectedCategoryID == category.id
                                ? Color.white
                                : Color.gray
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(
                                    viewModel.selectedCategoryID == category.id
                                        ? Color.black
                                        : Color.gray.opacity(0.3),
                                    lineWidth: 1
                                )
                        )
                        .cornerRadius(20)
                        .shadow(color: viewModel.selectedCategoryID == category.id ? Color.black.opacity(0.2) : Color.clear, radius: 2, x: 0, y: 2)
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 8)
        }
    }
}
