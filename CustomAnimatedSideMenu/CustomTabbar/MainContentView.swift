//
//  MainContentView.swift
//  CustomAnimatedSideMenu
//
//  Created by hb on 08/09/25.
//

import Foundation
import SwiftUI


// MARK: - The main content view demonstrating the usage of customAnimatedSidebar. For Better understanding check this first

struct MainContentView: View {
    // MARK: - State Variables
    
    // Tracks whether the sidebar is currently shown.
    @State private var showMenu: Bool = false
    // Toggle for whether the main content rotates/scales whenthe sidebar expands.
    @State private var rotateWhenExpand: Bool = true
    // Toggle for whether interaction for the main content is disable when sidebar is open.
    @State private var disableInteractions: Bool = false
    // Toggle for enabling/disabling the corner radius effect.
    @State private var disableCorner: Bool = false
    
    var body: some View {
        CustomAnimatedSideBar(
            rotateWhenExpand: rotateWhenExpand,
            disblesInteraction: disableInteractions,
            sideMenuWidth: 200,
            // Apply corner Radius only if not disable
            cornerRadius: disableCorner ? 0 : 25,
            showMenu: $showMenu
        ) { safeArea in
            // MARK: - Main content Area
            NavigationStack {
                List {
                    // A navigation link to another page
                    NavigationLink("Go to Page") {
                        VStack {
                            Image(systemName: "globe")
                                .font(.system(size: 200))
                                .foregroundStyle(.orange)
                            
                            Text("Hello World")
                                .navigationTitle("Page")
                                .font(.system(size: 30))
                        }
                    }
                    
                    // Section containing toggles to modify sidebar behaviors.
                    Section("Customization") {
                        Toggle("Rotate When Expand", isOn: $rotateWhenExpand)
                        Toggle("Disble Interaction", isOn: $disableInteractions)
                        Toggle("Disable Corner Raius", isOn: $disableCorner)
                    }
                }
                .navigationTitle("SwiftUI")
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        Button(action: { showMenu.toggle()} ) {
                            // Change the button image based on the sidebar state.
                            Image(systemName: showMenu ? "xmark" : "line.3.horizontal")
                                .foregroundStyle(Color.primary)
                                .contentTransition(.symbolEffect)
                        }
                    }
                }
            }
        } menuView: { safeArea in
            // MARK: Sidebar Menu View
//            sidebarMenuView(safeArea)
            SidebarMenuView(safeArea: safeArea)
        } background: {
            // An eye-catching gradient backgound for the entire container.
            Rectangle()
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [.purple, .blue]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        }
        // Add a shadow to make the UI pop.
        .shadow(color: Color.blue.opacity(0.5), radius: 10, x: 0, y: 0)
    }
    
    
    // MARK: - Sidebar Menu ViewBuilder
    
    // Construct a sidebar menu view with a header and list of options
    @ViewBuilder
    func sidebarMenuView(_ safeArea: UIEdgeInsets) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            // Sidebar Header Text
            Text("Side Menu")
                .font(.largeTitle.bold())
                .padding(.bottom, 10)
            
            // Create button for each tab
            sideBarButton(.home)
            sideBarButton(.bookmark)
            sideBarButton(.favorites)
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
        case bookmark = "book.fill"
        case favorites = "heart.fill"
        case profile = "person.crop.cricle"
        case logout = "reactangle.portrait.and.arrow.forward.fill"
        
        // Returns a human-redable title for each tab.
        var title: String {
            switch self {
            case .home:
                return "SwiftUI"
            case .bookmark:
                return "Bookmark"
            case .favorites:
                return "Favourites"
            case .profile:
                return "Profile"
            case .logout:
                return "Logout"
            }
        }
    }
    
}


#Preview {
    MainContentView()
}

