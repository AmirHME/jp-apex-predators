//
//  PredatorDetails.swift
//  JPApexPredators
//
//  Created by amir on 2/10/1405 AP.
//
import SwiftUI
import MapKit

/// Details screen for a selected apex predator, including imagery, map location, movies, and notable scenes.
struct PredatorDetails: View {
    let predator: ApexPredator

    @State var position: MapCameraPosition
    @Namespace var namespace

    var body: some View {
        GeometryReader { geo in
            ScrollView {
                ZStack(alignment: .bottomTrailing) {
                    // Background image based on predator type
                    Image(predator.type.rawValue)
                        .resizable()
                        .scaledToFit()
                        .overlay {
                            LinearGradient(
                                stops: [
                                    .init(color: .clear, location: 0.8),
                                    .init(color: .black, location: 1)
                                ],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        }

                    // Predator hero image
                    Image(predator.image)
                        .resizable()
                        .scaledToFit()
                        .frame(
                            width: geo.size.width / 1.5,
                            height: geo.size.height / 3.7
                        )
                        .scaleEffect(x: -1)
                        .offset(y: 20)
                        .shadow(color: .black, radius: 7)
                }

                VStack(alignment: .leading) {
                    // Predator name
                    Text(predator.name)
                        .font(.largeTitle)

                    // Current location map (tappable to open the full map)
                    NavigationLink {
                        PredatorMap(
                            position: .camera(
                                MapCamera(
                                    centerCoordinate: predator.location,
                                    distance: 3000,
                                    heading: 250,
                                    pitch: 80
                                )
                            )
                        )
                        .navigationTransition(.zoom(sourceID: 1, in: namespace))
                    } label: {
                        Map(position: $position) {
                            Annotation(predator.name, coordinate: predator.location) {
                                Image(systemName: "mapin.and.ellipse")
                                    .font(.largeTitle)
                                    .imageScale(.large)
                                    .symbolEffect(.pulse)
                            }
                            .annotationTitles(.hidden)
                        }
                        .frame(height: 125)
                        .clipShape(.rect(cornerRadius: 15))
                        .overlay(alignment: .trailing) {
                            Image(systemName: "greaterthan")
                                .imageScale(.large)
                                .font(.title3)
                                .padding(.trailing, 5)
                        }
                        .overlay(alignment: .topLeading) {
                            Text("Current Location")
                                .padding([.leading, .bottom], 5)
                                .padding(.trailing, 8)
                                .background(.black.opacity(0.33))
                                .clipShape(.rect(bottomTrailingRadius: 15))
                        }
                        .clipShape(.rect(topLeadingRadius: 15))
                    }
                    .matchedTransitionSource(id: 1, in: namespace)

                    // Movies the predator appears in
                    Text("Appears In:")
                        .font(.title3)
                        .padding(.top)

                    ForEach(predator.movies, id: \.self) { movie in
                        Text("•" + movie)
                            .font(.subheadline)
                    }

                    // Notable scenes
                    Text("Movie Moments")
                        .font(.title)
                        .padding(.top, 15)

                    ForEach(predator.movieScenes) { scene in
                        Text(scene.movie)
                            .font(.title2)
                            .padding(.vertical, 1)

                        Text(scene.sceneDescription)
                            .padding(.bottom, 15)
                    }

                    // External link for more information
                    Text("Read More:")
                        .font(.caption)

                    Link(predator.link, destination: URL(string: predator.link)!)
                        .font(.caption)
                        .foregroundStyle(.blue)
                }
                .padding()
                .frame(width: geo.size.width, alignment: .leading)
            }
            .ignoresSafeArea()
        }
    }
}

#Preview {
    let predator = Predators().apexPredators[2]
    NavigationStack {
        PredatorDetails(
            predator: predator,
            position: .camera(
                MapCamera(
                    centerCoordinate: predator.location,
                    distance: 3000
                )
            )
        )
        .preferredColorScheme(.dark)
    }
}
