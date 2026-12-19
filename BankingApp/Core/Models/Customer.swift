//
//  Customer.swift
//  BankingApp
//
//  Created by Sivaji Palla on 19/12/26.
//


import Foundation

struct Customer: Codable, Identifiable {
    let id: Int
    let name: String
    let username: String
    let email: String
}
