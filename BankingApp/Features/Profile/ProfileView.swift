//
//  ProfileView.swift
//  BankingApp
//
//  Created by Sivaji Palla on 19/12/26.
//


import SwiftUI

struct ProfileView: View {

    @Environment(AppContainer.self) private var container
    @State private var viewModel: HomeViewModel

    init(viewModel: HomeViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {

        NavigationStack {

            Group {

                if let customer = viewModel.customer {

                    Form {
                        Section("Customer Information") {
                            LabeledContent("Name", value: customer.name)
                            LabeledContent("Username", value: customer.username)
                            LabeledContent("Email", value: customer.email)
                        }
                    }

                } else if viewModel.isLoading {

                    ProgressView("Loading profile...")

                } else {

                    ContentUnavailableView(
                        "Profile unavailable",
                        systemImage: "person.crop.circle"
                    )
                }
            }
            .navigationTitle("Profile")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Logout") {
                        container.sessionStore.logout()
                    }
                }
            }
            .task {
                await viewModel.loadCustomer()
            }
        }
    }
}
