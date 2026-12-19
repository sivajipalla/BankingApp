//
//  BankAccount.swift
//  BankingApp
//
//  Created by Sivaji Palla on 19/12/26.
//


import Foundation

struct BankAccount: Identifiable {
    let id = UUID()
    let accountType: String
    let maskedNumber: String
    let balance: Double

    static let mockAccounts: [BankAccount] = [
        BankAccount(
            accountType: "Current Account",
            maskedNumber: "**** 1234",
            balance: 5250.00
        ),
        BankAccount(
            accountType: "Savings Account",
            maskedNumber: "**** 5678",
            balance: 12750.00
        ),
        BankAccount(
            accountType: "Credit Card",
            maskedNumber: "**** 9012",
            balance: 1200.00
        )
    ]
}
