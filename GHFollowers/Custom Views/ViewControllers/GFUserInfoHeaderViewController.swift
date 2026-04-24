//
//  GFUserInfoHeaderViewController.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 9/22/24.
//

import UIKit


// A child view controller for the user info modal screen
class GFUserInfoHeaderViewController: UIViewController {
    
    let avatarImageView      = GFAvatarImage(frame: .zero)
    let userNameLabelView    = GFTitleLabel(textAlign: .left, fontSize: 35)
    let nameLabelView        = GFSecondaryTitleLabel(fontSize: 18)
    let locationImageView    = UIImageView()
    let locationLabelView    = GFSecondaryTitleLabel(fontSize: 18)
    let bioLabelView         = GFBodyLabel(textAlign: .left)
    
    // user object
    var user: User!
    
    init(user: User!) {
        super.init (nibName: nil, bundle: nil)
        self.user = user
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Bringing the views to viewDidLoad()
        configureAvatarImageView()
        configureUserNameLabelView()
        configureNameLabelView()
        configureLocationImageView()
        configureLocationLabelView()
        configureBioLabelView()
        
        configureUIElements()

    }
    
    // Configure UI elements logic
    func configureUIElements() {
        avatarImageView.downloadImages(fromURL: user.avatar_url)
        
        userNameLabelView.text          = user.login
        nameLabelView.text              = user.name ?? "N/A"
        locationLabelView.text          = user.location ?? "N/A"
        bioLabelView.text               = user.bio ?? "N/A"
        bioLabelView.numberOfLines      = 4
        locationImageView.image         = SFSymbols.location
        locationImageView.tintColor     = .secondaryLabel
    }
    
    // views UI layout configurations. Tip: in UIKit negative value is usally used for trailing e.g -padding
    let padding: CGFloat  = 20
    let textImagePadding: CGFloat  = 12
    
    // avatar image view
    func configureAvatarImageView() {
        view.addSubview(avatarImageView)
        
        NSLayoutConstraint.activate([
            avatarImageView.topAnchor.constraint(equalTo: view.topAnchor, constant: padding),
            avatarImageView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: padding),
            avatarImageView.widthAnchor.constraint(equalToConstant: 90),
            avatarImageView.heightAnchor.constraint(equalToConstant: 90),
        ])
    }
    
    // username label view
    func configureUserNameLabelView() {
        view.addSubview(userNameLabelView)
        
        NSLayoutConstraint.activate([
            userNameLabelView.topAnchor.constraint(equalTo: avatarImageView.topAnchor),
            userNameLabelView.leadingAnchor.constraint(equalTo: avatarImageView.trailingAnchor, constant: textImagePadding),
            userNameLabelView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            userNameLabelView.heightAnchor.constraint(equalToConstant: 38),
        ])
    }
    
    // name label view
    func configureNameLabelView() {
        view.addSubview(nameLabelView)
        
        NSLayoutConstraint.activate([
            nameLabelView.centerYAnchor.constraint(equalTo: avatarImageView.centerYAnchor, constant: 8),
            nameLabelView.leadingAnchor.constraint(equalTo: avatarImageView.trailingAnchor, constant: textImagePadding),
            nameLabelView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            nameLabelView.heightAnchor.constraint(equalToConstant: 20),
        ])
    }
    
    // location image view
    func configureLocationImageView() {
        view.addSubview(locationImageView)
        
        NSLayoutConstraint.activate([
            locationImageView.bottomAnchor.constraint(equalTo: avatarImageView.bottomAnchor),
            locationImageView.leadingAnchor.constraint(equalTo: avatarImageView.trailingAnchor, constant: textImagePadding),
            locationImageView.widthAnchor.constraint(equalToConstant: 20),
            locationImageView.heightAnchor.constraint(equalToConstant: 20),
        ])
        
        // This is because it is the only view that is not a type of our custom view, others have translatesAutoresizingMaskIntoConstraints already
        locationImageView.translatesAutoresizingMaskIntoConstraints = false
    }
    
    // location label view
    func configureLocationLabelView() {
        view.addSubview(locationLabelView)
        
        NSLayoutConstraint.activate([
            locationLabelView.centerYAnchor.constraint(equalTo: locationImageView.centerYAnchor),
            locationLabelView.leadingAnchor.constraint(equalTo: locationImageView.trailingAnchor, constant: 5),
            locationLabelView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            locationLabelView.heightAnchor.constraint(equalToConstant: 20)
        ])
    }
    
    // bio label view
    func configureBioLabelView() {
        view.addSubview(bioLabelView)
        
        NSLayoutConstraint.activate([
            bioLabelView.topAnchor.constraint(equalTo: avatarImageView.bottomAnchor, constant: textImagePadding),
            bioLabelView.leadingAnchor.constraint(equalTo: avatarImageView.leadingAnchor),
            bioLabelView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            bioLabelView.heightAnchor.constraint(equalToConstant: 90)
        ])
    }

}
