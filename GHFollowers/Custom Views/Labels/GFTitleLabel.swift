//
//  GFTitleLabel.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 8/25/24.
//

import UIKit

class GFTitleLabel: UILabel {

    override init(frame: CGRect) {
        super.init(frame: frame)
        configureLabel()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    convenience init(textAlign: NSTextAlignment, fontSize: CGFloat) {
        self.init(frame: .zero)
        textAlignment = textAlign
        font = UIFont.systemFont(ofSize: fontSize, weight: .bold)
    }
    
    private func configureLabel () {
        textColor = .label
        adjustsFontSizeToFitWidth = true
        minimumScaleFactor = 0.9 // Tells the view how much to adjust the text
        lineBreakMode = .byTruncatingTail
        
       translatesAutoresizingMaskIntoConstraints = false
    }
    
}
