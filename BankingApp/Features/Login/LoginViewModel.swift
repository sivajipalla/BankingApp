//
//  LoginViewModel.swift
//  BankingApp
//
//  Created by Sivaji Palla on 19/12/26.
//


import Foundation
import Observation

@Observable
@MainActor
final class LoginViewModel {

    var username = ""
    var password = ""
    var errorMessage: String?

    private let sessionStore: SessionStore

    init(sessionStore: SessionStore) {
        self.sessionStore = sessionStore
    }

    func login() -> Bool {

        errorMessage = nil

        guard !username.trimmingCharacters(
            in: .whitespacesAndNewlines
        ).isEmpty else {
            errorMessage = "Please enter username."
            return false
        }

        guard !password.isEmpty else {
            errorMessage = "Please enter password."
            return false
        }

        guard username == "testuser",
              password == "Password123" else {
            errorMessage = "Invalid username or password."
            return false
        }

        sessionStore.login()
        return true
    }
}
