//
//  SettingsView.swift
//  Exam
//
//  Created by Aden Vansevenant       on 16/12/2025.
//

import SwiftUI

struct SettingsView: View {
    @Environment(Appstate.self) private var appstate

    var body: some View {
        @Bindable var app = appstate

        NavigationStack {
            Form {
                Picker("Sorteer op", selection: $app.sortOption) {
                    ForEach(Appstate.SortOption.allCases) { option in
                        Text(option.rawValue).tag(option)
                    }
                }
            }
            .navigationTitle("Instellingen")
        }
    }
}

#Preview {
    SettingsView()
        .environment(Appstate())
}

