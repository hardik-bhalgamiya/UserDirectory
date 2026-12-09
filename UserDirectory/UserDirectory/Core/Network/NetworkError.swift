//
//  NetworkError.swift
//  UserDirectory
//
//  Created by Hardik Bhalgamiya on 09/12/26.
//

import Foundation


enum NetworkError: LocalizedError, Sendable {

    case invalidResponse
    case unacceptableStatusCode(Int)
    case decodingFailed(String)

    var errorDescription: String? {

        switch self {

        case .invalidResponse:
            return "Invalid server response."

        case .unacceptableStatusCode(let code):
            return "Server returned status code: \(code)"

        case .decodingFailed(let message):
            return "Unable to decode response: \(message)"
        }
    }
}
