//
//  UIViewController+extension.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 8/25/24.
//

import UIKit
import SafariServices

extension UIViewController {
    
    // shows alerts. The body of the function can be placed inside DispatchQueue.main.async{} in cases where the alerts needs to be on the main thread
    func presentGFAlert(title: String, message: String, buttonTitle: String) {
            let alertVC = GFAlertViewController(alertTitle: title, alertMessage: message, alertButtonTitle: buttonTitle)
            alertVC.modalPresentationStyle  = .overFullScreen
            alertVC.modalTransitionStyle    = .crossDissolve
            present(alertVC, animated: true)
    }
    
        // Default error message
    func presentDefaultError() {
        let error = GFAlertViewController(alertTitle: "Something went wrong!",
                                          alertMessage: "Operation can not be performed at the moment.\nTry again",
                                          alertButtonTitle: "OK")
        error.modalPresentationStyle = .overFullScreen
        error.modalTransitionStyle   = .crossDissolve
        present(error, animated: true)
    }
    
    // Navigating to the safariView
    func presentSafariVC (with url: URL) {
        let safariVC = SFSafariViewController(url: url)
        safariVC.preferredControlTintColor = .systemTeal
        present(safariVC, animated: true)
    }
    
}
