//
//  ApexPredator.swift
//  JPApexPredators
//
//  Created by amir on 2/2/1405 AP.
//
import SwiftUI
import MapKit

/// Model representing an apex predator and its related metadata.
struct ApexPredator: Decodable, Identifiable {
    let id: Int
    let name: String
    let type: APType
    let latitude: Double
    let longitude: Double
    let movies: [String]
    let movieScenes: [MovieScene]
    let link: String

    /// Image asset name derived from the predator's name.
    var image: String {
        name.lowercased().replacingOccurrences(of: " ", with: "")
    }

    /// Convenience coordinate for MapKit.
    var location: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }

    /// A specific scene appearance for the predator within a movie.
    struct MovieScene: Decodable, Identifiable {
        let id: Int
        let movie: String
        let sceneDescription: String
    }
}

/// Supported predator types and their associated UI helpers.
enum APType: String, Decodable, CaseIterable, Identifiable {
    case all
    case land
    case air
    case sea

    var id: APType { self }

    /// Background color used for type badges.
    var background: Color {
        switch self {
        case .land:
            .brown
        case .air:
            .teal
        case .sea:
            .blue
        case .all:
            .black
        }
    }

    /// SF Symbol name associated with each type.
    var icon: String {
        switch self {
        case .all:
            "square.stack.3d.up.fill"
        case .land:
            "leaf.fill"
        case .air:
            "wind"
        case .sea:
            "drop.fill"
        }
    }
}
