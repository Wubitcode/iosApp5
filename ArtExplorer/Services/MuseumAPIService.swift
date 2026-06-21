//
//  MuseumAPIService.swift
//  ArtExplorer
//
//  Created by Wubit on 2026-06-18.
//
//  Purpose:
//  Handles communication with the Art Institute of Chicago API.
//  Performs artwork searches and retrieves detailed artwork
//  information including artist, date, department, medium,
//  and image identifiers used to display artwork images.
//

import Foundation

/// Service responsible for all artwork-related API requests.
///
/// This class follows the Singleton design pattern to provide
/// a single shared instance throughout the application.
final class MuseumAPIService {

    /// Shared singleton instance.
    static let shared = MuseumAPIService()

    /// Prevents external creation of service instances.
    private init() {}

    /// Searches the Art Institute of Chicago API for artworks.
    ///
    /// The search endpoint returns a lightweight list of artwork IDs.
    /// A second request is performed for each artwork to retrieve
    /// detailed information including image identifiers.
    ///
    /// - Parameter query:
    ///   User-entered search text.
    ///
    /// - Returns:
    ///   A collection of fully populated Artwork objects.
    ///
    /// - Throws:
    ///   Network or decoding errors.
    func searchArtworks(query: String) async throws -> [Artwork] {

        // Create URL components for the search endpoint.
        var components = URLComponents(
            string: "https://api.artic.edu/api/v1/artworks/search"
        )

        // Configure search parameters.
        components?.queryItems = [

            // Search keyword entered by the user.
            URLQueryItem(
                name: "q",
                value: query
            ),

            // Maximum number of records to retrieve.
            URLQueryItem(
                name: "limit",
                value: "10"
            ),

            // Request only essential fields for initial search.
            URLQueryItem(
                name: "fields",
                value: "id,title"
            )
        ]

        // Validate URL creation.
        guard let url = components?.url else {
            return []
        }

        // Execute search request.
        let (data, _) = try await URLSession.shared.data(from: url)

        // Decode search response.
        let searchResponse = try JSONDecoder().decode(
            SearchResponse.self,
            from: data
        )

        // Collection used to store detailed artwork results.
        var detailedArtworks: [Artwork] = []

        // Retrieve complete artwork information for each result.
        for artwork in searchResponse.data {

            if let detailArtwork = try? await fetchArtworkDetail(
                id: artwork.id
            ) {

                // Only include artworks that contain images.
                if detailArtwork.imageId != nil {
                    detailedArtworks.append(detailArtwork)
                }
            }
        }

        // Return fully populated artwork collection.
        return detailedArtworks
    }

    /// Retrieves detailed information for a specific artwork.
    ///
    /// This endpoint returns artist information, artwork dates,
    /// department information, medium information, and image IDs.
    ///
    /// - Parameter id:
    ///   Artwork identifier returned by the search endpoint.
    ///
    /// - Returns:
    ///   A fully populated Artwork object.
    ///
    /// - Throws:
    ///   Network or decoding errors.
    private func fetchArtworkDetail(id: Int) async throws -> Artwork {

        // Construct artwork detail endpoint URL.
        let urlString =
        "https://api.artic.edu/api/v1/artworks/\(id)?fields=id,title,artist_display,date_display,medium_display,department_title,image_id"

        // Validate URL creation.
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }

        // Execute detail request.
        let (data, _) = try await URLSession.shared.data(from: url)

        // Decode detailed artwork response.
        let response = try JSONDecoder().decode(
            ArtworkDetailResponse.self,
            from: data
        )

        // Return artwork data.
        return response.data
    }
}
