//
//  EditCompanyInfoViewController.swift
//  Friday Gas&Oil
//
//  Created by sardar saqib on 05/02/2023.
//

import UIKit

class EditCompanyInfoViewController: UIViewController {

    @IBOutlet weak var streetAddressTxtField:UITextField!
    @IBOutlet weak var cityStateTxtField:UITextField!
    @IBOutlet weak var contactNoTxtField:UITextField!
    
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
    @IBAction func updateTapped(_ sender:Any){
        if validateTextFields(){
           
            UserDefaults.streetAddress =  streetAddressTxtField.text!
            UserDefaults.cityState = cityStateTxtField.text!
            UserDefaults.contactNumber =  contactNoTxtField.text!
            self.dismiss(animated: true) {
                self.delegate?.companyAddressUpdated()
            }
        }
    }

}
extension EditCompanyInfoViewController  {
    
    func setupView(){
        hideKeyboardWhenTappedAround()
        streetAddressTxtField.text = UserDefaults.streetAddress
        cityStateTxtField.text = UserDefaults.cityState
        contactNoTxtField.text = UserDefaults.contactNumber
    }
    func validateTextFields() -> Bool {
        if streetAddressTxtField.text!.isEmptyOrWhitespace(){
            showPopup(message: Constant.streetAddressRequired)
            return false
        }
        if cityStateTxtField.text!.isEmptyOrWhitespace(){
            showPopup(message: Constant.cityStateRequired)
            return false
        }
        if contactNoTxtField.text!.isEmptyOrWhitespace(){
            showPopup(message: Constant.contactNumberRequired)
            return false
        }
        return true
    }
    func showPopup(message:String){
        self.showAnimatedAlertView(Constant.alert, message: message)
       

    }
}
