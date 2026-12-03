//
//  SelectionControlsView.swift
//  SwiftUIKitchenSink
//
//  Created by Ted Neward on 12/2/26.
//

import SwiftUI

struct SelectionControlsView: View {
    @State private var enabled = true
    @State private var notifications = false
    @State private var selectedColor = "Blue"
    @State private var selectedSize = "Medium"
    @State private var selectedMode = "Automatic"

    var body: some View {
        Form {
            Section("Toggles") {
                Toggle(
                    "Enabled",
                    isOn: $enabled
                )

                Toggle(
                    "Notifications",
                    isOn: $notifications
                )

                if notifications {
                    Label(
                        "Notifications enabled",
                        systemImage: "bell.fill"
                    )
                    .foregroundStyle(.green)
                }
            }

            Section("Picker") {
                Picker(
                    "Color",
                    selection: $selectedColor
                ) {
                    Text("Red").tag("Red")
                    Text("Green").tag("Green")
                    Text("Blue").tag("Blue")
                    Text("Purple").tag("Purple")
                }

                Picker(
                    "Mode",
                    selection: $selectedMode
                ) {
                    Text("Automatic").tag("Automatic")
                    Text("Manual").tag("Manual")
                    Text("Off").tag("Off")
                }
            }

            Section("Segmented Picker") {
                Picker(
                    "Size",
                    selection: $selectedSize
                ) {
                    Text("Small").tag("Small")
                    Text("Medium").tag("Medium")
                    Text("Large").tag("Large")
                }
                .pickerStyle(.segmented)
            }

            Section("Stepper") {
                Stepper(
                    "Quantity: 3",
                    value: .constant(3),
                    in: 0...10
                )
            }

            Section("Slider") {
                Slider(
                    value: .constant(0.5),
                    in: 0...1
                )

                Slider(
                    value: .constant(0.5),
                    in: 0...1,
                    step: 0.1
                )
            }
        }
        .navigationTitle("Selection")
    }
}
