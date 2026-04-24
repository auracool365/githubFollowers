//
//  User.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 8/30/24.
//

import Foundation

// instance variables names MUST match what is coming from the api
// variables tagged optionals(?) are done because those properties may not be available
struct User: Codable {
    let login: String
    let avatar_url: String
    var name: String?
    var location: String?
    var bio: String?
    let public_repos: Int
    let public_gists: Int
    let html_url: String
    let following: Int
    let followers: Int
    let created_at: Date // It should be of type String if the String extension conversions for date will be used instead
    
}
