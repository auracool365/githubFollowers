//
//  GFSecondaryTitleLabel.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 9/22/24.
//

import UIKit

class GFSecondaryTitleLabel: UILabel {

    override init(frame: CGRect) {
        super.init(frame: frame)
        
        configureSecondaryTitleLabel()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // I leave out convenience out here to show why it is used. I would have to call the functions here and also in the default init() above
    init(fontSize: CGFloat) {
        super.init(frame: .zero)
        font = UIFont.systemFont(ofSize: fontSize, weight: .medium)
        
        configureSecondaryTitleLabel()
    }
    
    private func configureSecondaryTitleLabel () {
        textColor                    = .secondaryLabel
        adjustsFontSizeToFitWidth    = true
        minimumScaleFactor           = 0.90 // Tells the view how much to adjust the text
        lineBreakMode                = .byTruncatingTail
        
        translatesAutoresizingMaskIntoConstraints = false
    }

}
