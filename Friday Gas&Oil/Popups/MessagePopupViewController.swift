//
//  MessagePopupViewController.swift
//  yurist-iOS
//
//  Created by Sanam on 25/10/2022.
//

import UIKit

class MessagePopupViewController: UIViewController {

    // MARK: REFERNCE OUTLETS
    @IBOutlet weak var popuptitleLabel: UILabel!
    @IBOutlet weak var popupMessageLabel: UILabel!
    @IBOutlet weak var backView: UIView!
    @IBOutlet weak var loginButton: UIButton!
    
    
    // MARK: VARIABLES
    var popupTitle = ""
    var popupMessage = ""
    var buttonText = ""
    weak var delegate : MessagePopupButtonDelegate?
    
    // MARK: LIFE CYCLE

    init(title: String, message: String, buttonText:String) {
        super.init(nibName: nil, bundle: nil)
        popupTitle = title
        popupMessage = message
        self.buttonText = buttonText
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
    }


    // MARK: ACTION OUTLETS
    
    @IBAction func loginButtonTapped(_ sender: Any) {
        self.dismiss(animated: true)
    }
    
}


extension MessagePopupViewController: UIGestureRecognizerDelegate{
   
    func setupView(){
        self.navigationController?.navigationBar.isHidden = true
        changeStatusBarBackground(colour: .white)
        popuptitleLabel.text = popupTitle
        popupMessageLabel.text = popupMessage
        loginButton.setTitle(buttonText, for: .normal)
        let viewTapped = UITapGestureRecognizer(target: self, action: #selector(self.backViewTapped(_:)))
        viewTapped.delegate = self
        self.backView.addGestureRecognizer(viewTapped)
    }
    
    //MARK: - Gesture Methods
    @objc func backViewTapped(_ sender: UITapGestureRecognizer? = nil) {
        self.dismiss(animated: true)
    }
    
    
}

protocol MessagePopupButtonDelegate:AnyObject {
 func popupButtonTapped()
}
