//
//  GFTabBarController.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 10/11/24.
//

import UIKit

class GFTabBarController: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()

        UITabBar.appearance().tintColor  = .systemTeal
        viewControllers                  = [createsSearchNavigationController(), createFavoriteNavigationController()]
    }
    
        // Creating and customizing the search and favorite view controllers for the Navigation Controller
        // 1
        func createsSearchNavigationController () -> UINavigationController {
            let searchVC = SearchViewController()
            searchVC.title = "Search"
            searchVC.tabBarItem = UITabBarItem(tabBarSystemItem: .search, tag: 0) // tag: represents the index of the view controller in tab bar
            
            return UINavigationController(rootViewController: searchVC)
        }
        
        // 2
        func createFavoriteNavigationController () -> UINavigationController {
            let favoriteVC = FavoritesViewController()
            favoriteVC.title = "Favorites"
            favoriteVC.tabBarItem = UITabBarItem(tabBarSystemItem: .favorites, tag: 1)
            
            return UINavigationController(rootViewController: favoriteVC)
        }


}
