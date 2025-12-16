//
//  FilterView.swift
//  Exam
//
//  Created by Aden Vansevenant       on 16/12/2025.
//

import SwiftUI

struct FilterView: View {
    @Environment(Appstate.self) private var appstate
    @Environment(\.dismiss) private var dismiss

    @Binding var selectedFuelType: String   // ✅ @Binding teruggeven

    var body: some View {
        NavigationStack {
            List {
                ForEach(appstate.fuelTypes, id: \.self) { type in
                    Button {
                        selectedFuelType = type
                    } label: {
                        HStack {
                            Text(type)
                            Spacer()
                            if selectedFuelType == type {
                                Image(systemName: "checkmark")
                            }
                        }
                    }
                }
            }
            .navigationTitle("Filter")}
    }
}

#Preview {
    @Previewable @State var selection = "Alle"
    FilterView(selectedFuelType: $selection)
        .environment(Appstate())
}

