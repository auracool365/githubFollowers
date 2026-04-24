//
//  GFRepoItemViewController.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 10/3/24.
//

import UIKit

protocol GFRepoItemVCDelegate: AnyObject {
    func didTapGithubProfile(for user: User)
}

// SubClass GFRepoItemViewController inheriting from the GFItemInfoViewController Super class
class GFRepoItemViewController: GFItemInfoViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureItems()
    }
    
    weak var delegate: GFRepoItemVCDelegate!
    
    // Custom initializer
    init(user: User, delegate: GFRepoItemVCDelegate) {
        super.init(user: user)
        self.delegate = delegate
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configureItems() {
        itemInfoViewOne.set(itemInfoType: .repos, withCount: user.public_repos)
        itemInfoViewTwo.set(itemInfoType: .gist, withCount: user.public_gists)
        actionButton.set(backgroungColor: .systemTeal, title: "Github Profile")
    }
    
    override func actionButtonTapped() {
        delegate.didTapGithubProfile(for: user)
    }
}
