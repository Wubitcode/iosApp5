//
//  ArtworkViewModel.swift
//  ArtExplorer
//
//  Created by Wubit on 2026-06-18.
//
//  Purpose:
//  Acts as the bridge between the SwiftUI user interface
//  and the MuseumAPIService networking layer.
//

import SwiftUI
import Combine

/// Main ViewModel responsible for artwork search operations.
@MainActor
final class ArtworkViewModel: ObservableObject {

    /// User-entered search text.
    @Published var searchText: String = ""

    /// Collection of artworks returned from the API.
    @Published var artworks: [Artwork] = []

    /// Controls display of loading indicators.
    @Published var isLoading: Bool = false

    /// Stores user-friendly error messages.
    @Published var errorMessage: String?

    /// Performs an artwork search using the API service.
    func search() async {

        // Validate user input before making the API request.
        guard !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            errorMessage = "Please enter a search term."
            return
        }

        // Begin loading state.
        isLoading = true
        errorMessage = nil

        do {
            // Request artwork data from the API service.
            artworks = try await MuseumAPIService.shared.searchArtworks(query: searchText)
        } catch {
            // Display a user-friendly error message if the request fails.
            errorMessage = "Unable to retrieve artwork information."

            // Print detailed error information for debugging.
            print("API Error: \(error)")
        }

        // End loading state.
        isLoading = false
    }
}
