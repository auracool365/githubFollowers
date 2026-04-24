//
//  GFAlertContainerView.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 10/12/24.
//

import UIKit

class GFAlertContainerView: UIView {

    override init(frame: CGRect) {
        super.init(frame: frame)
        
        configureUI()
    }
    
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    private func configureUI() {
        backgroundColor = .systemBackground
        layer.cornerRadius = 18
        layer.borderWidth = 2
        layer.borderColor = UIColor.systemBackground.cgColor
        
        translatesAutoresizingMaskIntoConstraints = false
    }
}
