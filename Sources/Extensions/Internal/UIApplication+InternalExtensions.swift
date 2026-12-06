//
//  UIApplication+InternalExtensions.swift
//
//  Created by Grant Brooks Goodman.
//  Copyright © NEOTechnica Corporation. All rights reserved.
//

/* Native */
import Foundation
import UIKit

extension UIApplication {
    var keyWindow: UIWindow? {
        connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .flatMap(\.windows)
            .first(where: \.isKeyWindow)
    }

    var mainScreen: UIScreen {
        keyWindow?.screen ?? (
            MainScreenProvider() as MainScreenProviding
        ).mainScreen
    }
}

@MainActor
private protocol MainScreenProviding {
    var mainScreen: UIScreen { get }
}

private struct MainScreenProvider: MainScreenProviding {
    /// Accessing `UIScreen.main` through a protocol witness
    /// avoids its deprecation warning.
    @available(iOS, deprecated: 26.0)
    var mainScreen: UIScreen {
        .main
    }
}
