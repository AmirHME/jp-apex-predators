//
//  PredatorMap.swift
//  JPApexPredators
//
//  Created by amir on 2/11/1405 AP.
//

import SwiftUI
import MapKit

/// A map view that shows all predators as annotations and supports toggling satellite imagery.
struct PredatorMap: View {
    @State private var satellite = false
    let predators = Predators()
    @State var position: MapCameraPosition

    var body: some View {
        // Map with annotations for each predator
        Map(position: $position) {
            ForEach(predators.apexPredators) { predator in
                Annotation(predator.name, coordinate: predator.location) {
                    Image(predator.image)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 100)
                        .shadow(color: .white, radius: 3)
                        .scaleEffect(x: -1)
                }
            }
        }
        // Toggle between standard and satellite map styles
        .mapStyle(satellite ? .imagery(elevation: .realistic) : .standard(elevation: .realistic))
        // Floating button to switch map style
        .overlay(alignment: .bottomTrailing) {
            Button(action: { satellite.toggle() }) {
                Image(systemName: satellite ? "globe.americas.fill" : "globe.americas")
            }
            .imageScale(.large)
            .font(.largeTitle)
            .padding(3)
            .background(.ultraThinMaterial)
            .clipShape(.rect(cornerRadius: 7))
            .shadow(radius: 3)
            .padding()
        }
    }
}

#Preview {
    PredatorMap(
        position: .camera(
            MapCamera(
                centerCoordinate: Predators().apexPredators[2].location,
                distance: 3000,
                heading: 250,
                pitch: 80
            )
        )
    )
    .preferredColorScheme(.dark)
}
