//
//  ContentView.swift
//  JPApexPredators
//
//  Created by amir on 2/2/1405 AP.
//
import SwiftUI
import MapKit

/// The main view that displays the list of apex predators with search, filter, and sort controls.
struct ContentView: View {
    // Data source: responsible for decoding, filtering, sorting, and searching predators
    let predators = Predators()

    // UI state (kept private for better encapsulation)
    @State private var searchText = ""              // Current search text
    @State private var alphabetical = false          // Sort mode: alphabetical (true) or by id (false)
    @State private var currentSelection = APType.all // Current type filter

    /// Computed list after applying filter, sort, and search — evaluated on demand
    var filteredDinous: [ApexPredator] {
        // Apply type filter
        predators.filter(by: currentSelection)
        // Apply sort based on the selected mode
        predators.sort(by: alphabetical)
        // Apply search on the result
        return predators.search(for: searchText)
    }

    var body: some View {
        // Top-level navigation container
        NavigationStack {
            // List of filtered/sorted/searched predators
            List(filteredDinous) { predator in
                // Navigate to the details screen for the selected predator
                NavigationLink {
                    PredatorDetails(
                        predator: predator,
                        position: .camera(
                            MapCamera(
                                centerCoordinate: predator.location,
                                distance: 3000
                            )
                        )
                    )
                } label: {
                    HStack {
                        // Predator image
                        Image(predator.image)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 100, height: 100)
                            .shadow(color: .white, radius: 1)

                        // Textual information: name and type badge
                        VStack(alignment: .leading) {
                            // Name
                            Text(predator.name)
                                .fontWeight(.bold)

                            // Type badge
                            Text(predator.type.rawValue.capitalized)
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .padding(.horizontal, 13)
                                .padding(.vertical, 5)
                                .background(predator.type.background)
                                .clipShape(.capsule)
                        }
                    }
                }
            }
            // Screen title
            .navigationTitle("Apex Predators")
            // Search bar bound to search text
            .searchable(text: $searchText)
            // Disable autocorrection for search input
            .autocorrectionDisabled()
            // Animate list updates when the search text changes
            .animation(.default, value: searchText)
            // Toolbar with sort and filter controls
            .toolbar {
                // Toggle sort mode (alphabetical vs id)
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        alphabetical.toggle()
                    } label: {
                        Image(systemName: alphabetical ? "film" : "textformat")
                            .symbolEffect(.bounce, value: alphabetical)
                    }
                }

                // Filter menu by predator type
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        Picker("Filter", selection: $currentSelection.animation()) {
                            ForEach(APType.allCases) { type in
                                Label(type.rawValue.capitalized, systemImage: type.icon)
                            }
                        }
                    } label: {
                        Image(systemName: "slider.horizontal.3")
                    }
                }
            }
        }
        // Force dark appearance for the entire screen
        .preferredColorScheme(.dark)
    }
}

#Preview {
    ContentView()
}
