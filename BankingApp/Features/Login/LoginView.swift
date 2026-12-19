//
//  LoginView.swift
//  BankingApp
//
//  Created by Sivaji Palla on 19/12/26.
//


import SwiftUI


struct LoginView: View {

    private enum LoginField {
        case username
        case password
    }

    @State private var viewModel: LoginViewModel
    @FocusState private var focusedField: LoginField?
    
    init(sessionStore: SessionStore) {
        _viewModel = State(
            initialValue: LoginViewModel(
                sessionStore: sessionStore
            )
        )
    }
    
    var body: some View {
        
        VStack(spacing: 24) {
            
            Spacer()
            
            Image(systemName: "building.columns.fill")
                .font(.largeTitle)
                .foregroundStyle(.blue)
                .accessibilityLabel("Banking logo")
            
            Text("My Banking")
                .font(.largeTitle.bold())
            
            VStack(spacing: 16) {
                
                TextField("Username", text: $viewModel.username)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .focused($focusedField, equals: .username)
                    .submitLabel(.next)
                    .onSubmit {
                        focusedField = .password
                    }
                    .accessibilityLabel("Username")
                    .accessibilityIdentifier("usernameField")
                    .padding()
                    .background(.gray.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                
                SecureField("Password", text: $viewModel.password)
                    .focused($focusedField, equals: .password)
                    .submitLabel(.done)
                    .onSubmit {
                        focusedField = nil
                        _ = viewModel.login()
                    }
                    .accessibilityLabel("Password")
                    .accessibilityIdentifier("passwordField")
                    .padding()
                    .background(.gray.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                
                if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundStyle(.red)
                        .font(.footnote)
                }
                
                Button {
                    focusedField = nil
                    _ = viewModel.login()
                } label: {
                    Text("Login")
                        .fontWeight(.semibold)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(.blue)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                }
                .accessibilityIdentifier("loginButton")
            }

            Spacer()
            
            Text("Demo: testuser / Password123")
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .padding(24)
    }
}
