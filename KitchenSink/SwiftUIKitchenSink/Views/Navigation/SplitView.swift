//
//  SplitView.swift
//  SwiftUIKitchenSink
//
//  Created by Ted Neward on 12/2/26.
//

import SwiftUI

struct SplitViewDemo: View {
    @State private var selected = "First"

    let items = [
        "First",
        "Second",
        "Third",
        "Fourth"
    ]

    var body: some View {
        NavigationSplitView {
            // Use a simple List without the unavailable `selection:` initializer.
            // Each row is a Button that updates `selected` when tapped.
            List {
                ForEach(items, id: \.self) { item in
                    Button {
                        selected = item
                    } label: {
                        Label(item, systemImage: "circle")
                            .foregroundColor(selected == item ? .accentColor : .primary)
                    }
                    // Make the whole row tappable and keep the list row appearance.
                    .buttonStyle(.plain)
                }
            }
            .navigationTitle("Sidebar")
        } detail: {
            VStack(spacing: 16) {
                Image(systemName: "rectangle.split.3x1")
                    .font(.system(size: 60))

                Text("Selected: \(selected)")
                    .font(.title)

                Text(
                    "NavigationSplitView is useful for "
                    + "iPadOS and larger screens."
                )
                .foregroundStyle(.secondary)
            }
            .navigationTitle("Detail")
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}
