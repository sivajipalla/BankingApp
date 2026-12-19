//
//  AccountCardView.swift
//  BankingApp
//
//  Created by Sivaji Palla on 19/12/26.
//


import SwiftUI

struct AccountCardView: View {

    let account: BankAccount

    private var formattedBalance: String {
        account.balance.formatted(
            .currency(code: "GBP")
        )
    }

    var body: some View {

        VStack(alignment: .leading, spacing: 12) {

            HStack {
                Text(account.accountType)
                    .font(.headline)

                Spacer()

                Image(systemName: "creditcard.fill")
                    .foregroundStyle(.blue)
            }

            Text(account.maskedNumber)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Divider()

            Text("Available Balance")
                .font(.caption)
                .foregroundStyle(.secondary)

            Text(formattedBalance)
                .font(.title2.bold())
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.blue.opacity(0.06))
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(account.accountType), account ending \(account.maskedNumber.suffix(4))")
        .accessibilityValue("Available balance \(formattedBalance)")
    }
}
