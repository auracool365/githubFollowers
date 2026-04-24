//
//  GFAvatarImage.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 9/6/24.
//

import UIKit

class GFAvatarImage: UIImageView {
    let cache = NetworkManager.shared.cache
    let placeholderImage = Images.avatarPlaceholder

    override init(frame: CGRect) {
        super.init(frame: frame)
        configure()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configure() {
        layer.cornerRadius = 10
        clipsToBounds = true
        image = placeholderImage
        
        
        
        translatesAutoresizingMaskIntoConstraints = false
    }
    
        // Download image
    func downloadImages(fromURL url: String) {
        Task {
            image = await NetworkManager.shared.downloadImage(from: url) ?? placeholderImage
        }
            // Old download image use
        /*NetworkManager.shared.downloadImage(from: url) { [weak self] image in
         guard let self = self else {return}
         DispatchQueue.main.async {
         self.image = image
         }
         }*/
    }
    // Same Old download image
    // Image network call can also be done inside the image view. The syntax is quite different from the downloadImage() in Network Manager
    /*func downloadImage(from urlString: String) {
        
        let cachedKey = NSString(string: urlString)
        // Checking the cache for the image to be returned without redownloading again
        if let image = cache.object(forKey: cachedKey) {
            self.image = image
            return
        }
        
        // Downloading images
        guard let url = URL(string: urlString) else {
            return
        }
        
        let task = URLSession.shared.dataTask(with: url) { [weak self] data, response, error in
            guard let self = self else {
                return
            }
            
            if error != nil {
                return
            }
            
            guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
                return
            }
            
            guard let data = data else {
                return
            }
            
            guard let image = UIImage(data: data) else {
                return
            }
            // Storing the image in the cache
            self.cache.setObject(image, forKey: cachedKey)
            
            // Going to the main thread and populating the views with the images
            DispatchQueue.main.async {
                self.image = image
            }
        }
        
        task.resume()
    }*/

}
