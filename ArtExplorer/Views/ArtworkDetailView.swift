//
//  ArtworkDetailView.swift
//  ArtExplorer
//
//  Purpose:
//  Displays detailed information about a selected artwork,
//  including image, artist, date, medium, and department.
//

import SwiftUI

/// Detail screen for a selected artwork.
struct ArtworkDetailView: View {

    /// Artwork selected from the search results list.
    let artwork: Artwork

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {

                // Displays the artwork image if an image URL is available.
                if let imageURL = artwork.imageURL {
                    AsyncImage(url: imageURL) { phase in
                        switch phase {
                        case .empty:
                            ProgressView("Loading image...")
                                .frame(maxWidth: .infinity)
                                .padding()

                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFit()
                                .cornerRadius(12)

                        case .failure:
                            placeholderImage

                        @unknown default:
                            placeholderImage
                        }
                    }
                } else {
                    placeholderImage
                }

                // Artwork title.
                Text(artwork.title)
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Divider()

                DetailRow(title: "Artist", value: artwork.artistDisplay ?? "Unknown")
                DetailRow(title: "Date", value: artwork.dateDisplay ?? "Not available")
                DetailRow(title: "Medium", value: artwork.mediumDisplay ?? "Not available")
                DetailRow(title: "Department", value: artwork.departmentTitle ?? "Not available")
                DetailRow(title: "Artwork ID", value: "\(artwork.id)")
            }
            .padding()
        }
        .navigationTitle("Artwork Details")
        .navigationBarTitleDisplayMode(.inline)
    }

    /// Placeholder shown when an artwork image is unavailable.
    private var placeholderImage: some View {
        RoundedRectangle(cornerRadius: 12)
            .fill(Color.gray.opacity(0.2))
            .frame(height: 220)
            .overlay(
                Text("No image available")
                    .foregroundStyle(.secondary)
            )
    }
}

/// Reusable row for displaying artwork metadata.
struct DetailRow: View {

    let title: String
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.headline)

            Text(value)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    ArtworkDetailView(
        artwork: Artwork(
            id: 1,
            title: "Sample Artwork",
            artistDisplay: "Sample Artist",
            dateDisplay: "1900",
            mediumDisplay: "Oil on canvas",
            departmentTitle: "Painting and Sculpture",
            imageId: nil
        )
    )
}
