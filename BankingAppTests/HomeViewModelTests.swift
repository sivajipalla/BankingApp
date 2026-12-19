//
//  HomeViewModelTests.swift
//  BankingApp
//
//  Created by Sivaji Palla on 19/12/26.
//


import XCTest
@testable import BankingApp

struct MockCustomerRepository: CustomerRepository {

    var shouldFail = false

    func fetchCustomer() async throws -> Customer {

        if shouldFail {
            throw APIError.invalidResponse
        }

        return Customer(
            id: 1,
            name: "John Doe",
            username: "johndoe",
            email: "john@example.com"
        )
    }
}

struct MockFetchCustomerUseCase: FetchCustomerUseCase {

    let repository: CustomerRepository

    func execute() async throws -> Customer {
        try await repository.fetchCustomer()
    }
}

@MainActor
final class CountingCustomerRepository: CustomerRepository {

    private(set) var fetchCount = 0

    func fetchCustomer() async throws -> Customer {
        fetchCount += 1
        return Customer(
            id: 1,
            name: "John Doe",
            username: "johndoe",
            email: "john@example.com"
        )
    }
}

@MainActor
final class HomeViewModelTests: XCTestCase {

    func testCustomerFetchSuccessfully() async {

        let repository = MockCustomerRepository()
        let useCase = MockFetchCustomerUseCase(repository: repository)
        let viewModel = HomeViewModel(useCase: useCase)

        await viewModel.loadCustomer()

        XCTAssertNotNil(viewModel.customer)
        XCTAssertEqual(viewModel.customer?.name, "John Doe")
        XCTAssertEqual(viewModel.customer?.email, "john@example.com")
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertNil(viewModel.errorMessage)
    }

    func testCustomerFetchFailure() async {

        let repository = MockCustomerRepository(shouldFail: true)
        let useCase = MockFetchCustomerUseCase(repository: repository)
        let viewModel = HomeViewModel(useCase: useCase)

        await viewModel.loadCustomer()

        XCTAssertNil(viewModel.customer)
        XCTAssertNotNil(viewModel.errorMessage)
        XCTAssertFalse(viewModel.isLoading)
    }

    func testCustomerIsNotRefetchedWhenSwitchingTabs() async {

        let repository = CountingCustomerRepository()
        let useCase = MockFetchCustomerUseCase(repository: repository)
        let viewModel = HomeViewModel(useCase: useCase)

        await viewModel.loadCustomer()
        await viewModel.loadCustomer()

        let firstFetchCount = repository.fetchCount
        XCTAssertEqual(firstFetchCount, 1)

        await viewModel.loadCustomer(forceRefresh: true)

        let secondFetchCount = repository.fetchCount
        XCTAssertEqual(secondFetchCount, 2)
    }
}
