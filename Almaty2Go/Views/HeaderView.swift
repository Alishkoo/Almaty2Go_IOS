//
//  HeaderView.swift
//  Almaty2Go
//
//  Created by Alibek Baisholanov on 18.02.2026.
//


import SwiftUI

struct HeaderView: View {
    @ObservedObject var viewModel: HeaderViewModel
    
    var body: some View {
        HStack {
            HStack(spacing: 12) {
                AsyncImage(url: URL(string: viewModel.user.avatarURL)) { image in
                    image
                        .resizable()
                        .scaledToFill()
                } placeholder: {
                    Color.gray.opacity(0.3)
                }
                .frame(width: 40, height: 40)
                .clipShape(Circle())
                .overlay(Circle().stroke(Color.gray.opacity(0.3), lineWidth: 1))
                
                VStack(alignment: .leading, spacing: 2) {
                    Text("Welcome back,")
                        .font(.caption)
                        .foregroundColor(.gray)
                    Text(viewModel.user.name)
                        .font(.headline)
                        .bold()
                }
            }
            
            Spacer()
            
            ZStack(alignment: .topTrailing) {
                Button(action: {
                    print("Notifications tapped")
                }) {
                    Image(systemName: "bell")
                        .foregroundColor(.gray)
                        .frame(width: 40, height: 40)
                        .background(Color.white)
                        .clipShape(Circle())
                        .shadow(color: Color.black.opacity(0.1), radius: 3, x: 0, y: 2)
                }
                
                Circle()
                    .fill(Color.red)
                    .frame(width: 8, height: 8)
                    .offset(x: 4, y: -4)
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
        .background(Color.white)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}
