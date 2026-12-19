//
//  Untitled.swift
//  BankingApp
//
//  Created by Sivaji Palla on 19/12/26.
//


import SwiftUI

struct MainTabView: View {

    private enum Tab: Hashable {
        case home
        case payments
        case cards
        case profile
    }

    @State private var selectedTab: Tab = .home
    @State private var homeViewModel: HomeViewModel

    init(useCase: FetchCustomerUseCase) {
        _homeViewModel = State(
            initialValue: HomeViewModel(useCase: useCase)
        )
    }

    var body: some View {

        TabView(selection: $selectedTab) {

            HomeView(viewModel: homeViewModel)
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(Tab.home)

            PaymentsView()
                .tabItem {
                    Label("Payments", systemImage: "arrow.left.arrow.right")
                }
                .tag(Tab.payments)

            CardsView()
                .tabItem {
                    Label("Cards", systemImage: "creditcard.fill")
                }
                .tag(Tab.cards)

            ProfileView(viewModel: homeViewModel)
                .tabItem {
                    Label("Profile", systemImage: "person.fill")
                }
                .tag(Tab.profile)
        }
        .tint(.blue)
    }
}
