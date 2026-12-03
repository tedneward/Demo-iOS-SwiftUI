//
//  DemoModels.swift
//  SwiftUIKitchenSink
//
//  Created by Ted Neward on 12/2/26.
//

import Foundation

// MARK: - List Demo

struct DemoItem: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let subtitle: String
    let systemImage: String

    static let samples: [DemoItem] = [
        DemoItem(
            title: "Apple",
            subtitle: "A fruit",
            systemImage: "apple.logo"
        ),
        DemoItem(
            title: "Swift",
            subtitle: "A programming language",
            systemImage: "swift"
        ),
        DemoItem(
            title: "iPhone",
            subtitle: "A mobile device",
            systemImage: "iphone"
        ),
        DemoItem(
            title: "Mac",
            subtitle: "A desktop computer",
            systemImage: "macbook"
        ),
        DemoItem(
            title: "iPad",
            subtitle: "A tablet",
            systemImage: "ipad"
        )
    ]
}

// MARK: - Grid Demo

struct GridItemModel: Identifiable, Hashable {
    let id = UUID()
    let number: Int
    let title: String

    static let samples: [GridItemModel] =
        (1...30).map {
            GridItemModel(
                number: $0,
                title: "Item \($0)"
            )
        }
}

// MARK: - Navigation Demo

struct Person: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let role: String
    let systemImage: String

    static let samples: [Person] = [
        Person(
            name: "Ada Lovelace",
            role: "Programmer",
            systemImage: "person.circle"
        ),
        Person(
            name: "Alan Turing",
            role: "Computer Scientist",
            systemImage: "person.circle"
        ),
        Person(
            name: "Grace Hopper",
            role: "Computer Scientist",
            systemImage: "person.circle"
        ),
        Person(
            name: "Steve Wozniak",
            role: "Engineer",
            systemImage: "person.circle"
        )
    ]
}

// MARK: - Outline / Hierarchy Demo

struct DemoFolder: Identifiable, Hashable {
    let id = UUID()
    let name: String
    var children: [DemoFolder]?

    static let sampleTree: [DemoFolder] = [
        DemoFolder(
            name: "Documents",
            children: [
                DemoFolder(name: "Resume.pdf", children: nil),
                DemoFolder(name: "Notes.txt", children: nil),
                DemoFolder(
                    name: "Projects",
                    children: [
                        DemoFolder(name: "SwiftUI", children: nil),
                        DemoFolder(name: "MCPy", children: nil),
                        DemoFolder(name: "Games", children: nil)
                    ]
                )
            ]
        ),
        DemoFolder(
            name: "Pictures",
            children: [
                DemoFolder(name: "Vacation", children: nil),
                DemoFolder(name: "Screenshots", children: nil)
            ]
        )
    ]
}
