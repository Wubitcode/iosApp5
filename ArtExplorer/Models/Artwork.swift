//
//  Artwork.swift
//  ArtExplorer
//
//  Purpose:
//  Defines API data models for artwork search results.
//

import Foundation

/// Represents one artwork returned from the Art Institute of Chicago API.
struct Artwork: Identifiable, Codable {

    /// Unique artwork ID.
    let id: Int

    /// Artwork title.
    let title: String

    /// Artist or creator name.
    let artistDisplay: String?

    /// Date or time period of the artwork.
    let dateDisplay: String?

    /// Artwork medium, such as oil, paper, sculpture, etc.
    let mediumDisplay: String?

    /// Department or collection category.
    let departmentTitle: String?

    /// Image identifier used to build the image URL.
    let imageId: String?

    enum CodingKeys: String, CodingKey {
        case id
        case title
        case artistDisplay = "artist_display"
        case dateDisplay = "date_display"
        case mediumDisplay = "medium_display"
        case departmentTitle = "department_title"
        case imageId = "image_id"
    }

    /// Builds the public artwork image URL when imageId exists.
    var imageURL: URL? {
        guard let imageId = imageId else { return nil }
        return URL(string: "https://www.artic.edu/iiif/2/\(imageId)/full/843,/0/default.jpg")
    }
}

/// Represents the top-level API search response.
struct SearchResponse: Codable {
    let data: [Artwork]
}

/// Represents the detailed artwork response returned by the API.
struct ArtworkDetailResponse: Codable {
    let data: Artwork
}
