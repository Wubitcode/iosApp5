//
//  ArtworkRowView.swift
//  ArtExplorer
//
//  Created by Wubit on 2026-06-18.
//
//  Purpose:
//  Displays a short summary of one artwork inside the search results list.
//

import SwiftUI

/// A reusable row view used to display artwork information in a list.
struct ArtworkRowView: View {

    /// Artwork object passed from the search results.
    let artwork: Artwork

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {

            // Displays the artwork title.
            Text(artwork.title)
                .font(.headline)

            // Displays the artist name if available.
            Text(artwork.artistDisplay ?? "Unknown Artist")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            // Displays the artwork date if available.
            if let dateDisplay = artwork.dateDisplay {
                Text(dateDisplay)
                    .font(.caption)
                    .foregroundStyle(.blue)
            }
        }
        .padding(.vertical, 6)
    }
}

#Preview {
    ArtworkRowView(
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
