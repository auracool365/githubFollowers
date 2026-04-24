//
//  NetworkManager.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 8/30/24.
//

import UIKit

class NetworkManager {
    static let shared = NetworkManager()
    private let baseUrl = "https://api.github.com/users/"
    let cache = NSCache<NSString, UIImage>()
    let decoder = JSONDecoder()
    
    private init(){
     // decoder.keyDecodingStrategy = .convertFromSnakeCase // used only if properties are initialized in Camel-Case else the program breaks
        decoder.dateDecodingStrategy = .iso8601 // Receives the date as date not string
    }
    
        // Async/Await since swift 5.5
    func getFollowers(for username: String, page: Int) async throws -> [Follower]{
        let endpoint = baseUrl + "\(username)/followers?per_page=100&page=\(page)"
        
        guard let url = URL(string: endpoint) else {
            throw GFError.invalidUserName
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
            throw GFError.invalidResponse
        }
        
        do {
            let followers = try decoder.decode([Follower].self, from: data)
            return followers
        } catch {
            throw GFError.invalidData
        }
    }
    
        // Old technique for the network call before Asyn/Await
    // to use built in documentation for user function like below, click on the function name and press command + option + /
        /// Receives the data and also checks if the data received is valid
        /// - Parameters:
        ///   - username: user name as it appears on the follower cell
        ///   - page: the page where the user appears. Since all the data can not appear at once, so, it loads a page of 100 users each time
        ///   - completed: the data recieved is valid and it is a success
    
    /*func getFollowers(for username: String, page: Int, completed: @escaping(Result<[Follower], GFError>) -> Void){
        let endpoint = baseUrl + "\(username)/followers?per_page=100&page=\(page)"
        
        guard let url = URL(string: endpoint) else {
            completed(.failure(.invalidUserName))
            
            return
        }
        
        let task = URLSession.shared.dataTask(with: url) {data, response, error in
            
            if let _ = error{
                completed(.failure(.unableToComplete))
                return
            }
            
            guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
                completed(.failure(.invalidResponse))
                return
            }
            
            guard let data = data else {
                completed(.failure(.invalidData))
                return
            }
            
            do {
                let decoder = JSONDecoder()
                // decoder.keyDecodingStrategy = .convertFromSnakeCase // used only if properties are initialized in Camel-Case else the program breaks
                let followers = try decoder.decode([Follower].self, from: data)
                completed(.success(followers))
            } catch {
                completed(.failure(.invalidData))
            }
        }
        
        task.resume()
    }*/
    
    // Get user for the modal screen
    func getUserInfo(for username: String) async throws -> User {
        let endpoint = baseUrl + "\(username)"
        
        guard let url = URL(string: endpoint) else {
            throw GFError.invalidUserName
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
            throw GFError.invalidResponse
        }
        
        do {
            let user = try decoder.decode(User.self, from: data)
            return user
        } catch {
            throw GFError.invalidData
        }
    }
    
    
    // downloading Images
    // Throws is needed if there will be error, but in this case no error  is thrown so unlike with the other functions, async is not needed
    func downloadImage(from urlString: String) async -> UIImage? {
        
        let cachedKey = NSString(string: urlString)
            // Checking the cache for the image to be returned without redownloading again
        if let image = cache.object(forKey: cachedKey) {
            return image
        }
            // Downloading images
        guard let url = URL(string: urlString) else {
            return nil
        }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            guard let image = UIImage(data: data) else {
                return nil
            }
            cache.setObject(image, forKey: cachedKey)
            return image
        } catch {
            return nil
        }
    }
    
    /*
     func downloadImage(from urlString: String, completed: @escaping(UIImage?) -> Void) {
         
         let cachedKey = NSString(string: urlString)
         // Checking the cache for the image to be returned without redownloading again
         if let image = cache.object(forKey: cachedKey) {
             completed(image)
             return
         }
         
         // Downloading images
         guard let url = URL(string: urlString) else {
             completed(nil)
             return
         }
         
         let task = URLSession.shared.dataTask(with: url) { [weak self] data, response, error in
             // Since they all return the same value, there is no need for repetition like the other functions above where cases are handled individually
             guard let self = self,
                     error == nil,
                     let response = response as? HTTPURLResponse, response.statusCode == 200,
                     let data = data,
                     let image = UIImage(data: data) else {
                 completed(nil)
                 return
             }
                     
             // Storing the image in the cache
             self.cache.setObject(image, forKey: cachedKey)
             
             completed(image)
         }
         
         task.resume()
     }
     */
}
