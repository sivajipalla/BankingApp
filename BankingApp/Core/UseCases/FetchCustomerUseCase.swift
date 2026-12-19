//
//  FetchCustomerUseCase.swift
//  BankingApp
//
//  Created by Sivaji Palla on 19/12/26.
//

import Foundation

protocol FetchCustomerUseCase {
    func execute() async throws -> Customer
}

struct DefaultFetchCustomerUseCase: FetchCustomerUseCase {
    private let repository: CustomerRepository

    init(repository: CustomerRepository) {
        self.repository = repository
    }

    func execute() async throws -> Customer {
        try await repository.fetchCustomer()
    }
}
