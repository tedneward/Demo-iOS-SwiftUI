//
//  ProgressAndGaugeView.swift
//  SwiftUIKitchenSink
//
//  Created by Ted Neward on 12/2/26.
//

import SwiftUI

struct ProgressAndGaugeView: View {
    @State private var progress = 0.65

    var body: some View {
        Form {
            Section("ProgressView") {
                ProgressView(
                    value: progress
                )

                ProgressView("Loading...")

                Button("Increase") {
                    progress = min(
                        progress + 0.1,
                        1
                    )
                }

                Button("Reset") {
                    progress = 0
                }
            }

            Section("Gauge") {
                Gauge(
                    value: progress,
                    in: 0...1
                ) {
                    Text("Progress")
                }

                Gauge(
                    value: progress,
                    in: 0...1
                ) {
                    Text("Progress")
                } currentValueLabel: {
                    Text("\(Int(progress * 100))%")
                }
                .gaugeStyle(.accessoryCircular)

                Gauge(
                    value: progress,
                    in: 0...1
                ) {
                    Text("Progress")
                }
                .gaugeStyle(.accessoryLinearCapacity)
            }
        }
        .navigationTitle("Progress & Gauges")
    }
}
