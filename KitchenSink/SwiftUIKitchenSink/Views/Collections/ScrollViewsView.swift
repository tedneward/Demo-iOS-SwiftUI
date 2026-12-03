//
//  ScrollViewsView.swift
//  SwiftUIKitchenSink
//
//  Created by Ted Neward on 12/2/26.
//

import SwiftUI

struct ScrollViewsView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                Text("Vertical ScrollView")
                    .font(.title)

                ScrollView(.horizontal) {
                    LazyHStack(spacing: 16) {
                        ForEach(
                            1...20,
                            id: \.self
                        ) { number in
                            RoundedRectangle(
                                cornerRadius: 16
                            )
                            .fill(.blue.opacity(0.2))
                            .frame(
                                width: 150,
                                height: 150
                            )
                            .overlay {
                                Text("\(number)")
                                    .font(.largeTitle)
                            }
                        }
                    }
                }

                ForEach(
                    1...20,
                    id: \.self
                ) { number in
                    Text("Vertical item \(number)")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(.thinMaterial)
                        .clipShape(
                            RoundedRectangle(
                                cornerRadius: 8
                            )
                        )
                }
            }
            .padding()
        }
        .navigationTitle("Scroll Views")
    }
}
