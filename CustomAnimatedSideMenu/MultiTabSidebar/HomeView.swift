//
//  HomeView.swift
//  CustomAnimatedSideMenu
//
//  Created by hb on 08/09/25.
//

import Foundation
import SwiftUI


struct HomeView: View {
        
    @Binding var showMenu: Bool
    var body: some View {
        NavigationStack {
            VStack {
                Text("Home Content")
                    .font(.largeTitle)
                Spacer()
            }
            .navigationTitle("Home")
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
