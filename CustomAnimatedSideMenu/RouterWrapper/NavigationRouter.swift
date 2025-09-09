//
//  NavigationRouter.swift
//  CustomAnimatedSideMenu
//
//  Created by hb on 09/09/25.
//

import Foundation
import SwiftUI

@MainActor
class NavigationRouter: ObservableObject {
    static let shared = NavigationRouter()

    @Published var selectedTabIndex: Int = 0
    @Published var showMenu: Bool = false
    @Published var showSharedScreen: Bool = false

    // Own array for screens per tab
    @Published private var tabStacks: [Int: [AnyScreen]] = [:]

    private init() {}

    // Register a tab index
    func registerTab(_ index: Int) {
        if tabStacks[index] == nil {
            tabStacks[index] = []
        }
    }

    // Push any SwiftUI view
    func push<Content: View>(_ view: Content, in tabIndex: Int? = nil) {
        let tab = tabIndex ?? selectedTabIndex
        registerTab(tab)
        let screen = AnyScreen { AnyView(view) }
        tabStacks[tab]?.append(screen)
    }

    // Pop last screen
    func pop(from tabIndex: Int? = nil) {
        let tab = tabIndex ?? selectedTabIndex
        _ = tabStacks[tab]?.popLast()
    }

    // Pop to root
    func popToRoot(from tabIndex: Int? = nil) {
        let tab = tabIndex ?? selectedTabIndex
        tabStacks[tab]?.removeAll()
    }

    // Switch tab
    func switchTab(to index: Int) {
        selectedTabIndex = index
    }

    // Top screen for current tab
    var topScreen: AnyScreen? {
        tabStacks[selectedTabIndex]?.last
    }

    // Binding for NavigationStack
    var currentTabPath: Binding<NavigationPath> {
        Binding(
            get: { NavigationPath(self.tabStacks[self.selectedTabIndex] ?? []) },
            set: { newPath in
                // Do nothing: navigation changes must happen via explicit push/pop methods
            }
        )
    }
}
