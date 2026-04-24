//
//  GFError.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 9/5/24.
//

import Foundation

enum GFError: String, Error {
    case invalidUserName   = "This username started an invalid request. Please try again"
    case unableToComplete  = "Unable to connect. Please check your data connection."
    case invalidResponse   = "Invalid response from the server. Please try again"
    case invalidData       = "Data received from the server is invalid. Please try again"
    case unableToAddFavorite = "Unable to add favorite, please try again."
    case alreadyInFavorite   = "This user is already in your favorite."
}
