//
//  SplashView.swift
//  BankingApp
//
//  Created by Sivaji Palla on 19/12/26.
//

import SwiftUI

struct SplashView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "building.columns.fill")
                .font(.largeTitle)
                .symbolRenderingMode(.hierarchical)
                .foregroundStyle(.blue)
                .accessibilityLabel("Banking logo")

            Text("My Banking")
                .font(.largeTitle.bold())

            Text("Securely managing your everyday banking")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .multilineTextAlignment(.center)
        .padding(24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemBackground))
    }
}
