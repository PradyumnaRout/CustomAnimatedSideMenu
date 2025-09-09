//
//  MultiTabView.swift
//  CustomAnimatedSideMenu
//
//  Created by hb on 08/09/25.
//

import Foundation
import SwiftUI

struct MultiTabSidebarApp: View {
    @StateObject private var router = NavigationRouter.shared

    var body: some View {
        CustomAnimatedSideBar(
            showMenu: $router.showMenu,
            content: { safeArea in
                if router.showSharedScreen {
                    NavigationStack {
                        SharedScreen()
                            .toolbar {
                                toolbarContent()
                            }
                    }
                    .transition(.move(edge: .trailing))
                } else {
                    TabView(selection: $router.selectedTabIndex) {
                        tabView(index: 0, root: HomeView(showMenu: $router.showMenu))
                            .tabItem { Label("Home", systemImage: "house.fill") }
                        tabView(index: 1, root: FeedsView(showMenu: $router.showMenu))
                            .tabItem { Label("Feeds", systemImage: "text.bubble.fill") }
                        tabView(index: 2, root: BookmarkView(showMenu: $router.showMenu))
                            .tabItem { Label("Bookmark", systemImage: "bookmark.fill") }
                        tabView(index: 3, root: ProfileView(showMenu: $router.showMenu))
                            .tabItem { Label("Profile", systemImage: "person.crop.circle.fill") }
                    }
                }
            },
            menuView: { safeArea in
                SidebarView(safeArea: safeArea)
            },
            background: {
                Rectangle()
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [.purple, .blue]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            }
        )
        .environmentObject(router)
    }

    @ViewBuilder
    private func tabView<Root: View>(index: Int, root: Root) -> some View {
        NavigationStack(path: router.currentTabPath) {
            root
                .navigationDestination(for: AnyScreen.self) { screen in
                    screen.viewBuilder()
                }
        }
        .onAppear { router.registerTab(index) }
        .tag(index)
    }
    
    @ToolbarContentBuilder
    private func toolbarContent() -> some ToolbarContent {
        ToolbarItem(placement: .navigationBarLeading) {
            Button("Close") { router.showSharedScreen = false }
        }
    }
}


enum AppTab: Hashable {
    case home, feeds, bookmark, profile
}


// MARK: - Preview
#Preview { MultiTabSidebarApp() }


// MARK: - Sample Example with non generice router: (For better understanding the sidebar)
/**
 import SwiftUI

 struct MultiTabSidebarApp: View {
     // MARK: - State Variables
     @State private var showMenu: Bool = false
     @State private var showSharedFeed: Bool = false
     @State private var selectedTab: AppTab = .home

     var body: some View {
         CustomAnimatedSideBar(
             showMenu: $showMenu,
             content: { safeArea in
                 // Hide tab bar while sidebar is open for clarity (optional)
                 if showSharedFeed {
                     NavigationStack {
                         SharedScreen()
                             .toolbar {
                                 ToolbarItem(placement: .navigationBarLeading) {
                                     Button("Close") {
                                         showSharedFeed = false
                                     }
                                 }
                             }
                     }
                     .transition(.move(edge: .trailing))
                 } else {
                     // The TabView for 4 tabs
                     TabView(selection: $selectedTab) {
                         HomeView(showMenu: $showMenu)
                             .tag(AppTab.home)
                             .tabItem {
                                 Label("Home", systemImage: "house.fill")
                             }
                         FeedsView(showMenu: $showMenu)
                             .tag(AppTab.feeds)
                             .tabItem {
                                 Label("Feeds", systemImage: "text.bubble.fill")
                             }
                         BookmarkView(showMenu: $showMenu)
                             .tag(AppTab.bookmark)
                             .tabItem {
                                 Label("Bookmark", systemImage: "bookmark.fill")
                             }
                         ProfileView(showMenu: $showMenu)
                             .tag(AppTab.profile)
                             .tabItem {
                                 Label("Profile", systemImage: "person.crop.circle.fill")
                             }
                     }
                 }
             },
             menuView: { safeArea in
                 SidebarView(safeArea: safeArea, selectedTab: $selectedTab, showSharedFeed: $showSharedFeed, showMenu: $showMenu)
             },
             background: {
                 Rectangle()
                     .fill(
                         LinearGradient(
                             gradient: Gradient(colors: [.purple, .blue]),
                             startPoint: .topLeading,
                             endPoint: .bottomTrailing
                         )
                     )
             }
         )
     }
 }
 */
