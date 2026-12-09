//
//  UserListViewModel.swift
//  UserDirectory
//
//  Created by Hardik Bhalgamiya on 09/12/26.
//


import Foundation
import Combine

@MainActor
final class UserListViewModel: ObservableObject {

    // MARK: - Published Properties

    @Published private(set) var users: [User] = []
    @Published private(set) var isLoading: Bool = false
    @Published private(set) var errorMessage: String?

    // MARK: - Dependencies

    private let repository: UserRepositoryProtocol

    // MARK: - Initializer

    init(repository: UserRepositoryProtocol) {
        self.repository = repository
    }

    // MARK: - Fetch Users

    func fetchUsers() async {

        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        do {
            users = try await repository.fetchUser()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
