//
//  UIHelper.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 9/17/24.
//

import UIKit

enum UIHelper {
        
    static func createThreeFlowLayout(in view: UIView) -> UICollectionViewFlowLayout{
        
            let flowLayout = UICollectionViewFlowLayout()
            
            // Configurations
            let width                       = view.bounds.width
            let padding: CGFloat            = 12
            let minimumItemSpacing: CGFloat = 10
            let availableWidth              = width - (padding * 2) - (minimumItemSpacing * 2) // *2 simply to take both sides of the screen into account
            let itemWidth                   = availableWidth / 3
            
            flowLayout.sectionInset = UIEdgeInsets(top: padding, left: padding, bottom: padding, right: padding)
            flowLayout.itemSize = CGSize(width: itemWidth, height: itemWidth + 30)
            
            return flowLayout
        }
}
