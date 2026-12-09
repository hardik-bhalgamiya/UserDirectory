//
//  UserRepositoryProtocol.swift
//  UserDirectory
//
//  Created by Hardik Bhalgamiya on 09/12/26.
//

import Foundation

protocol UserRepositoryProtocol : Sendable {
    
    func fetchUser() async throws -> [User]
    
}
