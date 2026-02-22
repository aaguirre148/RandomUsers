//
//  UserFetchingClient.swift
//  RandomUsers
//
//  Created by Adrian Aguirre on 21/12/25.
//
import Foundation

struct UserFetchingClient {
  static private let url = URL(string: "https://randomuser.me/api/?results=10&format=pretty")!

  static func getUsers() async throws -> [User] {
    async let (data, _) = URLSession.shared.data(from: url)
    let response = try await JSONDecoder().decode(Response.self, from: data)
      return response.users
  }
}
