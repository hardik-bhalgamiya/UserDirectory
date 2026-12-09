//
//  APIService.swift
//  UserDirectory
//
//  Created by Hardik Bhalgamiya on 09/12/26.
//

import Foundation

final class APIService : APIServiceProtocol {
    
    func request<T>(_ request: URLRequest) async throws -> T where T : Decodable, T : Sendable {
        
        // step 1 Execute api request
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        
        // step 2 validate Http response
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        
        // Step 3: Validate status code
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.unacceptableStatusCode(httpResponse.statusCode)
        }

        // Step 4: Decode JSON
        do {
            let decodeResponse = try JSONDecoder().decode(T.self, from: data)
            return decodeResponse
        }
        catch let error as DecodingError {
            throw NetworkError.decodingFailed(
                error.localizedDescription
            )
        }
        
    }
    
    
}
