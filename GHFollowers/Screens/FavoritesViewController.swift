//
//  FavoritesViewController.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 8/23/24.
//

import UIKit

class FavoritesViewController: GFDataLoadingViewController {
    
    let tableView = UITableView()
    var favorites: [Follower] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        
        configureViewController()
        configureTableView()
    }
    
    
    // viewDidLoad() gets called only once. viewWillAppear() allows refreshing of the view everytime a new favorite is added
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        getFavorites()
    }
    
    // Using Apple's default empty view
    override func updateContentUnavailableConfiguration(using state: UIContentUnavailableConfigurationState) {
        if favorites.isEmpty{
            var config = UIContentUnavailableConfiguration.empty()
            config.image = .init(systemName: "star.fill")
            config.text = "No Favorites"
            config.secondaryText = "Add people you admire to your favorite's list"
            contentUnavailableConfiguration = config
        } else {
            contentUnavailableConfiguration = nil
        }
    }
    
    // View controller appearance
    func configureViewController() {
        view.backgroundColor = .systemBackground
        title = "Favorites"
        navigationController?.navigationBar.prefersLargeTitles = true
    }
    
    // configuring the table view(List of favorites)
    func configureTableView() {
        view.addSubview(tableView)
        tableView.frame      = view.bounds
        tableView.rowHeight  = 80
        tableView.register(FavoriteTableViewCell.self, forCellReuseIdentifier: FavoriteTableViewCell.reuseId)
        tableView.delegate   = self
        tableView.dataSource = self
    }
    
    // Getting favorites to the view
    func getFavorites() {

        PersistenceManager.retrieveFavorites { [weak self] result in
            guard let self = self else {return}
            
            switch result {
                case .success(let favorites):
                    self.updateUI(with: favorites)
                    
                case .failure(let error):
                    DispatchQueue.main.async {
                        self.presentGFAlert(title: "Error", message: error.rawValue, buttonTitle: "OK")
                    }
            }
        }
    }
    
    // Adding favorites. Using my custom empty state view
    /*func updateUI(with favorites: [Follower]){
        
        if favorites.isEmpty {
            self.showEmptyState(with: "You don't have any favorite yet", in: self.view)
        } else {
            self.favorites = favorites
            DispatchQueue.main.async {
                self.tableView.reloadData()
                self.view.bringSubviewToFront(self.tableView)
            }
        }
    }*/
    
    // Using Apples empty state view
    func updateUI(with favorites: [Follower]){
        
        self.favorites = favorites
        setNeedsUpdateContentUnavailableConfiguration()// When the empty state is needed. It Knows when to be used so it does not need favorites.empty
        
        DispatchQueue.main.async {
            self.tableView.reloadData()
            self.view.bringSubviewToFront(self.tableView)
        }
    }

}

extension FavoritesViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return favorites.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: FavoriteTableViewCell.reuseId) as! FavoriteTableViewCell
        let favorite = favorites[indexPath.row]
        cell.set(favorite: favorite)
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let favorite = favorites[indexPath.row]
        let destinationVC = FollowerListViewController(userName: favorite.login)
        
        navigationController?.pushViewController(destinationVC, animated: true)
    }
    
    // Swipe to delete functionality
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        
        guard editingStyle == .delete else {return}
        let favorite = favorites[indexPath.row]
        
        PersistenceManager.updateWith(favorite: favorite, actionType: .remove) { [weak self] error in
            guard let self else {return}
            
            // Removing the favorites
            guard let error else {
                self.favorites.remove(at: indexPath.row)
                tableView.deleteRows(at: [indexPath], with: .left)
                // Showing the empty state view if all the favorites are removed
                if self.favorites.isEmpty {
                    setNeedsUpdateContentUnavailableConfiguration() // Apples custom empty state
                    // self.showEmptyState(with: "You don't have any favorite yet", in: self.view) // Custom empty state view
                }
                // setNeedsUpdateContentUnavailableConfiguration() // Since it knows when to update it doesn't necessarily need the if statement condition
                return
            }
            DispatchQueue.main.async {
                self.presentGFAlert(title: "Unable to remove", message: error.rawValue, buttonTitle: "OK")
            }
            
        }
    }
    
}
