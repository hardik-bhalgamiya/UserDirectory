//
//  User.swift
//  UserDirectory
//
//  Created by Hardik Bhalgamiya on 09/12/26.
//

import Foundation


struct UserDTO: Decodable, Identifiable , Sendable{

    let id: Int
    let firstName: String
    let lastName: String
    let email: String
    let image: String
    let company: CompanyDTO

    var fullName: String {
        "\(firstName) \(lastName)"
    }
    
    func toDomain() -> User {

            User(
                id: id,
                firstName: firstName,
                lastName: lastName,
                email: email,
                image: image,
                companyTitle: company.title
            )
        }
}


