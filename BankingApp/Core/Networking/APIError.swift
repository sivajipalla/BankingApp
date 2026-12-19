//
//  APIError.swift
//  BankingApp
//
//  Created by Sivaji Palla on 19/12/26.
//


import Foundation

enum APIError: LocalizedError {
    case invalidURL
    case invalidResponse
    case noCustomerFound

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid API URL."

        case .invalidResponse:
            return "Unable to retrieve customer information."

        case .noCustomerFound:
            return "No customer information found."
        }
    }
}
