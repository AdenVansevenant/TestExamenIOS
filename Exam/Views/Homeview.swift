//
//  Homeview.swift
//  Exam
//
//  Created by Aden Vansevenant       on 16/12/2025.
//

import SwiftUI

struct Homeview: View {
    @Environment(DataManager.self) private var datamanager
    @State private var path: [Car] = []

    var body: some View {
        NavigationStack(path: $path) {
            List {
                if datamanager.isLoading {
                    Text("Laden...")
                }

                ForEach(datamanager.cars) { car in
                    Button {
                        path.append(car)
                    } label: {
                        VStack(alignment: .leading) {
                            Text("\(car.brand) \(car.model)")
                            Text("\(Int(car.price))")
                        }
                    }
                }
            }
            .navigationTitle("Auto's")
            .navigationDestination(for: Car.self) { car in
                CarDetailView(car: car)
            }
        }
    }
}
