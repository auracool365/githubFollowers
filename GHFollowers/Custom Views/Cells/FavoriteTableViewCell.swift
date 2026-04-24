//
//  FavoriteTableViewCell.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 10/8/24.
//

import UIKit

class FavoriteTableViewCell: UITableViewCell {
    
    static let reuseId = "FavoriteCell"
    let avatarImageView = GFAvatarImage(frame: .zero)
    let userNameLabel = GFTitleLabel(textAlign: .left, fontSize: 26)
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        configure()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // Sets what we get from the api(Follower) equal to our favorite views
    func set(favorite: Follower) {
        userNameLabel.text = favorite.login
        avatarImageView.downloadImages(fromURL: favorite.avatar_url)
    }
    
    private func configure() {
        addSubviews(avatarImageView, userNameLabel)
        let padding: CGFloat = 12
        
        NSLayoutConstraint.activate([
            avatarImageView.centerYAnchor.constraint(equalTo: centerYAnchor),
            avatarImageView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: padding),
            avatarImageView.heightAnchor.constraint(equalToConstant: 60),
            avatarImageView.widthAnchor.constraint(equalToConstant: 60),
            
            userNameLabel.centerYAnchor.constraint(equalTo: centerYAnchor),
            userNameLabel.leadingAnchor.constraint(equalTo: avatarImageView.trailingAnchor, constant: padding * 2),
            userNameLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -padding),
            userNameLabel.heightAnchor.constraint(equalToConstant: 40),
        ])
        
        // the little chevron shape the leads to the detail of the favorite
        accessoryType = .disclosureIndicator
    }
    
}
