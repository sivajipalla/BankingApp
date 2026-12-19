//
//  HomeView.swift
//  BankingApp
//
//  Created by Sivaji Palla on 19/12/26.
//


import SwiftUI

struct HomeView: View {

    @Environment(AppContainer.self) private var container

    @State private var viewModel: HomeViewModel

    init(viewModel: HomeViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {

        NavigationStack {

            ScrollView {

                VStack(alignment: .leading, spacing: 20) {

                    Text("Account Summary")
                        .font(.largeTitle.bold())

                    customerSection

                    Text("My Accounts")
                        .font(.title2.bold())

                    ForEach(viewModel.accounts) { account in
                        NavigationLink {
                            AccountDetailView(account: account)
                        } label: {
                            AccountCardView(account: account)
                        }
                        .buttonStyle(.plain)
                        .accessibilityHint("Opens account details")
                    }
                }
                .padding()
                .padding(.bottom, 96)
            }
            .navigationTitle("My Banking")
            .refreshable {
                await viewModel.loadCustomer(forceRefresh: true)
            }
            .task {
                await viewModel.loadCustomer()
            }
        }
    }

    @ViewBuilder
    private var customerSection: some View {

        if viewModel.isLoading && viewModel.customer == nil {

            ProgressView("Loading customer information...")
                .frame(maxWidth: .infinity)
                .padding()

        } else if let error = viewModel.errorMessage {

            VStack(spacing: 12) {

                Image(systemName: "exclamationmark.triangle")
                    .font(.largeTitle)
                    .foregroundStyle(.orange)

                Text(error)
                    .multilineTextAlignment(.center)

                Button("Retry") {
                    Task {
                        await viewModel.loadCustomer(forceRefresh: true)
                    }
                }
                .buttonStyle(.borderedProminent)
            }
            .frame(maxWidth: .infinity)
            .padding()

        } else if let customer = viewModel.customer {

            VStack(alignment: .leading, spacing: 8) {

                Text("Welcome back!")
                    .font(.title3)

                Text(customer.name)
                    .font(.title2.bold())

                Text("@\(customer.username)")
                    .foregroundStyle(.secondary)

                Text(customer.email)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(.gray.opacity(0.08))
            .clipShape(RoundedRectangle(cornerRadius: 14))
        }
    }
}
