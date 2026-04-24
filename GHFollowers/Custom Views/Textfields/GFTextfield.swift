//
//  GFTextfield.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 8/24/24.
//

import UIKit

class GFTextfield: UITextField {

    override init(frame: CGRect) {
        super.init(frame: frame)
        configureTextfield()
    
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    private func configureTextfield() {
        // Layout
        layer.cornerRadius = 10
        layer.borderWidth = 2
        layer.borderColor = UIColor.systemGray4.cgColor
        
        // Properties
        textColor = .label
        tintColor = .label
        textAlignment = .center
        font = UIFont.preferredFont(forTextStyle: .title2)
        adjustsFontSizeToFitWidth = true
        minimumFontSize = 12
        backgroundColor = .tertiarySystemBackground
        placeholder = "Enter your username"
        
        // Behaviour
        autocorrectionType = .no
        returnKeyType = .go
        clearButtonMode = .whileEditing
        
        translatesAutoresizingMaskIntoConstraints = false
    }
        
}


