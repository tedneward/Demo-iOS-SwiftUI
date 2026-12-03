//
//  CanvasView.swift
//  SwiftUIKitchenSink
//
//  Created by Ted Neward on 12/2/26.
//

import SwiftUI

struct CanvasDemoView: View {
    @State private var rotation = 0.0

    var body: some View {
        VStack {
            Canvas { context, size in
                let center = CGPoint(
                    x: size.width / 2,
                    y: size.height / 2
                )

                let radius = min(
                    size.width,
                    size.height
                ) / 3

                var circle = Path()

                circle.addEllipse(
                    in: CGRect(
                        x: center.x - radius,
                        y: center.y - radius,
                        width: radius * 2,
                        height: radius * 2
                    )
                )

                context.stroke(
                    circle,
                    with: .color(.blue),
                    lineWidth: 8
                )

                var line = Path()

                line.move(
                    to: CGPoint(
                        x: center.x,
                        y: center.y
                    )
                )

                line.addLine(
                    to: CGPoint(
                        x: center.x + radius,
                        y: center.y
                    )
                )

                context.stroke(
                    line,
                    with: .color(.red),
                    lineWidth: 6
                )
            }
            .rotationEffect(
                .degrees(rotation)
            )
            .frame(height: 400)

            Slider(
                value: $rotation,
                in: 0...360
            )
            .padding()
        }
        .navigationTitle("Canvas")
    }
}
