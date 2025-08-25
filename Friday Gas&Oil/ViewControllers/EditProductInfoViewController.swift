//
//  EditProductInfoViewController.swift
//  Friday Gas&Oil
//
//  Created by sardar saqib on 05/02/2023.
//

import UIKit

class EditProductInfoViewController: UIViewController {

    @IBOutlet weak var octanePriceTxtField:UITextField!
    @IBOutlet weak var dieselPriceTxtField:UITextField!
    @IBOutlet weak var propanePriceTxtField:UITextField!
    
    weak var delegate:HomeInformDelegate?
    
    override func viewDidLoad() {
        super.viewDidLoad()
       setupView()
    }
    

    @IBAction func backTapped(_ sender:Any){
        self.dismiss(animated: true) {
            self.delegate?.crossTapped()
        }
    }
    @IBAction func savePriceTapped(_ sender:Any){
        if validateTextFields(){
            let octanePrice = Float(octanePriceTxtField.text!)
            let dieselPrice = Float(dieselPriceTxtField.text!)
            let propanePrice = propanePriceTxtField.text!
            UserDefaults.octanePrice =  octanePrice ?? 0.00
            UserDefaults.dieselPrice =  dieselPrice ?? 0.00
            UserDefaults.propanePrice =  propanePrice 
            self.dismiss(animated: true) {
                self.delegate?.productPriceUpdated()
            }
           
        }
    }

}
extension EditProductInfoViewController  {
    
    func setupView(){
        hideKeyboardWhenTappedAround()
        octanePriceTxtField.text = String(UserDefaults.octanePrice)
        dieselPriceTxtField.text = String(UserDefaults.dieselPrice)
        propanePriceTxtField.text = String(UserDefaults.propanePrice)
    }
    func validateTextFields() -> Bool {
        if octanePriceTxtField.text!.isEmptyOrWhitespace(){
            showPopup(message: Constant.octanePriceRequired)
            return false
        }
        if dieselPriceTxtField.text!.isEmptyOrWhitespace(){
            showPopup(message: Constant.dieselPriceRequired)
            return false
        }
        if propanePriceTxtField.text!.isEmptyOrWhitespace(){
            showPopup(message: Constant.propanePriceRequired)
            return false
        }
        return true
    }
    func showPopup(message:String){
        let popup = MessagePopupViewController(title: Constant.alert, message: message, buttonText: Constant.ok)
        self.presentFromBottom(viewController: popup)

    }
}
