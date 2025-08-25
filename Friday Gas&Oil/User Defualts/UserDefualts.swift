//
//  UserDefualts.swift
//  Friday Gas&Oil
//
//  Created by sardar saqib on 05/02/2023.
//

import Foundation


//MARK: ------------ ADDED PROPERTY WRAPPER ON USERDEFUALTS TO ACCESS WITHOUT LENGHTY CODE ---------------------
@propertyWrapper
struct UserDefault<Value> {
    let key: String
    let defaultValue: Value
    var container: UserDefaults = .standard

    var wrappedValue: Value {
        get {
            return container.object(forKey: key) as? Value ?? defaultValue
        }
        set {
            container.set(newValue, forKey: key)
        }
    }
}


//MARK: ------------ ADD NEW USERDEFUALT KEY HERE  ---------------------
extension UserDefaults {

    @UserDefault(key: "octanePrice", defaultValue: 0.00)
    static var octanePrice: Float
    @UserDefault(key: "dieselPrice", defaultValue: 0.00)
    static var dieselPrice: Float
    @UserDefault(key: "propanePrice", defaultValue: "")
    static var propanePrice: String
    @UserDefault(key: "streetAddress", defaultValue: "20185 Bennett's Valley Hwy")
    static var streetAddress: String
    @UserDefault(key: "cityState", defaultValue: "Byrnedale, PA")
    static var cityState: String
    @UserDefault(key: "contactNumber", defaultValue: "814-787-4055")
    static var contactNumber: String
    @UserDefault(key: "printerIdentifier", defaultValue: "")
    static var printerIdentifier: String
}
