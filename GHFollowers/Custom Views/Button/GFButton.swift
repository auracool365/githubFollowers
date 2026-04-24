//
//  GFButton.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 8/24/24.
//

import UIKit

class GFButton: UIButton {

    override init(frame: CGRect) {
        super.init(frame: frame)
        
        configureButton()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // Custom constructor for customization of each button title and color
    convenience init(buttonBackgroundColor: UIColor, buttonTitle: String){
        self.init(frame: .zero)
        set(backgroungColor: buttonBackgroundColor, title: buttonTitle)
    }
    
    // Button configuration
    private func configureButton() {
        // configuration provides access to Apple's built-in button properties
        configuration = .gray()
        configuration?.cornerStyle = .capsule
        
        // User defined properties
        /*layer.cornerRadius = 10
        setTitleColor(.white, for: .normal)
        titleLabel?.font = UIFont.preferredFont(forTextStyle: .headline)*/
        
        translatesAutoresizingMaskIntoConstraints = false
    }
    
    // Button UI 
    func set(backgroungColor: UIColor, title: String) {
        configuration?.baseBackgroundColor = backgroungColor
        configuration?.baseForegroundColor = .systemBackground
        configuration?.title = title
        
        /*self.backgroundColor = backgroungColor
        setTitle(title, for: .normal)*/
    }
}
