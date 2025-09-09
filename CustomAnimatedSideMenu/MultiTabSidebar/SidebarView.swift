//
//  SidebarMenuView.swift
//  CustomAnimatedSideMenu
//
//  Created by hb on 08/09/25.
//

import Foundation
import SwiftUI

struct SidebarView: View {
    var safeArea: UIEdgeInsets
    @EnvironmentObject private var router: NavigationRouter

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Side Menu")
                .font(.largeTitle.bold())
                .padding(.bottom, 10)

            sideBarButton(.home) { router.switchTab(to: 0) }
            sideBarButton(.feeds) { router.switchTab(to: 1) }
            sideBarButton(.bookmark) { router.switchTab(to: 2) }
            sideBarButton(.profile) { router.switchTab(to: 3) }

            sideBarButton(.shared) {
                router.showSharedScreen = true
            }

            Spacer(minLength: 0)

            sideBarButton(.logout) {
                // Handle logout
            }
        }
        .padding(.horizontal, 15)
        .padding(.vertical, 20)
        .padding(.top, safeArea.top)
        .padding(.bottom, safeArea.bottom)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .environment(\.colorScheme, .dark)
    }

    @ViewBuilder
    private func sideBarButton(_ tab: Tab, onTap: @escaping () -> ()) -> some View {
        Button(action: {
            onTap()
            router.showMenu.toggle()
        }) {
            HStack(spacing: 12) {
                Image(systemName: tab.rawValue)
                    .font(.title3)
                Text(tab.title)
                    .font(.callout)
                Spacer(minLength: 0)
            }
            .padding(.vertical, 10)
            .contentShape(Rectangle())
            .foregroundStyle(Color.primary)
        }
    }

    enum Tab: String, CaseIterable {
        case home = "house.fill"
        case feeds = "text.bubble.fill"
        case bookmark = "book.fill"
        case profile = "person.crop.circle"
        case shared = "square.and.arrow.up"
        case logout = "rectangle.portrait.and.arrow.forward.fill"

        var title: String {
            switch self {
            case .home:     return "Home"
            case .feeds:    return "Feeds"
            case .bookmark: return "Bookmark"
            case .profile:  return "Profile"
            case .shared:   return "Shared"
            case .logout:   return "Logout"
            }
        }
    }
}


// MARK: - Sample Example with non generice router: (For better understanding the sidebar)
/**
 import SwiftUI

 struct SidebarView: View {
     var safeArea: UIEdgeInsets
     @Binding var selectedTab: AppTab  // <--- Binding to TabView selection
     @Binding var showSharedFeed: Bool     // <--- Binding to show 'Shared' screen
     @Binding var showMenu: Bool         // <---- Binding to show/hide menu

     var body: some View {
         VStack(alignment: .leading, spacing: 12) {
             Text("Side Menu")
                 .font(.largeTitle.bold())
                 .padding(.bottom, 10)

             sideBarButton(.home){
                 selectedTab = .home
                 showMenu.toggle()
             }
             sideBarButton(.feeds) {
                 selectedTab = .feeds
                 showMenu.toggle()
             }
             sideBarButton(.bookmark) {
                 selectedTab = .bookmark
                 showMenu.toggle()
             }
             sideBarButton(.profile) {
                 selectedTab = .profile
                 showMenu.toggle()
             }
             sideBarButton(.shared) {
                 showSharedFeed = true
                 showMenu.toggle()
             } // Show the shared screen

             Spacer(minLength: 0)

             sideBarButton(.logout)
         }
         .padding(.horizontal, 15)
         .padding(.vertical, 20)
         .padding(.top, safeArea.top)
         .padding(.bottom, safeArea.bottom)
         .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
         .environment(\.colorScheme, .dark)
         .onAppear { print("Showing sidebar") }
     }

     @ViewBuilder
     func sideBarButton(_ tab: Tab, onTap: @escaping () -> () = { }) -> some View {
         Button(action: onTap) {
             HStack(spacing: 12) {
                 Image(systemName: tab.rawValue)
                     .font(.title3)
                 Text(tab.title)
                     .font(.callout)
                 Spacer(minLength: 0)
             }
             .padding(.vertical, 10)
             .contentShape(Rectangle())
             .foregroundStyle(Color.primary)
         }
     }

     enum Tab: String, CaseIterable {
         case home = "house.fill"
         case feeds = "text.bubble.fill"
         case bookmark = "book.fill"
         case profile = "person.crop.circle"
         case shared = "square.and.arrow.up"
         case logout = "rectangle.portrait.and.arrow.forward.fill" // correct spelling

         var title: String {
             switch self {
             case .home:     return "Home"
             case .feeds:    return "Feeds"
             case .bookmark: return "Bookmark"
             case .profile:  return "Profile"
             case .shared:   return "Shared"
             case .logout:   return "Logout"
             }
         }
     }
 }
 */
