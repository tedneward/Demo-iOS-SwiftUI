//
//  PhotosView.swift
//  SwiftUIKitchenSink
//
//  Created by Ted Neward on 12/2/26.
//

import SwiftUI
import PhotosUI

struct PhotosDemoView: View {
    @State private var selectedItem: PhotosPickerItem?
    @State private var selectedImage: Image?

    var body: some View {
        VStack(spacing: 24) {
            if let selectedImage {
                selectedImage
                    .resizable()
                    .scaledToFit()
                    .frame(maxHeight: 400)
                    .clipShape(
                        RoundedRectangle(
                            cornerRadius: 16
                        )
                    )
            } else {
                ContentUnavailableView(
                    "No Photo",
                    systemImage: "photo",
                    description: Text(
                        "Choose a photo from your library."
                    )
                )
            }

            PhotosPicker(
                "Choose Photo",
                selection: $selectedItem,
                matching: .images
            )
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .navigationTitle("Photos")
        .task(id: selectedItem) {
            guard let selectedItem else {
                return
            }

            guard let data =
                try? await selectedItem.loadTransferable(
                    type: Data.self
                )
            else {
                return
            }

            guard let uiImage =
                UIImage(data: data)
            else {
                return
            }

            selectedImage = Image(
                uiImage: uiImage
            )
        }
    }
}
