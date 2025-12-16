//
//  FavoritesView.swift
//  Exam
//
//  Created by Aden Vansevenant       on 16/12/2025.
//

import SwiftUI

struct FavoritesView: View {
    @Environment(Appstate.self) private var appstate
    @Environment(DataManager.self) private var datamanager

    private var favoriteCars: [Car] {
        datamanager.cars.filter { appstate.favoriteCarIDs.contains($0.id) }
    }

    var body: some View {
        NavigationStack {
            List {
                if favoriteCars.isEmpty {
                    Text("Geen favorieten.")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(favoriteCars) { car in
                        VStack(alignment: .leading) {
                            Text("\(car.brand) \(car.model)")
                                .font(.headline)
                            Text("€ \(Int(car.price)) • \(car.fuelType)")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .onDelete { indexSet in
                        for index in indexSet {
                            let car = favoriteCars[index]
                            appstate.favoriteCarIDs.remove(car.id)
                        }
                    }
                }
            }
            .navigationTitle("Favorieten")
        }
    }
}

#Preview {
    FavoritesView()
        .environment(Appstate())
        .environment(DataManager())
}

