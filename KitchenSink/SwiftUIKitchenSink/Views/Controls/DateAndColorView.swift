//
//  DateAndColorView.swift
//  SwiftUIKitchenSink
//
//  Created by Ted Neward on 12/2/26.
//

import SwiftUI

struct DateAndColorView: View {
    @State private var date = Date()
    @State private var color = Color.blue

    var body: some View {
        Form {
            Section("Date Picker") {
                DatePicker(
                    "Date",
                    selection: $date,
                    displayedComponents: .date
                )

                DatePicker(
                    "Time",
                    selection: $date,
                    displayedComponents: .hourAndMinute
                )

                DatePicker(
                    "Date & Time",
                    selection: $date
                )
            }

            Section("Color Picker") {
                ColorPicker(
                    "Choose a Color",
                    selection: $color
                )

                RoundedRectangle(cornerRadius: 12)
                    .fill(color)
                    .frame(height: 100)
            }
        }
        .navigationTitle("Dates & Colors")
    }
}
