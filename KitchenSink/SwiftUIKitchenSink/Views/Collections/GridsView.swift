//
//  GridsView.swift
//  SwiftUIKitchenSink
//
//  Created by Ted Neward on 12/2/26.
//

import SwiftUI

struct GridsView: View {
    let columns = [
        GridItem(.adaptive(minimum: 100))
    ]
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(GridItemModel.samples) { item in
                    VStack {
                        Image(systemName: "square.fill")
                            .font(.largeTitle)
                        
                        Text("\(item.number) - \(item.title)")
                            .font(.subheadline)
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(.thinMaterial)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
            .padding()
        }
    }
}
