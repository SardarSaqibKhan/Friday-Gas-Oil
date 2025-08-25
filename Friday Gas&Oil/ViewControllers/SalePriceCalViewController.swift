//
//  SalePriceCalViewController.swift
//  Friday Gas&Oil
//
//  Created by sardar saqib on 05/02/2023.
//

import UIKit

class SalePriceCalViewController: UIViewController {

    @IBOutlet weak var saleAmountTextfield:UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        hideKeyboardWhenTappedAround()
    }
    

    @IBAction func backTapped(_ sender:Any){
        self.dismiss(animated: true)
    }
    @IBAction func goTapped(_ sender:Any){
        if saleAmountTextfield.text!.isEmptyOrWhitespace(){
            showAnimatedAlertView("Alert", message: Constant.saleAmountRequired)
            return
        }
        
        let receiptView = self.getStoryBoardController(identifier: "ReciptViewController") as! ReciptViewController
        receiptView.modalPresentationStyle = .overFullScreen
        receiptView.saleAmount = Float(saleAmountTextfield.text!) ?? 0.00
        self.present(receiptView, animated: true)
    }

}
