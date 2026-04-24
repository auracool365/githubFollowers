//
//  GFEmptyStateView.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 9/21/24.
//

import UIKit

class GFEmptyStateView: UIView {
    
    let messageLabel   = GFTitleLabel(textAlign: .justified, fontSize: 24)
    let logoImageView  = UIImageView()
    
    // Default constructor
    override init(frame: CGRect) {
        super .init(frame: frame)
        
        configureMessageLabel()
        configureLogoImageView()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // Custom constructor 
    convenience init(message: String) {
        self.init(frame: .zero)
        messageLabel.text = message
    }
    
    // Configuring empty state message
    private func configureMessageLabel() {
        addSubview(messageLabel)
        
        messageLabel.numberOfLines   = 3
        messageLabel.textColor       = .secondaryLabel
        
        NSLayoutConstraint.activate([
            messageLabel.centerYAnchor.constraint(equalTo: self.centerYAnchor, constant: -130),
            messageLabel.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 30),
            messageLabel.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -30),
            messageLabel.heightAnchor.constraint(equalToConstant: 200)
        ])
    }
    
    // Configuring empty state logo image
    private func configureLogoImageView() {
        addSubview(logoImageView)
        
        logoImageView.image = Images.emptyStateLogo
        
        NSLayoutConstraint.activate([
            logoImageView.widthAnchor.constraint(equalTo: self.widthAnchor, multiplier: 1.3),
            logoImageView.heightAnchor.constraint(equalTo: self.widthAnchor, multiplier: 1.3),
            logoImageView.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: 150),
            logoImageView.bottomAnchor.constraint(equalTo: self.safeAreaLayoutGuide.bottomAnchor, constant: 40)
        ])
        
        logoImageView.translatesAutoresizingMaskIntoConstraints = false
    }

}

