//
//  AccountDetailView.swift
//  BankingApp
//
//  Created by Sivaji Palla on 19/12/26.
//

import SwiftUI

struct AccountDetailView: View {

    let account: BankAccount

    private var formattedBalance: String {
        account.balance.formatted(.currency(code: "GBP"))
    }

    var body: some View {
        Form {
            Section("Account") {
                LabeledContent("Type", value: account.accountType)
                LabeledContent("Account number", value: account.maskedNumber)
            }

            Section("Balance") {
                LabeledContent("Available balance", value: formattedBalance)
            }
        }
        .navigationTitle(account.accountType)
        .navigationBarTitleDisplayMode(.inline)
    }
}
