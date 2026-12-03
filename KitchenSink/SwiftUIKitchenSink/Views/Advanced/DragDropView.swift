//
//  DragDropView.swift
//  SwiftUIKitchenSink
//
//  Created by Ted Neward on 12/2/26.
//

import SwiftUI
import UniformTypeIdentifiers

struct DragDropDemoView: View {
    @State private var droppedItems: [String] = []

    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "arrow.down.doc")
                .font(.system(size: 70))

            Text("Drag something here")
                .font(.title)

            Text("The drop target accepts text.")
                .foregroundStyle(.secondary)

            Rectangle()
                .stroke(
                    .blue,
                    style: StrokeStyle(
                        lineWidth: 3,
                        dash: [10]
                    )
                )
                .frame(height: 200)
                .overlay {
                    Text("DROP HERE")
                        .font(.headline)
                }
                .dropDestination(
                    for: String.self
                ) { items, _ in
                    droppedItems.append(
                        contentsOf: items
                    )

                    return true
                }

            List(droppedItems, id: \.self) {
                Text($0)
            }
        }
        .padding()
        .navigationTitle("Drag & Drop")
    }
}
