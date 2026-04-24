//
//  SearchViewController.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 8/23/24.
//

import UIKit

class SearchViewController: UIViewController {
    
    // Views
    private let logoImageView = UIImageView()
    private let usernameTextfield = GFTextfield()
    private let actionButton = GFButton(buttonBackgroundColor: .systemTeal, buttonTitle: "Get Followers")
    
    // Computed property
    var isUsernameEntered: Bool {
        return !usernameTextfield.text!.isEmpty
    }
    

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        
        // Bringing views to scene
        configureLogoImageView()
        configureUsernameTextfield()
        configureActionButton()
        createDismissKeyboardTapGesture()
    }
    
    // Logic of the scene
    // Hide navbars at the top when you return to the previous page
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        usernameTextfield.text = ""
        navigationController?.setNavigationBarHidden(true, animated: true)
    }
    
    // Dismiss keyboard when you tap on any part of the screen
        // Hint: shift + command + k to bring up keyboard in simulator
    func createDismissKeyboardTapGesture() {
        let tap = UITapGestureRecognizer(target: view, action: #selector(UIView.endEditing))
        view.addGestureRecognizer(tap)
        
    }
    
    // Make the button navigate to the next scene
    @objc func pushFollowerListViewController() {
        guard isUsernameEntered else {
            presentGFAlert(
                title: "Empty Username!",
                message: "Please enter a valid username!",
                buttonTitle: "OK"
            )
            return
        }
        
        usernameTextfield.resignFirstResponder()
        let followerListVC = FollowerListViewController(userName: usernameTextfield.text!)
        navigationController?.pushViewController(followerListVC, animated: true)
    }
    
    // UI of the screen
    // configure logo image view
    func configureLogoImageView() {
        view.addSubview(logoImageView)
        logoImageView.image = Images.ghLogo
        
        NSLayoutConstraint.activate([
            logoImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 80),
            logoImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            logoImageView.heightAnchor.constraint(equalToConstant: 200),
            logoImageView.widthAnchor.constraint(equalToConstant: 200),
        ])
        
        logoImageView.translatesAutoresizingMaskIntoConstraints = false
    }
    
    // configure user textfield view
    func configureUsernameTextfield() {
        view.addSubview(usernameTextfield)
        usernameTextfield.delegate = self // This listens to the action from delegate below
        
        NSLayoutConstraint.activate([
            usernameTextfield.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: 48),
            usernameTextfield.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 50),
            usernameTextfield.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -50),
            usernameTextfield.heightAnchor.constraint(equalToConstant: 50),
        ])
    }
    
    // Configure button view
    func configureActionButton() {
        view.addSubview(actionButton)
        actionButton.addTarget(self, action: #selector(pushFollowerListViewController), for: .touchUpInside)
        
        NSLayoutConstraint.activate([
            actionButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -50),
            actionButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 50),
            actionButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -50),
            actionButton.heightAnchor.constraint(equalToConstant: 50),
        ])
    }

}

extension SearchViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        pushFollowerListViewController()
        return true
    }
}

