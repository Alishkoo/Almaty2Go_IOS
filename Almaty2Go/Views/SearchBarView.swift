//
//  SearchBarView.swift
//  Almaty2Go
//
//  Created by Alibek Baisholanov on 18.02.2026.
//


import SwiftUI

struct SearchBarView: View {
    @ObservedObject var viewModel: SearchViewModel
    
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.gray)
                .padding(.leading, 12)
            
            TextField("Search events, cinema, concerts...", text: $viewModel.search.query)
                .font(.subheadline)
                .foregroundColor(.black)
                .padding(.vertical, 10)
                .padding(.leading, 4)
            

            Button(action: {
                // фильтрацию на будущее
            }) {
                Image(systemName: "slider.horizontal.3")
                    .foregroundColor(.gray)
                    .padding(8)
                    .background(Color.white)
                    .cornerRadius(8)
                    .shadow(color: Color.black.opacity(0.1), radius: 2, x: 0, y: 2)
            }
            .padding(.trailing, 4)
        }
        .background(Color.gray.opacity(0.2))
        .cornerRadius(12)
        .padding(.horizontal, 20)
    }
}
