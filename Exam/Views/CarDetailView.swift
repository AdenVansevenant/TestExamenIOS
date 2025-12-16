//
//  CarDetailView.swift
//  Exam
//
//  Created by Aden Vansevenant       on 16/12/2025.
//

import SwiftUI

struct CarDetailView: View {
    let car: Car

    var body: some View {
        VStack(alignment: .leading) {
            Text(car.brand)
            Text(car.model)
            Text("\(car.year)")
            Text("\(Int(car.price))")
            Text(car.color)
            Text(car.fuelType)
        }
        .navigationTitle("Detail")
    }
}


