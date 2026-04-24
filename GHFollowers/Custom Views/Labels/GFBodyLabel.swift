//
//  GFBodyLabel.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 8/25/24.
//

import UIKit

class GFBodyLabel: UILabel {

    override init(frame: CGRect) {
        super.init(frame: frame)
        configureBodyLabel()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // Custom constructor having access to the default constructor
    convenience init(textAlign: NSTextAlignment) {
        self.init(frame: .zero)
        textAlignment = textAlign
    }
    
    private func configureBodyLabel () {
        textColor = .secondaryLabel
        font = UIFont.preferredFont(forTextStyle: .body)
        adjustsFontForContentSizeCategory = true
        adjustsFontSizeToFitWidth = true
        minimumScaleFactor = 0.75 // Tells the view how much to adjust the text
        lineBreakMode = .byWordWrapping
        
        translatesAutoresizingMaskIntoConstraints = false
    }
    
}
