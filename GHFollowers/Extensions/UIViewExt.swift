//
//  UIViewExt.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 10/20/24.
//

import UIKit

// Allows easy adding of multiple views
extension UIView {
    
    // This pins the view to the edges of a parent/superview
    func pinToEdges(of superview: UIView){
        translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            topAnchor.constraint(equalTo: superview.topAnchor),
            leadingAnchor.constraint(equalTo: superview.leadingAnchor),
            trailingAnchor.constraint(equalTo: superview.trailingAnchor),
            bottomAnchor.constraint(equalTo: superview.bottomAnchor)
        ])
    }
    
    // Variadic parameter(type...) allows for any amount of arguments when using the function
    func addSubviews(_ views: UIView...) {
        for view in views{
            addSubview(view)
        }
    }
}
