//
//  LoginViewModelTests.swift
//  BankingApp
//
//  Created by Sivaji Palla on 19/12/26.
//


import XCTest
@testable import BankingApp

@MainActor
final class LoginViewModelTests: XCTestCase {

    func testValidCredentialsLoginSuccessfully() {

        let session = SessionStore()
        let viewModel = LoginViewModel(sessionStore: session)

        viewModel.username = "testuser"
        viewModel.password = "Password123"

        let result = viewModel.login()

        XCTAssertTrue(result)
        XCTAssertTrue(session.isLoggedIn)
        XCTAssertNil(viewModel.errorMessage)
    }

    func testInvalidCredentialsReturnError() {

        let session = SessionStore()
        let viewModel = LoginViewModel(sessionStore: session)

        viewModel.username = "wronguser"
        viewModel.password = "wrongpassword"

        let result = viewModel.login()

        XCTAssertFalse(result)
        XCTAssertFalse(session.isLoggedIn)

        XCTAssertEqual(
            viewModel.errorMessage,
            "Invalid username or password."
        )
    }

    func testEmptyUsernameReturnsError() {

        let session = SessionStore()
        let viewModel = LoginViewModel(sessionStore: session)

        viewModel.username = ""
        viewModel.password = "Password123"

        XCTAssertFalse(viewModel.login())
        XCTAssertEqual(
            viewModel.errorMessage,
            "Please enter username."
        )
    }
}
