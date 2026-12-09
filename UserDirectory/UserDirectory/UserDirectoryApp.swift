//
//  UserDirectoryApp.swift
//  UserDirectory
//
//  Created by Hardik Bhalgamiya on 09/12/26.
//

import SwiftUI

@main
struct UserDirectoryApp: App {
    
    private let container = AppContainer()

    var body: some Scene {
            WindowGroup {
                UserListView(
                    viewModel: container.makeUserListViewModel()
                )
            }
        }
}
