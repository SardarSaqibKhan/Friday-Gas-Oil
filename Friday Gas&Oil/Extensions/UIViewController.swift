//
//  UIViewController.swift
//  SpreadLee-iOS
//
//  Created by Meesum Raza on 13/06/2022.
//

import Foundation
import UIKit

extension UIViewController {
    
    
    // MARK: ---- POPING NUMBER OF CONTROLLERS -----
    func popBack(how_many nb: Int) {
        if let viewControllers: [UIViewController] = self.navigationController?.viewControllers {
            guard viewControllers.count < nb else {
                self.navigationController?.popToViewController(viewControllers[viewControllers.count - nb], animated: true)
                return
            }
        }
    }
    
    // MARK: - NAVIGATING CONTROLLERS
    func nevigateToController(viewController:UIViewController){
        
        self.navigationController?.pushViewController(viewController, animated: true)
    }
    
    // MARK: - PRESENT FROM BOTTOM
    func presentFromBottom(viewController:UIViewController){
        viewController.modalPresentationStyle = .overFullScreen
        self.present(viewController, animated: true)
    }

    
    //MARK: - Registering Xib files..
    func registerCollectionNib(collectionView:UICollectionView, nibName:String) {
        let pakageCell = UINib(nibName: nibName, bundle: nil)
        collectionView.register(pakageCell, forCellWithReuseIdentifier: nibName)
        collectionView.reloadData()
        
    }
    
    //MARK: - POP TO SPECIFIC CONTROLLER -------------
    @discardableResult
    func popToViewController(_ viewController: UIViewController.Type, animated: Bool) -> UIViewController? {
        for controller in self.navigationController?.viewControllers ?? [] {
            if controller.isKind(of: viewController.self) {
                self.navigationController?.popToViewController(controller, animated: animated)
                return controller
            }
        }
        
        return nil
    }
    
    func registerTableViewNib(tableView:UITableView, nibName:String) {
        let tableNib = UINib(nibName: nibName, bundle: nil)
        tableView.register(tableNib, forCellReuseIdentifier: nibName)
    }
    
    func registerTableViewHeaderFooterNib(tableView:UITableView, nibName:String){
     
        let headerFooterNib = UINib(nibName: nibName, bundle: nil)
        tableView.register(headerFooterNib, forHeaderFooterViewReuseIdentifier: nibName)
    }
    
    
    //MARK: - Hide keyboard when tapped outisde keyboard..
    func hideKeyboardWhenTappedAround() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(UIViewController.dismissKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }
    
    //MARK: - keyboard hidden..
    @objc func dismissKeyboard() {
        view.endEditing(true)
    }
    
    func showAnimatedAlertView(_ title : String?, message : String?) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: UIAlertController.Style.alert)
        present(alert, animated: false, completion:{
            UIView.animate(withDuration: 1.0, delay: 1.5, options: .curveEaseIn) {
                alert.view.alpha = 0.0
            } completion: { finished in
                DispatchQueue.main.async {
                    alert.dismiss(animated: false)
                }
            }
        })
    }
    
    
    //MARK: - Load XIB..
    static func loadFromNib() -> Self {
        func instantiateFromNib<T: UIViewController>() -> T {
            return T.init(nibName: String(describing: T.self), bundle: nil)
        }
        return instantiateFromNib()
    }
    
    //MARK: - Dismiss VC..
    @IBAction func dismiss(_ sender: AnyObject) {
        self.dismiss(animated: false, completion: nil)
    }
    
    //MARK: - Pop VC from Navigation VC..
    @objc @IBAction func pop(_ sender: AnyObject) {
        self.navigationController?.popViewController(animated: true)
    }
    
    
    var isModal: Bool {
        
        let presentingIsModal = presentingViewController != nil
        let presentingIsNavigation = navigationController?.presentingViewController?.presentedViewController == navigationController
        let presentingIsTabBar = tabBarController?.presentingViewController is UITabBarController
        
        return presentingIsModal || presentingIsNavigation || presentingIsTabBar
    }
    
    
    //MARK: Alert popup
//    func showAlert(title: String = "Alert", message: String) {
//        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
//        alert.addAction(UIAlertAction(title: "Ok".localized(), style: .default, handler: nil))
//        self.present(alert, animated: true, completion: nil)
//    }
    
//    func showAlertAction(title: String, message: String) {
//        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
//        alert.addAction(UIAlertAction(title: "Ok".localized(), style: .default, handler: { (UIAlertAction) in
//            self.navigationController?.popViewController(animated: true)
//        }))
//        self.present(alert, animated: true, completion: nil)
//    }
//    
//    func showOkAlertWithOKCompletionHandler(_ msg: String, completion: @escaping (UIAlertAction) -> Void){
//        let alert = UIAlertController(title:"", message: msg, preferredStyle: .alert)
//        let okAction = UIAlertAction(title: "Ok".localized(), style: .default, handler: completion)
//        alert.addAction(okAction)
//        present(alert, animated: true, completion: nil)
//    }
    
    func topMostViewController() -> UIViewController {

           if let navigation = self as? UINavigationController {
               return navigation.visibleViewController!.topMostViewController()
           }

           if self.presentedViewController == nil {
               return self
           }

           if let navigation = self.presentedViewController as? UINavigationController {
               return navigation.visibleViewController!.topMostViewController()
           }

           if let tab = self.presentedViewController as? UITabBarController {

               if let selectedTab = tab.selectedViewController {
                   return selectedTab.topMostViewController()
               }
               return tab.topMostViewController()
           }

           return self.presentedViewController!.topMostViewController()
    }
    
    
    
    //MARK: Top Status bar colour
    func changeStatusBarBackground(colour:UIColor = .white) {
        let frame = UIApplication.shared.statusBarFrame
        let statusBar = UIView(frame: frame)
        statusBar.backgroundColor = colour
        UIApplication.shared.keyWindow?.addSubview(statusBar)
    }
  
    func getStoryBoardController(identifier:String) -> UIViewController{
        
       return UIStoryboard.init(name: "Main", bundle:nil).instantiateViewController(withIdentifier: identifier)
    }
    
    
}


