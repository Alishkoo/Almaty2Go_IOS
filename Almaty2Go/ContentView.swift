//
//  ContentView.swift
//  Almaty2Go
//
//  Created by Alibek Baisholanov on 18.02.2026.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = ContentViewModel()

    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .leading, spacing: 16) {
                HeaderView(viewModel: HeaderViewModel())
                LocationView(viewModel: LocationViewModel())
                SearchBarView(viewModel: SearchViewModel())
                CategoriesScrollView(viewModel: CategoryViewModel())

                if viewModel.isLoading {
                    ProgressView()
                        .frame(maxWidth: .infinity)
                        .padding()
                } else {

                    if !viewModel.popularEvents.isEmpty {
                        sectionHeader(title: "Popular Concerts")

                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 16) {
                                ForEach(viewModel.popularEvents) { concert in
                                    PopularEventCardView(
                                        viewModel: PopularEventCardViewModel(event: concert)
                                    )
                                    .frame(width: UIScreen.main.bounds.width * 0.82)
                                }
                            }
                            .padding(.horizontal)
                            .padding(.bottom, 8)
                        }
                    }

                    // MARK: - Standups
                    if !viewModel.standups.isEmpty {
                        sectionHeader(title: "Standups")

                        VStack(spacing: 12) {
                            ForEach(viewModel.standups) { standup in
                                EventCardView(
                                    viewModel: EventCardViewModel(event: standup)
                                )
                            }
                        }
                        .padding(.horizontal)
                    }
                }

                if let error = viewModel.errorMessage {
                    Text(error)
                        .font(.caption)
                        .foregroundColor(.red)
                        .padding(.horizontal)
                }
            }
            .padding(.vertical)
        }
        .background(Color(.systemGroupedBackground))
        .task {
            await viewModel.loadAll()
        }
    }
}

// MARK: - Helpers

private extension ContentView {
    func sectionHeader(title: String) -> some View {
        HStack {
            Text(title)
                .font(.title3.bold())
                .foregroundColor(.primary)
            Spacer()
            Button("See all") {}
                .font(.subheadline)
                .foregroundColor(.orange)
        }
        .padding(.horizontal)
    }
}

#Preview {
    ContentView()
}
