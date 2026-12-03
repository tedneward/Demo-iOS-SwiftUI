//
//  InputControlsView.swift
//  SwiftUIKitchenSink
//
//  Created by Ted Neward on 12/2/26.
//

import SwiftUI

struct InputControlsView: View {
    @State private var name = ""
    @State private var password = ""
    @State private var email = ""
    @State private var notes = ""
    @State private var number = 42

    var body: some View {
        Form {
            Section("Text Fields") {
                TextField("Name", text: $name)

                TextField(
                    "Email",
                    text: $email
                )
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()

                SecureField(
                    "Password",
                    text: $password
                )
            }

            Section("Multiline Text") {
                TextField(
                    "Enter notes...",
                    text: $notes,
                    axis: .vertical
                )
                .lineLimit(3...8)

                Text("\(notes.count) characters")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Section("Numeric Input") {
                TextField(
                    "Number",
                    value: $number,
                    format: .number
                )
                .keyboardType(.numberPad)
            }

            Section("Focus / Editing") {
                Text(name.isEmpty ? "No name entered" : name)
                    .foregroundStyle(
                        name.isEmpty
                            ? .secondary
                            : .primary
                    )
            }
        }
        .navigationTitle("Text & Input")
    }
}
