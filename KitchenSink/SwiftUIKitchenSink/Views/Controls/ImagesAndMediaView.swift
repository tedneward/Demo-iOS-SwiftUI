//
//  ImagesAndMediaView.swift
//  SwiftUIKitchenSink
//
//  Created by Ted Neward on 12/2/26.
//

import SwiftUI

struct ImagesAndMediaView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                Image(systemName: "swift")
                    .font(.system(size: 100))
                    .symbolRenderingMode(.multicolor)

                Image(
                    systemName: "heart.fill"
                )
                .font(.system(size: 80))
                .foregroundStyle(.red)

                AsyncImage(
                    url: URL(
                        string: "https://picsum.photos/400"
                    )
                ) { phase in
                    switch phase {
                    case .empty:
                        ProgressView()

                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFit()

                    case .failure:
                        ContentUnavailableView(
                            "Unable to Load Image",
                            systemImage: "photo"
                        )

                    @unknown default:
                        EmptyView()
                    }
                }
                .frame(height: 250)
                .clipShape(
                    RoundedRectangle(
                        cornerRadius: 16
                    )
                )

                Image(
                    systemName: "photo.artframe"
                )
                .font(.largeTitle)
            }
            .padding()
        }
        .navigationTitle("Images & Media")
    }
}
