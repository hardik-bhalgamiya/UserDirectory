//
//  User.swift
//  UserDirectory
//
//  Created by Hardik Bhalgamiya on 09/12/26.
//

import Foundation

struct User: Identifiable, Sendable {

    let id: Int
    let firstName: String
    let lastName: String
    let email: String
    let image: String
    let companyTitle: String

    var fullName: String {
        "\(firstName) \(lastName)"
    }
}
