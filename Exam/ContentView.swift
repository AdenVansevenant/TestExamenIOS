//
//  ContentView.swift
//  Exam
//
//  Created by Aden Vansevenant       on 16/12/2025.
//

import SwiftUI

struct ContentView: View {
    @State private var datamanager = DataManager()

    var body: some View {
        TabView {
            Tab("Home", systemImage: "car.fill") {
                Homeview()
            }

            Tab("Favorieten", systemImage: "heart.fill") {
                FavoritesView()
            }

            Tab("Instellingen", systemImage: "gear") {
                SettingsView()
            }
        }
        .environment(datamanager) // ✅ DataManager via @Environment
        .task {
            await datamanager.loadCars()
        }
    }
}

#Preview {
    ContentView()
        .environment(Appstate())
}
