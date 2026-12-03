//
//  NavigationView.swift
//  SwiftUIKitchenSink
//
//  Created by Ted Neward on 12/2/26.
//

import SwiftUI

struct NavigationDemoView: View {
    var body: some View {
        NavigationStack {
            List(Person.samples) { person in
                NavigationLink(value: person) {
                    Label(person.name, systemImage: person.systemImage)
                }
            }
            .navigationDestination(for: Person.self) { person in
                PersonDetailView(person: person)
            }
        }
    }
}

struct PersonDetailView: View {
    let person: Person

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: person.systemImage)
                .font(.system(size: 64))

            Text(person.name)
                .font(.title)

            Text(person.role)
                .foregroundStyle(.secondary)
        }
        .navigationTitle(person.name)
    }
}
