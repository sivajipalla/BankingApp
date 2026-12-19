//
//  CustomerRepository.swift
//  BankingApp
//
//  Created by Sivaji Palla on 19/12/26.
//


import Foundation

protocol CustomerRepository {
    func fetchCustomer() async throws -> Customer
}

struct DefaultCustomerRepository: CustomerRepository {

    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func fetchCustomer() async throws -> Customer {

        guard let url = URL(
            string: "https://jsonplaceholder.typicode.com/users"
        ) else {
            throw APIError.invalidURL
        }

        #if DEBUG
        print("[CustomerRepository] Request: GET \(url.absoluteString)")
        #endif

        let (data, response) = try await session.data(from: url)

        #if DEBUG
        if let httpResponse = response as? HTTPURLResponse {
            print("[CustomerRepository] Response status: \(httpResponse.statusCode)")
            print("[CustomerRepository] Response headers: \(httpResponse.allHeaderFields)")
        } else {
            print("[CustomerRepository] Response: non-HTTP response")
        }

        let responseBody = String(data: data, encoding: .utf8) ?? "<non-UTF8 response body>"
        print("[CustomerRepository] Response body:\n\(responseBody)")
        #endif

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw APIError.invalidResponse
        }

        let customers = try JSONDecoder().decode(
            [Customer].self,
            from: data
        )

        guard let customer = customers.first else {
            throw APIError.noCustomerFound
        }

        return customer
    }
}
