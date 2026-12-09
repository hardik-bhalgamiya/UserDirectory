//
//  UserRepository.swift
//  UserDirectory
//
//  Created by Hardik Bhalgamiya on 09/12/26.
//

import Foundation

final class UserRepository : UserRepositoryProtocol {
    
    let apiService: any APIServiceProtocol

    init(apiService: any APIServiceProtocol) {
        self.apiService = apiService
    }
   
    func fetchUser() async throws -> [User] {
        
        guard let url = URL(string: "https://dummyjson.com/users") else {
            throw URLError(.badURL)
        }
        
        let request = URLRequest(url: url)
        
        let response: UserResponseDTO = try await apiService.request(request)
            
        
        return response.users.map { dto in
            dto.toDomain()
            
        }
    }
    
    
}

