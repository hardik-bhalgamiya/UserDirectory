//
//  AppContainer.swift
//  UserDirectory
//
//  Created by Hardik Bhalgamiya on 09/12/26.
//

import Foundation


final class AppContainer {

    private let userRepository: UserRepositoryProtocol

    init() {
        let apiService = APIService()
        self.userRepository = UserRepository(
            apiService: apiService
        )
    }

    @MainActor
    func makeUserListViewModel() -> UserListViewModel {
        UserListViewModel(
            repository: userRepository
        )
    }
}
