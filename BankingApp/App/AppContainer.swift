//
//  AppContainer.swift
//  BankingApp
//
//  Created by Sivaji Palla on 19/12/26.
//


import Foundation
import Observation

@Observable
@MainActor
final class AppContainer {

    let sessionStore: SessionStore
    let customerRepository: CustomerRepository
    let fetchCustomerUseCase: FetchCustomerUseCase

    init(
        sessionStore: SessionStore? = nil,
        customerRepository: CustomerRepository? = nil
    ) {
        self.sessionStore = sessionStore ?? SessionStore()

        let repository = customerRepository ?? DefaultCustomerRepository()
        self.customerRepository = repository
        self.fetchCustomerUseCase = DefaultFetchCustomerUseCase(
            repository: repository
        )
    }
}
