//
//  FollowerListViewController.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 8/24/24.
//

import UIKit

class FollowerListViewController: GFDataLoadingViewController {
    
    // enums are hashable by default 
    enum Section {
        case main
    }
    
    var page = 1
    var isSearching = false
    var isLoadingMoreFollowers = false
    var hasMoreFollower = true
    var username: String!
    var followers: [Follower] = []
    var filteredFollowers: [Follower] = [] // Holds followers as they are filthered during searching based on username input into the search bar
    var collectionView: UICollectionView!
    var dataSource: UICollectionViewDiffableDataSource<Section, Follower>!
    
    // Custom constructor
    init(userName: String) {
        super.init(nibName: nil, bundle: nil)
        
        self.username = userName
        title = userName
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureViewController()
        configureCollectionView()
        configureSearchcontroller()
        getFollowers(userName: username, pages: page)
        configureDataSource()
    }
    
    // Keeps the navigation title in place
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: true)
    }
    
    // Using Apple's default empty view
    override func updateContentUnavailableConfiguration(using state: UIContentUnavailableConfigurationState) {
        if followers.isEmpty && !isLoadingMoreFollowers{
            var configuration = UIContentUnavailableConfiguration.empty()
            configuration.image = .init(systemName: "person.3.fill")
            configuration.text = "No follower"
            configuration.secondaryText = "Follow " + username + " if you share same interests"
            contentUnavailableConfiguration = configuration
        }else {
            contentUnavailableConfiguration = nil
        }
    }
    
    // configure view controller
    func configureViewController(){
        view.backgroundColor = .systemBackground
        navigationController?.navigationBar.prefersLargeTitles = true
        
        let addButton                       = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(addButtonTapped))
        navigationItem.rightBarButtonItem   = addButton
    }
    
    // configure Collection view to bring followers
    func configureCollectionView() {
        collectionView = UICollectionView(frame: view.bounds, collectionViewLayout: UIHelper.createThreeFlowLayout(in: view))
        view.addSubview(collectionView)
        collectionView.delegate = self
        collectionView.backgroundColor = .systemBackground
        collectionView.register(FollowerCell.self, forCellWithReuseIdentifier: FollowerCell.reuseId)
    }
    
    // Configure search view
    func configureSearchcontroller() {
        let searchController                                   = UISearchController()
        searchController.searchResultsUpdater                  = self
        searchController.searchBar.placeholder                 = "Search username"
        searchController.obscuresBackgroundDuringPresentation  = true
        navigationItem.searchController                        = searchController
    }
    
        // Network call to get followers
    func getFollowers(userName: String, pages: Int) {
        showLoadingView() // Loading view
        isLoadingMoreFollowers = true
        
        Task { // Embedding do-catch inside Task allows network manager to work even though this function is not async
            
            do {
                let followers = try await NetworkManager.shared.getFollowers(for: userName, page: pages)
                updateUI(with: followers)
                dismissLoadingView()
                isLoadingMoreFollowers = false
            } catch {
                if let gfError = error as? GFError {
                    presentGFAlert(title: "Error!", message: gfError.rawValue, buttonTitle: "OK")
                } else {
                    presentDefaultError()
                }
                isLoadingMoreFollowers = false
                dismissLoadingView()
            }
        }
        
        // Cases where specific error handling is not needed, the program can become shorter by only using the default error message. Like this
        /*Task {
            guard let followers = try? await NetworkManager.shared.getFollowers(for: userName, page: pages) else {
                presentDefaultError()
                dismissLoadingView()
                return
            }
            updateUI(with: followers)
            dismissLoadingView()
        }*/
        
        // Old network call syntax usage
        /*NetworkManager.shared.getFollowers(for: username, page: pages) { [weak self] result in
            guard let self = self else {return}
            dismissLoadingView() // dismiss loading view
                // weak self requires self to be made optional for each use, e.g self?.followers etc. guard let above solves this repetition
                // [weak self] is called a capture list. weak helps prevent memory leak. For more info, read ARC in swift
            switch result {
                case .success(let followers):
                    self.updateUI(with: followers)
                    
                case .failure(let error):
                    self.presentGFAlertOnMainThread(title: "Error", message: error.rawValue, buttonTitle: "Ok")
            }
            self.isLoadingMoreFollowers = false
        }*/
    }
    
    // Updating the UI with followers. Using my custom Empty state view
    /*func updateUI(with followers: [Follower]) {
            // Checking to know if there will be a next page
        if followers.count < 100 {
            self.hasMoreFollower = false
        }
        self.followers.append(contentsOf: followers)
        
            // Checking for users with no followers
        if self.followers.isEmpty {
            let message = "No followers yet. Follow " + username + " if you share same interests."
                // Display the empty screen
            DispatchQueue.main.async {
                self.showEmptyState(with: message, in: self.view)
            }
            return
        }
        self.updateData(on: self.followers)
    }*/
    
    // Using Apple's default empty state view
    func updateUI(with followers: [Follower]) {
        // Checking to know if there will be a next page
        if followers.count < 100 {
            self.hasMoreFollower = false
        }
        self.followers.append(contentsOf: followers)
        self.updateData(on: self.followers)
        setNeedsUpdateContentUnavailableConfiguration()
    }
    
    // Data source
    func configureDataSource(){
        dataSource = UICollectionViewDiffableDataSource<Section, Follower>(collectionView: collectionView, cellProvider: {(collectionView, indexPath, follower) -> UICollectionViewCell? in
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: FollowerCell.reuseId, for: indexPath) as! FollowerCell
            cell.set(follower: follower)
            
            return cell
        })
        
    }
    
    // Updating the cell as changes are made, either when searching, or loading
    func updateData(on followers: [Follower]) {
        var snapshot = NSDiffableDataSourceSnapshot<Section, Follower>()
        snapshot.appendSections([.main])
        snapshot.appendItems(followers)
        DispatchQueue.main.async {
            self.dataSource.apply(snapshot, animatingDifferences: true)
        }
    }
    
    // Add button
    @objc func addButtonTapped() {
        showLoadingView()
        
        Task {
            do {
                let user = try await NetworkManager.shared.getUserInfo(for: username)
                addUserToFavorite(user: user)
                dismissLoadingView()
            } catch {
                if let gfError = error as? GFError {
                    presentGFAlert(title: "Something went wrong", message: gfError.rawValue, buttonTitle: "OK")
                } else {
                    presentDefaultError()
                }
            }
        }
        
    }
    
    // Adding user to favorite
    func addUserToFavorite(user: User) {
        let favorite = Follower(login: user.login, avatar_url: user.avatar_url)
        PersistenceManager.updateWith(favorite: favorite, actionType: .add) { [weak self] error in
            guard let self = self else { return }
            
            guard let error = error else {
                DispatchQueue.main.async { // Alert messages under Persistence should be placed on the main thread
                    self.presentGFAlert(title: "Success", 
                                        message: self.username + " added to favorites successfully! ❤️",
                                        buttonTitle: "OK")
                }
                return
            }
            DispatchQueue.main.async {
                self.presentGFAlert(title: "Already Added", message: error.rawValue, buttonTitle: "OK")
            }
        }
    }

}


