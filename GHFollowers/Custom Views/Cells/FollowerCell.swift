//
//  FollowerCell.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 9/6/24.
//

import UIKit


class FollowerCell: UICollectionViewCell {
    
    static let reuseId = "FollowerCell"
    let avatarImageView = GFAvatarImage(frame: .zero)
    let userNameLabel = GFTitleLabel(textAlign: .center, fontSize: 16)
    
    let padding: CGFloat = 8
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        configureAvatarImageView()
        configureUsernameLabel()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // Sets what we get from the api(Follower) equal to our views
    func set(follower: Follower) {
        userNameLabel.text = follower.login
        avatarImageView.downloadImages(fromURL: follower.avatar_url)
    }
    
    // Configure the user avatar
    private func configureAvatarImageView() {
        addSubview(avatarImageView)
        // avatarImageView.layer.cornerRadius = 50
        
        NSLayoutConstraint.activate([
            avatarImageView.topAnchor.constraint(equalTo: topAnchor, constant: padding),
            avatarImageView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: padding),
            avatarImageView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -padding),
            avatarImageView.heightAnchor.constraint(equalTo: avatarImageView.widthAnchor),
        ])
    }
    
    // configure user name
    private func configureUsernameLabel() {
        addSubview(userNameLabel)
        
        NSLayoutConstraint.activate([
            userNameLabel.topAnchor.constraint(equalTo: avatarImageView.bottomAnchor, constant: 12),
            userNameLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: padding),
            userNameLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -padding),
            userNameLabel.heightAnchor.constraint(equalToConstant: 20)
        ])
    }
}
