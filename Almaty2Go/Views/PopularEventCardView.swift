

import SwiftUI

// MARK: - EventCardView

struct PopularEventCardView: View {
    @StateObject var viewModel: PopularEventCardViewModel

    var body: some View {
        ZStack(alignment: .bottom) {
            eventImage
            gradientOverlay
            bottomContent
            topOverlay
        }
        .frame(height: 380)
        .clipShape(RoundedRectangle(cornerRadius: 24))  
        .shadow(color: .black.opacity(0.25), radius: 12, x: 0, y: 6)
    }
}

// MARK: - Subviews

private extension PopularEventCardView {

    var eventImage: some View {
        AsyncImage(url: URL(string: viewModel.event.imageURL)) { image in
            image
                .resizable()
                .scaledToFill()
        } placeholder: {
            Color.gray.opacity(0.3)
        }
        .frame(width: UIScreen.main.bounds.width * 0.82, height: 380) 
    }

    var gradientOverlay: some View {
        LinearGradient(
            stops: [
                .init(color: .clear, location: 0),
                .init(color: .black.opacity(0.5), location: 0.45),
                .init(color: .black.opacity(0.92), location: 1)
            ],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    var bottomContent: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(viewModel.event.title)
                .font(.title2.bold())
                .foregroundColor(.white)

            locationDateRow

            Divider().background(Color.white.opacity(0.15))

            attendeesAndPrice
        }
        .padding(20)
    }

    var locationDateRow: some View {
        HStack(spacing: 6) {
            Image(systemName: "mappin.and.ellipse")
                .foregroundColor(.orange)
            Text(viewModel.event.location)

            Circle()
                .fill(Color.gray)
                .frame(width: 3, height: 3)

            Image(systemName: "calendar")
            Text(viewModel.event.date)
        }
        .font(.caption)
        .foregroundColor(.white.opacity(0.7))
    }

    var attendeesAndPrice: some View {
        HStack {
            attendeesStack
            Spacer()
            priceLabel
        }
    }

    var attendeesStack: some View {
        HStack(spacing: 0) {
            HStack(spacing: -10) {
                ForEach(0..<3, id: \.self) { _ in
                    Circle()
                        .fill(Color.white.opacity(0.4))
                        .frame(width: 28, height: 28)
                        .overlay(Circle().stroke(Color.black, lineWidth: 2))
                }
            }
            Text(viewModel.event.joinedCount)
                .font(.caption)
                .foregroundColor(.white.opacity(0.75))
                .padding(.leading, 14)
        }
    }

    var priceLabel: some View {
        VStack(alignment: .trailing, spacing: 0) {
            Text("Starts from")
                .font(.caption2)
                .foregroundColor(.white.opacity(0.5))
            Text("₸\(viewModel.event.priceFrom)")
                .font(.title2.bold())
                .foregroundColor(.white)
        }
    }

    var topOverlay: some View {
        VStack {
            HStack {
                if viewModel.event.isPopular {
                    PopularBadgeView()
                }
                Spacer()
                FavoriteButtonView(isFavorite: viewModel.event.isFavorite) {
                    viewModel.toggleFavorite()
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 16)
            Spacer()
        }
    }
}

// MARK: - PopularBadgeView

struct PopularBadgeView: View {
    var body: some View {
        HStack(spacing: 5) {
            Image(systemName: "flame.fill")
                .foregroundColor(.orange)
                .font(.caption)
            Text("Popular")
                .font(.caption.bold())
                .foregroundColor(.black)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 7)
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(.white.opacity(0.92))
                .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
        )
    }
}

// MARK: - FavoriteButtonView

struct FavoriteButtonView: View {
    let isFavorite: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            Image(systemName: isFavorite ? "heart.fill" : "heart")
                .foregroundColor(isFavorite ? .red : .white)
                .frame(width: 36, height: 36)
                .background(isFavorite ? Color.white : Color.white.opacity(0.2))
                .clipShape(Circle())
                .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isFavorite)
        }
    }
}

// MARK: - Preview

#Preview {
    PopularEventCardView(viewModel: PopularEventCardViewModel(event: .sample))
        .padding()
}
