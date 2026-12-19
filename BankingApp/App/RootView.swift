//
//  RootView.swift
//  BankingApp
//
//  Created by Sivaji Palla on 19/12/26.
//


import SwiftUI

struct RootView: View {

    @Environment(AppContainer.self) private var container
    @State private var isAppReady = false

    var body: some View {
        Group {
            if !isAppReady {
                SplashView()
            } else if container.sessionStore.isLoggedIn {
                MainTabView(useCase: container.fetchCustomerUseCase)
            } else {
                LoginView(sessionStore: container.sessionStore)
            }
        }
        .animation(.easeInOut(duration: 0.25), value: isAppReady)
        .task {
            guard !Task.isCancelled else { return }

            withAnimation(.easeInOut(duration: 0.25)) {
                isAppReady = true
            }
        }
    }
}
