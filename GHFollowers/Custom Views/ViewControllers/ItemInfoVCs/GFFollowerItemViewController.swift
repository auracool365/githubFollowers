//
//  GFFollowerItemViewController.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 10/3/24.
//

import UIKit

protocol GFFollowerItemVCDelegate: AnyObject {
    func didTapGetfollowers(for user: User)
}
    // SubClass GFFollowerItemViewController inheriting from the GFItemInfoViewController Super class
class GFFollowerItemViewController: GFItemInfoViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        configureItems()
    }
    
    weak var delegate: GFFollowerItemVCDelegate!
    
    // Custom initializer
    init(user: User, delegate: GFFollowerItemVCDelegate) {
        super.init(user: user)
        self.delegate = delegate
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configureItems() {
        itemInfoViewOne.set(itemInfoType: .followers, withCount: user.followers)
        itemInfoViewTwo.set(itemInfoType: .following, withCount: user.following)
        actionButton.set(backgroungColor: .systemCyan, title: "Get Followers")
    }
    
    override func actionButtonTapped() {
        delegate.didTapGetfollowers(for: user)
    }
}
