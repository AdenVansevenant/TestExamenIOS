//
//  Appstate.swift
//  Exam
//
//  Created by Aden Vansevenant       on 16/12/2025.
//

import Observation

@Observable
class Appstate {

    // Filter opties
    var fuelTypes: [String] = ["Alle", "Benzine", "Diesel", "Elektrisch"]
    var selectedFuelType: String = "Alle"

    // Favorieten (IDs)
    var favoriteCarIDs: Set<Int> = []

    // Sortering (Settings)
    enum SortOption: String, CaseIterable, Identifiable {
        case price = "Prijs"
        case brand = "Merk"
        case year  = "Jaar"

        var id: String { rawValue }
    }

    var sortOption: SortOption = .price
}


