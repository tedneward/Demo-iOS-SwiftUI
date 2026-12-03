//
//  ChartsView.swift
//  SwiftUIKitchenSink
//
//  Created by Ted Neward on 12/2/26.
//

import SwiftUI
import Charts

struct ChartsDemoView: View {
    struct Point: Identifiable {
        let id = UUID()
        let day: String
        let value: Double
    }

    let data = [
        Point(day: "Mon", value: 30),
        Point(day: "Tue", value: 42),
        Point(day: "Wed", value: 37),
        Point(day: "Thu", value: 55),
        Point(day: "Fri", value: 48),
        Point(day: "Sat", value: 72),
        Point(day: "Sun", value: 61)
    ]

    var body: some View {
        ScrollView {
            VStack {
                Chart(data) { point in
                    BarMark(
                        x: .value("Day", point.day),
                        y: .value("Value", point.value)
                    )
                }
                .frame(height: 250)

                Chart(data) { point in
                    LineMark(
                        x: .value("Day", point.day),
                        y: .value("Value", point.value)
                    )

                    PointMark(
                        x: .value("Day", point.day),
                        y: .value("Value", point.value)
                    )
                }
                .frame(height: 250)

                Chart(data) { point in
                    AreaMark(
                        x: .value("Day", point.day),
                        y: .value("Value", point.value)
                    )
                }
                .frame(height: 250)
            }
            .padding()
        }
        .navigationTitle("Charts")
    }
}
