//
//  HomeViewController.swift
//  Friday Gas&Oil
//
//  Created by sardar saqib on 05/02/2023.
//

import UIKit

class HomeViewController: UIViewController {

   
    
    @IBOutlet weak var homeIconView:UIView!
    @IBOutlet weak var updatePriceIconView:UIView!
    @IBOutlet weak var updateCompanyinfoIconView:UIView!
    
    @IBOutlet weak var octanePriceLabel:UILabel!
    @IBOutlet weak var dieselPriceLabel:UILabel!
    @IBOutlet weak var propanePriceLabel:UILabel!
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupView()
    }
   
    @IBAction func homeTapped(_ sender:Any){
        
        changeTabbar(selectedViewTag: 1)
        
        
    }
    @IBAction func updatePriceTapped(_ sender:Any){
        changeTabbar(selectedViewTag: 2)
        
        let updatePriceView = self.getStoryBoardController(identifier: "EditProductInfoViewController") as! EditProductInfoViewController
        updatePriceView.delegate = self
        updatePriceView.modalPresentationStyle = .overCurrentContext
        self.present(updatePriceView, animated: true)
        
    }
    @IBAction func updateCompanyinfoTapped(_ sender:Any){
        changeTabbar(selectedViewTag: 3)
        
        let editCompanyInfoView = self.getStoryBoardController(identifier: "EditCompanyInfoViewController") as! EditCompanyInfoViewController
        editCompanyInfoView.delegate = self
        editCompanyInfoView.modalPresentationStyle = .overCurrentContext
        self.present(editCompanyInfoView, animated: true)
       
    }
    @IBAction func octane87Tapped(_ sender:Any){
        guard  UserDefaults.octanePrice != 0.00 else {
            self.showPopup(message: Constant.priceNotSet)
        return
        }
        Constant.productType = .octane
        moveToProductSale()
    }
    @IBAction func dieselTapped(_ sender:Any){
        guard  UserDefaults.dieselPrice != 0.00 else {
            self.showPopup(message: Constant.priceNotSet)
            return
        }
        Constant.productType = .diesel
        moveToProductSale()
    }
    @IBAction func propaneTapped(_ sender:Any){
        guard  UserDefaults.propanePrice != "" else {
            self.showPopup(message: Constant.priceNotSet)
            return
        }
        Constant.productType = .propane
       moveToProductSale()
    }
   

}
// MARK: --------- SETUP VIEW ----
extension HomeViewController {
    func setupView(){
        octanePriceLabel.text = "\(UserDefaults.octanePrice) / \(Constant.gal)"
        dieselPriceLabel.text = "\(UserDefaults.dieselPrice) / \(Constant.gal)"
        propanePriceLabel.text = "\(UserDefaults.propanePrice)"
        homeIconView.backgroundColor = .systemYellow
        updatePriceIconView.backgroundColor = .white
        updateCompanyinfoIconView.backgroundColor = .white
       
    }
    func showPopup(message:String){
        let popup = MessagePopupViewController(title: Constant.alert, message: message, buttonText: Constant.ok)
        self.presentFromBottom(viewController: popup)

    }
    func changeTabbar(selectedViewTag:Int){
        if selectedViewTag == 1 {
            homeIconView.backgroundColor = .systemYellow
            updatePriceIconView.backgroundColor = .white
            updateCompanyinfoIconView.backgroundColor = .white
            
            
        }
        else if selectedViewTag == 2 {
            homeIconView.backgroundColor = .white
            updatePriceIconView.backgroundColor = .systemYellow
            updateCompanyinfoIconView.backgroundColor = .white
           
        }
        else {
            homeIconView.backgroundColor = .white
            updatePriceIconView.backgroundColor = .white
            updateCompanyinfoIconView.backgroundColor = .systemYellow
           
        }
        
    }
    func moveToProductSale(){
        let saleAmountView = self.getStoryBoardController(identifier: "SalePriceCalViewController") as! SalePriceCalViewController
        saleAmountView.modalPresentationStyle = .overFullScreen
        self.present(saleAmountView, animated: true)
    }
}
//  MARK: ------ back pressed delegate method -----
extension HomeViewController:HomeInformDelegate{
    func companyAddressUpdated() {
        self.setupView()
        self.showAnimatedAlertView(Constant.alert, message: Constant.companyAddressUpdateSuccess)
    }
    
    func productPriceUpdated() {
        self.setupView()
    self.showAnimatedAlertView(Constant.alert, message: Constant.productPricesUpdateSuccess)
    }
    
    func crossTapped() {
        self.setupView()
    }
}
