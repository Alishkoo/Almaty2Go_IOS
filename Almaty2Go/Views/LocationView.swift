//
//  LocationView.swift
//  Almaty2Go
//
//  Created by Alibek Baisholanov on 18.02.2026.
//


import SwiftUI

struct LocationView: View {
    @ObservedObject var viewModel: LocationViewModel
    
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: "location.fill")
                .foregroundColor(.blue)
                .font(.system(size: 16))
            
            Text("\(viewModel.location.city), \(viewModel.location.country)")
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(.gray)
            
            Image(systemName: "chevron.down")
                .font(.system(size: 12))
                .foregroundColor(.gray)
                .padding(.leading, 2)
            
            Spacer()
        }
        .padding(.horizontal, 20)
    }
}
