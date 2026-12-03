//
//  ContentView.swift
//  SwiftUIFun
//
//  Created by Ted Neward on 4/21/22.
//

import SwiftUI

// {{## BEGIN body ##}}
struct ContentView: View {
    var body: some View {
        VStack {
            Button(/*@START_MENU_TOKEN@*/"Button"/*@END_MENU_TOKEN@*/) {
                print("You pushed me")
            }
            Text("Hello World!")
                .padding(.all)
        }
            
    }
}
// {{## END body ##}}

// {{## BEGIN preview ##}}
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
// {{## END preview ##}}
