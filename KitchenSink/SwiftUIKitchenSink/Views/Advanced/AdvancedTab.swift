//
//  AdvancedTab.swift
//  SwiftUIKitchenSink
//
//  Created by Ted Neward on 12/2/26.
//

import SwiftUI

struct AdvancedTab: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("Charts") {
                    ChartsDemoView()
                }

                NavigationLink("Canvas") {
                    CanvasDemoView()
                }

                NavigationLink("Map") {
                    MapDemoView()
                }

                NavigationLink("Photos") {
                    PhotosDemoView()
                }

                NavigationLink("Drag & Drop") {
                    DragDropDemoView()
                }

                NavigationLink("Navigation Split View") {
                    SplitViewDemo()
                }
            }
            .navigationTitle("Advanced")
        }
    }
}
