//
//  GFDataLoadingViewController.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 10/12/24.
//

import UIKit
// ContainerView can also be made global like this especially if it were inside a UIViewController Extension
// fileprivate var containerView: UIView!

class GFDataLoadingViewController: UIViewController {
    
    var containerView: UIView!
    
    // Loading View
    func showLoadingView() {
        containerView = UIView(frame: view.bounds)
        view.addSubview(containerView)
        
        containerView.backgroundColor = .systemBackground
        containerView.alpha = 0
        
        UIView.animate(withDuration: 0.25) {
            self.containerView.alpha = 0.8
        }
        
        // Configuring the loading indicator
        let activityIndicator = UIActivityIndicatorView(style: .medium)
        activityIndicator.color = .systemTeal
        containerView.addSubview(activityIndicator)
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            activityIndicator.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            activityIndicator.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
        ])
        
        activityIndicator.startAnimating()
    }
    
        // Dismiss loading view
    func dismissLoadingView() {
        DispatchQueue.main.async {
            self.containerView.removeFromSuperview()
            self.containerView = nil
        }
    }
    
        // Empty state view
    func showEmptyState(with message: String, in view: UIView){
        let emptyStateView    = GFEmptyStateView(message: message)
        emptyStateView.frame  = view.bounds
        view.addSubview(emptyStateView)
    }

}
