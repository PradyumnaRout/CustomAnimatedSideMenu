//
//  BookMarkView.swift
//  CustomAnimatedSideMenu
//
//  Created by hb on 08/09/25.
//

import Foundation
import SwiftUI

struct BookmarkView: View {
    @Binding var showMenu: Bool
    var body: some View {
        NavigationStack {
            VStack {
                Text("Bookmark Content")
                    .font(.largeTitle)
                Spacer()
            }
            .navigationTitle("Bookmark")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(action: { showMenu.toggle() }) {
                        Image(systemName: showMenu ? "xmark" : "line.3.horizontal")
                            .foregroundStyle(Color.primary)
                            .contentTransition(.symbolEffect)
                    }
                }
            }
        }
    }
}

