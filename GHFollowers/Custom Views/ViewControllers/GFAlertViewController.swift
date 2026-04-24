//
//  GFAlertViewController.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 8/25/24.
//

import UIKit

class GFAlertViewController: UIViewController {
    
    private let containerView = GFAlertContainerView()
    private let titleLabel = GFTitleLabel(textAlign: .center, fontSize: 25)
    private let messageLabel = GFBodyLabel(textAlign: .center)
    private let actionButton = GFButton(buttonBackgroundColor: .systemRed, buttonTitle: "OK")
    
    private let padding: CGFloat = 20
    
    private var alertTitle: String?
    private var alertMessage: String?
    private var alertButtonTitle: String?
    
    init(alertTitle: String, alertMessage: String, alertButtonTitle: String) {
        super.init(nibName: nil, bundle: nil)
        self.alertTitle = alertTitle
        self.alertMessage = alertMessage
        self.alertButtonTitle = alertButtonTitle
    }
    
    // Wherever this is used, it is because we created our own initializer above. if the view was created with only storyboards then there would be no need for this
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.black.withAlphaComponent(0.55)
                             // UIColor(red: 0, green: 0, blue: 0, alpha: 0.55) //Achieves same thing
        
        configureContainerView()
        configureTitleLabel()
        configureActionButton()
        configureMessageLabel()

        // Do any additional setup after loading the view.
    }
    
    // Configuering the alert container view
    func configureContainerView () {
        view.addSubview(containerView)
        
        NSLayoutConstraint.activate([
            containerView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            containerView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            containerView.widthAnchor.constraint(equalToConstant: 310),
            containerView.heightAnchor.constraint(equalToConstant: 230),
        ])
    }
    
    // Configuring the title view
    func configureTitleLabel() {
        containerView.addSubview(titleLabel)
        titleLabel.text = alertTitle ?? "Error!"
        
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: containerView.topAnchor, constant: padding),
            titleLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: padding),
            titleLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -padding),
            titleLabel.heightAnchor.constraint(equalToConstant: 28),
        ])
    }
    
    // Configuring action button view
    func configureActionButton() {
        containerView.addSubview(actionButton)
        actionButton.setTitle(alertButtonTitle ?? "OK", for: .normal)
        actionButton.addTarget(self, action: #selector(dismissVC), for: .touchUpInside)
        
        NSLayoutConstraint.activate([
            actionButton.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -padding),
            actionButton.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: padding),
            actionButton.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -padding),
            actionButton.heightAnchor.constraint(equalToConstant: 45),
        ])
    }
    
    // Configuring the alert body message
    func configureMessageLabel () {
        containerView.addSubview(messageLabel)
        messageLabel.text = alertMessage ?? "Something went wrong!"
        messageLabel.numberOfLines = 4
        
        NSLayoutConstraint.activate([
            messageLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            messageLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: padding),
            messageLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -padding),
            messageLabel.bottomAnchor.constraint(equalTo: actionButton.topAnchor, constant: -12),
        ])
    }
    
    @objc func dismissVC() {
        dismiss(animated: true)
    }

}

#Preview {
    GFAlertViewController(alertTitle: "Test title", alertMessage: "Test message", alertButtonTitle: "Test button")
}
