//
//  HomeViewModel.swift
//  BankingApp
//
//  Created by Sivaji Palla on 19/12/26.
//


import Foundation
import Observation

@Observable
@MainActor
final class HomeViewModel {

    var customer: Customer?
    var accounts = BankAccount.mockAccounts

    var isLoading = false
    var errorMessage: String?

    private let fetchCustomerUseCase: FetchCustomerUseCase
    private var hasAttemptedLoad = false

    init(useCase: FetchCustomerUseCase) {
        self.fetchCustomerUseCase = useCase
    }

    func loadCustomer(forceRefresh: Bool = false) async {

        guard !isLoading else { return }

        if hasAttemptedLoad && !forceRefresh {
            return
        }

        hasAttemptedLoad = true
        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        do {
            customer = try await fetchCustomerUseCase.execute()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
