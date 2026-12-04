//
//  FavoritesView.swift
//  iDine
//
//  Created by Nathan Gong on 12/4/26.
//

import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject var favorites: Favorites

    var body: some View {
        NavigationStack {
            List {
                ForEach(favorites.items) { item in
                    NavigationLink(value: item) {
                        ItemRow(item: item)
                    }
                }
            }
            .overlay {
                if favorites.items.isEmpty {
                    ContentUnavailableView(
                        "No Favorites",
                        systemImage: "heart",
                        description: Text("Tap the heart on a menu item to add it here.")
                    )
                }
            }
            .navigationDestination(for: MenuItem.self) { item in
                ItemDetail(item: item)
            }
            .navigationTitle("Favorites")
        }
    }
}

#Preview {
    FavoritesView()
        .environmentObject(Order())
        .environmentObject(Favorites())
}
