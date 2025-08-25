//
//  UIView.swift
//  SpreadLee-iOS
//
//  Created by Meesum Raza on 13/06/2022.
//
//import SkeletonView
import Foundation
import UIKit


extension UIView{
    @IBInspectable
    var isCirculer: Bool {
        get {
            return layer.cornerRadius == min(self.frame.width, self.frame.height) * CGFloat(0.5) ? true : false
        }
        set {
            DispatchQueue.main.async {
                if newValue {
                    self.layer.cornerRadius = self.frame.height * 0.5
                    self.clipsToBounds = true
                } else {
                    self.layer.cornerRadius = 0.0
                    self.clipsToBounds = false
                }
            }
        }
    }
    @IBInspectable
    var roundRadius: CGFloat {
        get {
            return layer.cornerRadius
        }
        set {
            DispatchQueue.main.async {
                self.layer.cornerRadius = newValue
//                self.clipsToBounds = true
            }
        }
    }
    @IBInspectable
    var borderWid: CGFloat {
        get {
            return layer.borderWidth
        }
        set {
            layer.borderWidth = newValue
        }
    }
    @IBInspectable
    var borderClr: UIColor? {
        get {
            if let color = layer.borderColor {
                return UIColor(cgColor: color)
            }
            return nil
        }
        set {
            if let color = newValue {
                layer.borderColor = color.cgColor
            } else {
                layer.borderColor = nil
            }
        }
    }
    @IBInspectable
    var shadowRadius: CGFloat {
        get {
            return layer.shadowRadius
        }
        set {
            layer.shadowRadius = newValue
        }
    }
    @IBInspectable
    var shadowOpacity: Float {
        get {
            return layer.shadowOpacity
        }
        set {
            layer.shadowOpacity = newValue
        }
    }
    @IBInspectable
    var shadowOffset: CGSize {
        get {
            return layer.shadowOffset
        }
        set {
            layer.shadowOffset = newValue
        }
    }
    @IBInspectable
    var shadowColor: UIColor? {
        get {
            if let color = layer.shadowColor {
                return UIColor(cgColor: color)
            }
            return nil
        }
        set {
            if let color = newValue {
                layer.shadowColor = color.cgColor
                DispatchQueue.main.async {
                    self.layer.shadowPath = UIBezierPath(rect: self.bounds).cgPath
                }
            } else {
                layer.shadowColor = nil
            }
        }
    }
    
    
    func pinEdgesToSuperView() {
            guard let superView = superview else { return }
            translatesAutoresizingMaskIntoConstraints = false
            topAnchor.constraint(equalTo: superView.topAnchor).isActive = true
            leftAnchor.constraint(equalTo: superView.leftAnchor).isActive = true
            bottomAnchor.constraint(equalTo: superView.bottomAnchor).isActive = true
            rightAnchor.constraint(equalTo: superView.rightAnchor).isActive = true
        }
}

