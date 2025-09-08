//
//  SharedFeed.swift
//  CustomAnimatedSideMenu
//
//  Created by hb on 08/09/25.
//

import Foundation
import SwiftUI

struct SharedFeed: Identifiable {
    let id = UUID()
    let title: String
    let author: String
}

struct SharedScreen: View {
    let feeds = [
        SharedFeed(title: "SwiftUI Sidebar Patterns", author: "Alice"),
        SharedFeed(title: "Dark Mode for Apps", author: "Bob"),
        SharedFeed(title: "Animation in UI", author: "Carol"),
        SharedFeed(title: "State Management", author: "Dave"),
        SharedFeed(title: "Feed Sharing Demo", author: "Eve")
    ]

    var body: some View {
        List(feeds) { feed in
            VStack(alignment: .leading) {
                Text(feed.title).font(.headline)
                Text("Shared by \(feed.author)").font(.subheadline).foregroundColor(.secondary)
            }
            .padding(.vertical, 8)
        }
        .navigationTitle("Shared Feeds")
    }
}
