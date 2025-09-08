//
//  ProfileView.swift
//  CustomAnimatedSideMenu
//
//  Created by hb on 08/09/25.
//

import Foundation
import SwiftUI

struct ProfileView: View {
    @Binding var showMenu: Bool
    var body: some View {
        NavigationStack {
            VStack {
                Text("Profile Content")
                    .font(.largeTitle)
                Spacer()
            }
            .navigationTitle("Profile")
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
