//
//  PresentationView.swift
//  SwiftUIKitchenSink
//
//  Created by Ted Neward on 12/2/26.
//

import SwiftUI

struct PresentationDemoView: View {
    @State private var sheet = false
    @State private var fullScreen = false
    @State private var popover = false
    @State private var confirmation = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Sheets") {
                    Button("Present Sheet") {
                        sheet = true
                    }

                    Button("Present Full Screen") {
                        fullScreen = true
                    }
                }

                Section("Popover") {
                    Button("Show Popover") {
                        popover = true
                    }
                    .popover(isPresented: $popover) {
                        VStack(spacing: 16) {
                            Image(
                                systemName: "info.circle"
                            )
                            .font(.largeTitle)

                            Text("Popover Content")

                            Button("Dismiss") {
                                popover = false
                            }
                        }
                        .padding()
                        .presentationCompactAdaptation(
                            .popover
                        )
                    }
                }

                Section("Confirmation") {
                    Button("Confirmation Dialog") {
                        confirmation = true
                    }
                }
            }
            .navigationTitle("Presentation")
        }
        .sheet(isPresented: $sheet) {
            NavigationStack {
                Text("Sheet")
                    .navigationTitle("Sheet")
                    .presentationDetents(
                        [.medium, .large]
                    )
            }
        }
        .fullScreenCover(
            isPresented: $fullScreen
        ) {
            VStack(spacing: 20) {
                Image(
                    systemName: "rectangle.fill"
                )
                .font(.system(size: 60))

                Text("Full Screen Cover")
                    .font(.title)

                Button("Dismiss") {
                    fullScreen = false
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .confirmationDialog(
            "Choose an action",
            isPresented: $confirmation
        ) {
            Button("Option 1") {}
            Button("Option 2") {}
            Button("Cancel", role: .cancel) {}
        }
    }
}
