//
//  BasicControlsView.swift
//  SwiftUIKitchenSink
//
//  Created by Ted Neward on 12/2/26.
//

import SwiftUI

struct ControlsTab: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink {
                    BasicControlsView()
                } label: {
                    Label(
                        "Basic Controls",
                        systemImage: "button.horizontal"
                    )
                }

                NavigationLink {
                    InputControlsView()
                } label: {
                    Label(
                        "Text & Input",
                        systemImage: "character.cursor.ibeam"
                    )
                }

                NavigationLink {
                    SelectionControlsView()
                } label: {
                    Label(
                        "Selection",
                        systemImage: "checkmark.circle"
                    )
                }

                NavigationLink {
                    DateAndColorView()
                } label: {
                    Label(
                        "Dates & Colors",
                        systemImage: "calendar"
                    )
                }

                NavigationLink {
                    ProgressAndGaugeView()
                } label: {
                    Label(
                        "Progress & Gauges",
                        systemImage: "gauge.with.dots.needle.bottom.50percent"
                    )
                }

                NavigationLink {
                    ImagesAndMediaView()
                } label: {
                    Label(
                        "Images & Media",
                        systemImage: "photo"
                    )
                }
            }
            .navigationTitle("Controls")
        }
    }
}

struct BasicControlsView: View {
    @State private var showingAlert = false
    @State private var showingConfirmation = false
    @State private var buttonCount = 0

    var body: some View {
        Form {
            Section("Buttons") {
                Button("Standard Button") {
                    buttonCount += 1
                }

                Button("Prominent Button") {
                    buttonCount += 1
                }
                .buttonStyle(.borderedProminent)

                Button("Bordered Button") {
                    buttonCount += 1
                }
                .buttonStyle(.bordered)

                Button(role: .destructive) {
                    buttonCount = 0
                } label: {
                    Label("Reset", systemImage: "trash")
                }

                Text("Button presses: \(buttonCount)")
            }

            Section("Menus") {
                Menu {
                    Button("First Option") {}
                    Button("Second Option") {}

                    Divider()

                    Menu("More") {
                        Button("Nested A") {}
                        Button("Nested B") {}
                    }
                } label: {
                    Label("Open Menu", systemImage: "ellipsis.circle")
                }

                Menu("Text Menu") {
                    Button("Copy") {}
                    Button("Paste") {}
                    Button("Select All") {}
                }
            }

            Section("Alerts & Confirmation") {
                Button("Show Alert") {
                    showingAlert = true
                }

                Button("Show Confirmation") {
                    showingConfirmation = true
                }
            }
        }
        .navigationTitle("Basic Controls")
        .alert(
            "Hello from SwiftUI",
            isPresented: $showingAlert
        ) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("This is a SwiftUI Alert.")
        }
        .confirmationDialog(
            "Choose an action",
            isPresented: $showingConfirmation
        ) {
            Button("Do Something") {}
            Button("Delete", role: .destructive) {}
            Button("Cancel", role: .cancel) {}
        }
    }
}
