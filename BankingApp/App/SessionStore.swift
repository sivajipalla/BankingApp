//
//  SessionStore.swift
//  BankingApp
//
//  Created by Sivaji Palla on 19/12/26.
//


import Foundation
import Observation

@Observable
@MainActor
final class SessionStore {

    var isLoggedIn = false

    func login() {
        isLoggedIn = true
    }

    func logout() {
        isLoggedIn = false
    }
}
