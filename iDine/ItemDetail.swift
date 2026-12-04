//
//  ItemDetail.swift
//  iDine
//
//  Created by Nathan Gong on 12/3/26.
//

import SwiftUI

struct ItemDetail: View {
    @EnvironmentObject var order: Order
    @EnvironmentObject var favorites: Favorites

    let item: MenuItem

    var isFavorite: Bool {
        favorites.contains(item)
    }

    var body: some View {
        VStack {
            ZStack(alignment: .bottomTrailing) {
                Image(item.mainImage)
                    .resizable()
                    .scaledToFit()
                Text("Photo: \(item.photoCredit)")
                    .padding(4)
                    .background(.black)
                    .font(.caption)
                    .foregroundStyle(.white)
                    .offset(x: -5, y: -5)
            }
            Text(item.description)
                .padding()
            Button {
                order.add(item: item)
            } label: {
                Label("Order This", systemImage: "cart.badge.plus")
                    .font(.system(.title3, design: .rounded, weight: .bold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 32)
                    .padding(.vertical, 14)
                    .background(.orange.gradient, in: .capsule)
                    .shadow(color: .orange.opacity(0.4), radius: 8, y: 4)
            }
            Spacer()
        }
        .navigationTitle(item.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            Button {
                favorites.toggle(item)
            } label: {
                Label(
                    isFavorite ? "Remove Favorite" : "Favorite",
                    systemImage: isFavorite ? "heart.fill" : "heart"
                )
            }
        }
    }
}

#Preview {
    NavigationStack {
        ItemDetail(item: MenuItem.example)
            .environmentObject(Order())
            .environmentObject(Favorites())
    }
}
