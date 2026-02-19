//
//  CompactEventCardView.swift
//  Almaty2Go
//
//  Created by Alibek Baisholanov on 19.02.2026.
//


import SwiftUI


struct EventCardView: View {
    @StateObject var viewModel: EventCardViewModel

    var body: some View {
        HStack(spacing: 12) {
            thumbnailImage
            eventInfo
        }
        .padding(12)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.07), radius: 8, x: 0, y: 2)
    }
}



private extension EventCardView {

    var thumbnailImage: some View {
        ZStack(alignment: .topTrailing) {
            AsyncImage(url: URL(string: viewModel.imageURL)) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                Color.gray.opacity(0.2)
            }
            .frame(width: 96, height: 96)
            .clipShape(RoundedRectangle(cornerRadius: 14))

            if let age = viewModel.ageRestriction {
                AgeBadgeView(label: age)
                    .padding(4)
            }
        }
        .frame(width: 96, height: 96)
    }

    var eventInfo: some View {
        VStack(alignment: .leading, spacing: 0) {
            VStack(alignment: .leading, spacing: 2) {
                Text(viewModel.title)
                    .font(.subheadline.bold())
                    .foregroundColor(.primary)
                    .lineLimit(2)

                Text(viewModel.description)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(1)
            }

            Spacer(minLength: 8)

      
            HStack(alignment: .bottom) {
                VStack(alignment: .leading, spacing: 1) {
                    Text(viewModel.dateText)
                        .font(.caption.weight(.semibold))
                        .foregroundColor(.orange)

                    Text(viewModel.subtitleText)
                        .font(.system(size: 10))
                        .foregroundColor(.secondary)
                }

                Spacer()

                BuyButtonView(label: viewModel.buyButtonText) {
                    viewModel.buyTapped()
                }
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: 96)
    }
}


struct AgeBadgeView: View {
    let label: String

    var body: some View {
        Text(label)
            .font(.system(size: 10, weight: .bold))
            .foregroundColor(.primary)
            .padding(.horizontal, 5)
            .padding(.vertical, 2)
            .background(.white.opacity(0.9))
            .clipShape(RoundedRectangle(cornerRadius: 5))
    }
}



struct BuyButtonView: View {
    let label: String
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            Text(label)
                .font(.caption.bold())
                .foregroundColor(.primary)
                .padding(.horizontal, 12)
                .padding(.vertical, 7)
                .background(Color(.systemGray6))
                .clipShape(RoundedRectangle(cornerRadius: 10))
        }
    }
}


