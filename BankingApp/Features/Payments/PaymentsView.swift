//
//  PaymentsView.swift
//  BankingApp
//
//  Created by Sivaji Palla on 19/12/26.
//


import SwiftUI

struct PaymentsView: View {

    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Payments",
                systemImage: "arrow.left.arrow.right",
                description: Text("Payments functionality coming soon.")
            )
            .navigationTitle("Payments")
        }
    }
}