// Extension to the FollowerListViewController to perform needed action at the end of each page
extension FollowerListViewController: UICollectionViewDelegate {
    func scrollViewDidEndDragging(_ scrollView: UIScrollView, willDecelerate decelerate: Bool) {
        let offsetY         = scrollView.contentOffset.y
        let contentHeight   = scrollView.contentSize.height
        let height          = scrollView.frame.size.height
        
        // Conditions to load the next page 
        if offsetY > contentHeight - height {
            guard hasMoreFollower, !isLoadingMoreFollowers else {return} // !isLoadingMoreFollowers prevent another loading if the previous is not done
            // Loading the next page
            page += 1
            getFollowers(userName: username, pages: page)
        }
    }
    
    // getting the follower tapped and transitioning to the follower user info modal screen
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        // item tapped could be from main follower array that contains all the followers or filteredfollower during searching a specific username
        let activeArray    = isSearching ? filteredFollowers : followers
        let follower       = activeArray[indexPath.item]
        
        // Modal screen to display user info
        let destinationVC          = UserInfoViewController()
        destinationVC.username     = follower.login
        destinationVC.delegate     = self
        let navController          = UINavigationController(rootViewController: destinationVC)
        present(navController, animated: true)
    }
    
}

// Extension for search bar
extension FollowerListViewController: UISearchResultsUpdating{
    func updateSearchResults(for searchController: UISearchController) {
        guard let filter = searchController.searchBar.text, !filter.isEmpty else {
            filteredFollowers.removeAll()
            updateData(on: followers) // Goes back to original follower list after cancel button is tapped or searched name deleted
            isSearching = false
            return
        }
        // Filtering based on the text being entered in the search bar
        isSearching = true
        filteredFollowers = followers.filter {
            $0.login.lowercased().contains(filter.lowercased())
        }
        updateData(on: filteredFollowers)
    }
}

// Extension for get followers
extension FollowerListViewController: UserInfoVCDelegate {
    func didRequestFollowers(for username: String) {
        self.username = username
        title         = username
        page          = 1
        followers.removeAll()
        filteredFollowers.removeAll()
        collectionView.scrollToItem(at: IndexPath(row: 0, section: 0), at: .top, animated: true) // get follower list starts at the top
        getFollowers(userName: username, pages: page)
    }
}

