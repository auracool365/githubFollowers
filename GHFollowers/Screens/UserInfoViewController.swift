//
//  UserInfoViewController.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 9/21/24.
//

import UIKit

protocol UserInfoVCDelegate: AnyObject {
    func didRequestFollowers(for username: String)
}

class UserInfoViewController: UIViewController {
    
    let scrollView           = UIScrollView()
    let contentView          = UIView()
    
    let headerView           = UIView()
    let itemViewOne          = UIView()
    let itemViewTwo          = UIView()
    let dateLabel            = GFBodyLabel(textAlign: .center)
    
    var itemViews: [UIView]  = []
    
    var username: String!
    weak var delegate: UserInfoVCDelegate!

    override func viewDidLoad() {
        super.viewDidLoad()
        configureViewController()
        configureScrollView()
        layoutUI()
        getUserInfo()
        
    }
    
    // Configuring the view controller
    func configureViewController() {
        view.backgroundColor                = .systemBackground
        let doneButton                      = UIBarButtonItem(barButtonSystemItem: .done, target: self, action: #selector(dismissVC))
        navigationItem.rightBarButtonItem   = doneButton
    }
    
    // Adding the items to scrollView to enable scrolling
    func configureScrollView() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        scrollView.pinToEdges(of: view)
        contentView.pinToEdges(of: scrollView)
        
        NSLayoutConstraint.activate([
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            contentView.heightAnchor.constraint(equalToConstant: 670)
        ])
        
    }
    
    // Network call
    func getUserInfo() {
        
        Task {
            do {
                let user = try await NetworkManager.shared.getUserInfo(for: username)
                configureUIElement(with: user)
            } catch {
                if let gfError = error as? GFError {
                    presentGFAlert(title: "Unable to get user", message: gfError.rawValue, buttonTitle: "OK")
                } else {
                    presentDefaultError()
                }
            }
        }
    }
    
    // Configuring the views as they should appear on the modal
    func configureUIElement(with user: User){
        let headerVC             = GFUserInfoHeaderViewController(user: user)
        let repoItemVC           = GFRepoItemViewController(user: user, delegate: self)
        let followerItemVC       = GFFollowerItemViewController(user: user, delegate: self)
        
        self.add(childVC: headerVC, to: self.headerView)
        self.add(childVC: repoItemVC, to: self.itemViewOne)
        self.add(childVC: followerItemVC, to: self.itemViewTwo)
        self.dateLabel.text = "Since \(user.created_at.convertToMonthAndYearFormat)"
    }
    
    // Layout function for all the views. Just trying out a new style instead of creating a function to configure each view like in other files
    func layoutUI() {
        let padding: CGFloat  = 20
        let height: CGFloat   = 210
        
        itemViews = [headerView, itemViewOne, itemViewTwo, dateLabel] // Array of views
        // Looping through the views
        for itemView in itemViews {
            // This takes away the stress of manually doing view.addSubview() for each view and translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview(itemView)
            itemView.translatesAutoresizingMaskIntoConstraints = false
            
            // Constraints that the views share in common will be called for each individual view in the loop avoiding repetition
            NSLayoutConstraint.activate([
                itemView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: padding),
                itemView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -padding),
            ])
        }
        
        NSLayoutConstraint.activate([
            // Header view contains the avatar, username, name, location and bio
            headerView.topAnchor.constraint(equalTo: contentView.topAnchor),
            headerView.heightAnchor.constraint(equalToConstant: height),
            
            // itemOne view contains public repos and gist
            itemViewOne.topAnchor.constraint(equalTo: headerView.bottomAnchor, constant: padding),
            itemViewOne.heightAnchor.constraint(equalToConstant: height - 50),
            
            // itemTwo view contains followers and following
            itemViewTwo.topAnchor.constraint(equalTo: itemViewOne.bottomAnchor, constant: padding + 5),
            itemViewTwo.heightAnchor.constraint(equalToConstant: height - 50),
            
            // date
            dateLabel.topAnchor.constraint(equalTo: itemViewTwo.bottomAnchor, constant: padding),
            dateLabel.heightAnchor.constraint(equalToConstant: 50),
            
        ])
    }
    
    // Adding child view controller to the container created for it
    func add(childVC: UIViewController, to containerView: UIView ) {
        addChild(childVC)
        containerView.addSubview(childVC.view)
        childVC.view.frame = containerView.bounds
        childVC.didMove(toParent: self)
    }
    
    // Done button
    @objc func dismissVC() {
        dismiss(animated: true)
    }

}


extension UserInfoViewController: GFRepoItemVCDelegate, GFFollowerItemVCDelegate {
    // Get github profile
    func didTapGithubProfile(for user: User) {
        guard let url = URL(string: user.html_url) else {
            presentGFAlert(title: "Invalid url", message: "Can't retrieve github profile at the moment", buttonTitle: "OK")
            return
        }
        presentSafariVC(with: url)
    }
    
    // Get Followers
    func didTapGetfollowers(for user: User) {
        guard user.followers != 0 else{
            let message = "No followers yet. Follow " + username + " if you share same interests."

            self.presentGFAlert(title: "No follower", message: message, buttonTitle: "Ok")
            return
        
        }
        delegate.didRequestFollowers(for: user.login)
        dismissVC()
    }
    
}
