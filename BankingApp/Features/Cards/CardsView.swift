//
//  CardsView.swift
//  BankingApp
//
//  Created by Sivaji Palla on 19/12/26.
//


import SwiftUI

struct CardsView: View {

    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "My Cards",
                systemImage: "creditcard",
                description: Text("Your cards will appear here.")
            )
            .navigationTitle("Cards")
        }
    }
}
