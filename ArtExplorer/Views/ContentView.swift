//
//  ContentView.swift
//  ArtExplorer
//
//  Created by Wubit on 2026-06-18.
//
//  Purpose:
//  Main application screen for Art Explorer.
//  Allows users to search artworks from the
//  Art Institute of Chicago API and view results.
//
//  Theme:
//  - Background: Light Gold
//  - Title: Blue
//  - Search Button: Brown
//  - Text: Black
//

import SwiftUI

/// Main application view.
struct ContentView: View {

    /// ViewModel responsible for API requests,
    /// search operations, loading states,
    /// and artwork results.
    @StateObject private var viewModel = ArtworkViewModel()

    var body: some View {

        NavigationStack {

            ZStack {

                // MARK: - Museum Style Background

                Color(
                    red: 0.98,
                    green: 0.95,
                    blue: 0.88
                )
                .ignoresSafeArea()

                VStack(spacing: 15) {

                    // MARK: - App Header

                    Text("🎨 Art Explorer")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundStyle(.blue)

                    Text("Discover famous artworks and artists")
                        .font(.subheadline)
                        .foregroundStyle(.black.opacity(0.7))
                        .multilineTextAlignment(.center)
                        .padding(.bottom, 10)

                    // MARK: - Search Field

                    TextField(
                        "Search artwork...",
                        text: $viewModel.searchText
                    )
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal)

                    // MARK: - Search Button

                    Button("Search") {

                        Task {
                            await viewModel.search()
                        }
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.brown)

                    // MARK: - Loading State

                    if viewModel.isLoading {

                        ProgressView("Loading...")
                            .padding()
                            .foregroundStyle(.black)
                    }

                    // MARK: - Error Message

                    if let errorMessage = viewModel.errorMessage {

                        Text(errorMessage)
                            .foregroundStyle(.red)
                            .padding()
                    }

                    // MARK: - Empty State

                    if !viewModel.isLoading &&
                        viewModel.artworks.isEmpty &&
                        !viewModel.searchText.isEmpty {

                        Text("No artworks found.")
                            .foregroundStyle(.black)
                            .padding()
                    }

                    // MARK: - Search Results

                    List(viewModel.artworks) { artwork in

                        NavigationLink {

                            ArtworkDetailView(
                                artwork: artwork
                            )

                        } label: {

                            ArtworkRowView(
                                artwork: artwork
                            )
                        }
                    }

                    // Allows gold background to show through list.
                    .scrollContentBackground(.hidden)
                }
                .padding(.top)
            }
            .navigationTitle("Art Explorer")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    ContentView()
}
