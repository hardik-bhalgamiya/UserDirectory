//
//  APIServiceProtocol.swift
//  UserDirectory
//
//  Created by Hardik Bhalgamiya on 09/12/26.
//

import Foundation

protocol APIServiceProtocol : Sendable {
    func request<T: Decodable & Sendable>(_ request : URLRequest) async throws -> T
}
