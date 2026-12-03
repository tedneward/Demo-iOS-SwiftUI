//
//  ContentView.swift
//  SwiftUIKitchenSink
//
//  Created by Ted Neward on 12/2/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            ControlsTab()
                .tabItem {
                    Label("Controls", systemImage: "slider.horizontal.3")
                }

            CollectionsTab()
                .tabItem {
                    Label("Collections", systemImage: "rectangle.grid.2x2")
                }

            NavigationDemoView()
                .tabItem {
                    Label("Navigation", systemImage: "arrow.left.arrow.right")
                }

            SplitViewDemo()
                .tabItem {
                    Label("Split", systemImage: "wand.and.stars")
                }
            
            AdvancedTab()
                .tabItem {
                    Label("Advanced", systemImage: "wand.and.stars")
                }

            PresentationDemoView()
                .tabItem {
                    Label("Presentation", systemImage: "rectangle.on.rectangle")
                }
        }
    }
}

#Preview {
    ContentView()
}
