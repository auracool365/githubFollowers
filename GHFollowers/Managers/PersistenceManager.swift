//
//  PersistenceManager.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 10/6/24.
//

import Foundation

enum PersistenceActionType {
    case add
    case remove
}

enum PersistenceManager {
    
    static private let defaults = UserDefaults.standard
    
    enum Keys {
        static let favorite = "favorites"
    }
    
    // Adding to and removing from favorites
    static func updateWith(favorite: Follower, actionType: PersistenceActionType, completed: @escaping(GFError?) -> Void) {
        
        retrieveFavorites {result in
            
            switch result {
                    
                case .success(var favorites):
                    
                    switch actionType {
                        case .add:
                            guard !favorites.contains(favorite) else {
                                completed(.alreadyInFavorite)
                                return
                            }
                            favorites.append(favorite)
                            
                        case .remove:
                            favorites.removeAll { $0.login == favorite.login }
                    }
                    
                    completed(saveFavorites(favorites: favorites))
                    
                case .failure(let error):
                    completed(error)
            }
        }
    }
    
    // retrieving favorites
    static func retrieveFavorites(completed: @escaping(Result<[Follower], GFError>) -> Void) {
        
        guard let favoritesData = defaults.object(forKey: Keys.favorite) as? Data else {
            completed(.success([]))
            return
        }
        
        do {
            let decoder = JSONDecoder()
            let favorites = try decoder.decode([Follower].self, from: favoritesData)
            completed(.success(favorites))
        } catch {
            completed(.failure(.unableToAddFavorite))
        }
        
    }
    
    // Saving favorites
    static func saveFavorites(favorites: [Follower]) -> GFError? {
        do{
            let encoder = JSONEncoder()
            let encodedFavorites = try encoder.encode(favorites)
            defaults.set(encodedFavorites, forKey: Keys.favorite)
            return nil
        } catch {
            return .unableToAddFavorite
        }
    }
    
}
