//
//  Favorites.swift
//  iDine
//
//  Created by Nathan Gong on 12/4/26.
//

import Combine
import SwiftUI

class Favorites: ObservableObject {
    @Published var items = [MenuItem]()

    func contains(_ item: MenuItem) -> Bool {
        items.contains(item)
    }

    func toggle(_ item: MenuItem) {
        if let index = items.firstIndex(of: item) {
            items.remove(at: index)
        } else {
            items.append(item)
        }
    }
}
