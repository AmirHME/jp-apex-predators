//
//  Predators.swift
//  JPApexPredators
//
//  Created by amir on 2/2/1405 AP.
//
import Foundation

/// Manages apex predator data: decoding from JSON, filtering, sorting, and searching.
class Predators {
    /// Full list of decoded predators from the bundled JSON file.
    var allApexPredators: [ApexPredator] = []
    /// The working list that gets filtered/sorted/searched and displayed in the UI.
    var apexPredators: [ApexPredator] = []

    init() {
        decodeApexPredatorData()
    }

    /// Decodes the bundled JSON file into the in-memory models.
    func decodeApexPredatorData() {
        if let url = Bundle.main.url(forResource: "jpapexpredators", withExtension: "json") {
            do {
                let data = try Data(contentsOf: url)
                let decoder = JSONDecoder()
                decoder.keyDecodingStrategy = .convertFromSnakeCase
                allApexPredators = try decoder.decode([ApexPredator].self, from: data)
                apexPredators = allApexPredators
            } catch {
                print("Error decoding JSON data: \(error)")
            }
        }
    }

    /// Returns predators matching the given search term (case-insensitive). If empty, returns the current working list.
    /// - Parameter searchTerm: The text to search for within predator names.
    /// - Returns: A filtered list of predators.
    func search(for searchTerm: String) -> [ApexPredator] {
        if searchTerm.isEmpty {
            return apexPredators
        } else {
            return apexPredators.filter { predator in
                predator.name.localizedCaseInsensitiveContains(searchTerm)
            }
        }
    }

    /// Sorts the working list either alphabetically by name or by id.
    /// - Parameter alphabetical: If true, sorts by name; otherwise sorts by id.
    func sort(by alphabetical: Bool) {
        apexPredators.sort { predator1, predator2 in
            if alphabetical {
                predator1.name < predator2.name
            } else {
                predator1.id < predator2.id
            }
        }
    }

    /// Applies a type filter to the full list and stores the result in the working list.
    /// - Parameter type: The predator type to filter by. Use `.all` to clear the filter.
    func filter(by type: APType) {
        if type == .all {
            apexPredators = allApexPredators
        } else {
            apexPredators = allApexPredators.filter { predator in
                predator.type == type
            }
        }
    }
}
