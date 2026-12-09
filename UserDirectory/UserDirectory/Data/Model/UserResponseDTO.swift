//
//  UserResponse.swift
//  UserDirectory
//
//  Created by Hardik Bhalgamiya on 09/12/26.
//

import Foundation

struct UserResponseDTO: Decodable, Sendable {
    let users: [UserDTO]
    let total: Int
    let skip: Int
    let limit: Int
}
