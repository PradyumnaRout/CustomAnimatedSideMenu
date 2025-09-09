//
//  SideBarList.swift
//  CustomAnimatedSideMenu
//
//  Created by hb on 08/09/25.
//

import Foundation
import SwiftUI

// MARK: - Check the sample sidebar for better understanding.

struct SidebarMenuView: View {
    
    var safeArea: UIEdgeInsets
    
    init(safeArea: UIEdgeInsets) {
        self.safeArea = safeArea
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Sidebar Header Text
            Text("Side Menu")
                .font(.largeTitle.bold())
                .padding(.bottom, 10)
            
            // Create button for each tab
            sideBarButton(.home)
            sideBarButton(.feeds)
            sideBarButton(.bookmark)
            sideBarButton(.profile)
            
            Spacer(minLength: 0)
            
            sideBarButton(.logout)
        }
        // Apply padding including safe area insets for a balanced layout.
        .padding(.horizontal, 15)
        .padding(.vertical, 20)
        .padding(.top, safeArea.top)
        .padding(.bottom, safeArea.bottom)
        // Stretch the sidebar view to the full available size, aligning content to the top left.
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        //Force a dark color scheme for the sidebar to imporve contrast.
        .environment(\.colorScheme, .dark)
        .onAppear {
            print("Showing sidebar")
        }
    }
    
    
    // MARK: - Sidebar button builder
    
    // Creates an individual button for the sidebar menu
    // - Parameters:
    //  - tab: The tab information (icon and title)
    //  - onTap: An optional tap handler
    @ViewBuilder
    func sideBarButton(_ tab: Tab, onTap: @escaping () -> () = { }) -> some View {
        Button(action: onTap) {
            HStack(spacing: 12) {
                // Display the icon for the tab
                Image(systemName: tab.rawValue)
                    .font(.title3)
                // Display the title for the tab
                Text(tab.title)
                    .font(.callout)
                Spacer(minLength: 0)
            }
            // Add vertical padding for larger tap area
            .padding(.vertical, 10)
            // Make the entire row tappable
            .contentShape(Rectangle())
            .foregroundStyle(Color.primary)
        }
    }
    
    
    // MARK: - Sidebar Tab Items
    
    // Represents the different menu option available in the sidebar.
    enum Tab: String, CaseIterable {
        case home = "house.fill"
        case feeds = "text.bubble.fill"
        case bookmark = "book.fill"
        case profile = "person.crop.circle"
        case logout = "reactangle.portrait.and.arrow.forward.fill"
        
        // Returns a human-redable title for each tab.
        var title: String {
            switch self {
            case .home:
                return "Home"
            case .feeds:
                return "Feeds"
            case .bookmark:
                return "Bookmark"
            case .profile:
                return "Profile"
            case .logout:
                return "Logout"
            }
        }
    }
}
