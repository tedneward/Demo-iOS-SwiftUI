//
//  MapView.swift
//  SwiftUIKitchenSink
//
//  Created by Ted Neward on 12/2/26.
//

import SwiftUI
import MapKit

struct MapDemoView: View {
    @State private var position =
        MapCameraPosition.region(
            MKCoordinateRegion(
                center: CLLocationCoordinate2D(
                    latitude: 47.6769,
                    longitude: -122.2060
                ),
                span: MKCoordinateSpan(
                    latitudeDelta: 0.1,
                    longitudeDelta: 0.1
                )
            )
        )

    var body: some View {
        Map(position: $position) {
            Marker(
                "I live roughly here",
                coordinate: CLLocationCoordinate2D(
                    latitude: 47.6731,
                    longitude: -122.1222
                )
            )

            Marker(
                "You are here",
                coordinate: CLLocationCoordinate2D(
                    latitude: 47.6550,
                    longitude: -122.3080
                )
            )
        }
        .mapStyle(.standard)
        .navigationTitle("Map")
    }
}
