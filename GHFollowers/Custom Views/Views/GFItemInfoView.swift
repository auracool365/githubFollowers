//
//  GFItemInfoView.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 9/30/24.
//

import UIKit

enum itemInfoTypes {
    case repos
    case gist
    case followers
    case following
}

// public repos and count views
class GFItemInfoView: UIView {

    let symbolImageView  = UIImageView()
    let titleLabel       = GFTitleLabel(textAlign: .left, fontSize: 14)
    let countLabel       = GFTitleLabel(textAlign: .center, fontSize: 12)
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        configure()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configure() {
        addSubviews(symbolImageView, titleLabel, countLabel)
        let padding: CGFloat = 20
        
        NSLayoutConstraint.activate([
            symbolImageView.topAnchor.constraint(equalTo: self.topAnchor),
            symbolImageView.leadingAnchor.constraint(equalTo: self.leadingAnchor),
            symbolImageView.widthAnchor.constraint(equalToConstant: padding),
            symbolImageView.heightAnchor.constraint(equalToConstant: padding),
            
            titleLabel.centerYAnchor.constraint(equalTo: symbolImageView.centerYAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: symbolImageView.trailingAnchor, constant: 12),
            titleLabel.trailingAnchor.constraint(equalTo: self.trailingAnchor),
            titleLabel.heightAnchor.constraint(equalToConstant: 18),
            
            countLabel.topAnchor.constraint(equalTo: symbolImageView.bottomAnchor, constant: 4),
            countLabel.leadingAnchor.constraint(equalTo: self.leadingAnchor),
            countLabel.trailingAnchor.constraint(equalTo: self.trailingAnchor),
            countLabel.heightAnchor.constraint(equalToConstant: 18)
        ])
        
        symbolImageView.translatesAutoresizingMaskIntoConstraints = false
        symbolImageView.contentMode  = .scaleAspectFill
        symbolImageView.tintColor    = .label
    }
    
    // Formatting the views
    func set(itemInfoType: itemInfoTypes, withCount count: Int) {
        
        switch itemInfoType {
            case .repos:
                symbolImageView.image  = SFSymbols.repos
                titleLabel.text        = "Public repos"
                
            case .gist:
                symbolImageView.image  = SFSymbols.gist
                titleLabel.text        = "Public gists"
                
            case .followers:
                symbolImageView.image  = SFSymbols.followers
                titleLabel.text        = "Followers"
                
            case .following:
                symbolImageView.image  = SFSymbols.following
                titleLabel.text        = "Following"
        }
        
        countLabel.text = String(count)
    }

}

