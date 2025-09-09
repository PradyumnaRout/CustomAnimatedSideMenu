//
//  AnyScreenWrapper.swift
//  CustomAnimatedSideMenu
//
//  Created by hb on 09/09/25.
//

import Foundation
import SwiftUI

struct AnyScreen: Hashable {
    let id = UUID()
    let viewBuilder: () -> AnyView

    static func == (lhs: AnyScreen, rhs: AnyScreen) -> Bool {
        lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
