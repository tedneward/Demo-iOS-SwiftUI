//
//  ListsView.swift
//  SwiftUIKitchenSink
//
//  Created by Ted Neward on 12/2/26.
//

import SwiftUI

struct CollectionsTab: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("Fruit") {
                    PeopleListsView()
                }
                NavigationLink("Lists") {
                    ListsView()
                }

                NavigationLink("Grids") {
                    GridsView()
                }

                NavigationLink("Scrolling") {
                    ScrollViewsView()
                }
            }
            .navigationTitle("Collections")
        }
    }
}

struct PeopleListsView: View {
    var body: some View {
        List(DemoItem.samples) { item in
            Label {
                VStack(alignment: .leading) {
                    Text(item.title)
                    Text(item.subtitle)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            } icon: {
                Image(systemName: item.systemImage)
            }
        }
    }
}

struct ListsView: View {
    @State private var items = [
        "Apple",
        "Banana",
        "Cherry",
        "Date",
        "Elderberry"
    ]

    var body: some View {
        List {
            Section("Basic List") {
                ForEach(items, id: \.self) { item in
                    Text(item)
                        .contextMenu {
                            Button {
                            } label: {
                                Label(
                                    "Copy",
                                    systemImage: "doc.on.doc"
                                )
                            }

                            Button(
                                role: .destructive
                            ) {
                            } label: {
                                Label(
                                    "Delete",
                                    systemImage: "trash"
                                )
                            }
                        }
                }
                .onDelete { offsets in
                    items.remove(atOffsets: offsets)
                }
                .onMove { source, destination in
                    items.move(
                        fromOffsets: source,
                        toOffset: destination
                    )
                }
                .swipeActions(edge: .trailing) {
                    Button(role: .destructive) {
                    } label: {
                        Label(
                            "Delete",
                            systemImage: "trash"
                        )
                    }
                }
                .swipeActions(edge: .leading) {
                    Button {
                    } label: {
                        Label(
                            "Flag",
                            systemImage: "flag"
                        )
                    }
                }
            }

            Section("List Rows") {
                Label(
                    "Favorites",
                    systemImage: "star.fill"
                )

                HStack {
                    Image(systemName: "person.circle")
                    VStack(alignment: .leading) {
                        Text("Ted Neward")
                            .font(.headline)
                        Text("Developer")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }

                LabeledContent(
                    "Version",
                    value: "1.0"
                )
            }
        }
        .toolbar {
            EditButton()
        }
        .navigationTitle("Lists")
    }
}
