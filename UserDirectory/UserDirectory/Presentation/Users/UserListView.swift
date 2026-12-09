//
//  UserListView.swift
//  UserDirectory
//
//  Created by Hardik Bhalgamiya on 09/12/26.
//

import SwiftUI

struct UserListView: View {

    @StateObject private var viewModel: UserListViewModel

    init(viewModel: UserListViewModel) {
        _viewModel = StateObject(
            wrappedValue: viewModel
        )
    }

    var body: some View {

        NavigationStack {
            Group {

                if viewModel.isLoading {
                    ProgressView("Loading users...")

                } else if let error = viewModel.errorMessage {
                    VStack(spacing: 12) {
                        Text(error)
                            .foregroundStyle(.red)

                        Button("Retry") {
                            Task {
                                await viewModel.fetchUsers()
                            }
                        }
                    }

                } else {
                    List(viewModel.users) { user in
                        HStack(spacing: 12) {

                            AsyncImage(url: URL(string: user.image)) { image in
                                image
                                    .resizable()
                                    .scaledToFill()
                            } placeholder: {
                                ProgressView()
                            }
                            .frame(width: 55, height: 55)
                            .clipShape(Circle())

                            VStack(alignment: .leading, spacing: 5) {
                                Text("\(user.firstName) \(user.lastName)")
                                    .font(.headline)

                                Text(user.email)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .padding(.vertical, 5)
                    }
                }
            }
            .navigationTitle("User Directory")
        }
        .task {
            await viewModel.fetchUsers()
        }
    }
}
