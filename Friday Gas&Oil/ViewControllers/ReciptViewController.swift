//
//  ReciptViewController.swift
//  Friday Gas&Oil
//
//  Created by sardar saqib on 04/02/2023.
//

import UIKit
import StarIO10
import CoreBluetooth



class ReciptViewController: UIViewController {

    @IBOutlet weak var streetAddressLabel:UILabel!
    @IBOutlet weak var cityStateLabel:UILabel!
    @IBOutlet weak var phoneNoLabel:UILabel!
    @IBOutlet weak var productNameLabel:UILabel!
    @IBOutlet weak var productPriceLabel:UILabel!
    @IBOutlet weak var saleAmountLabel:UILabel!
    @IBOutlet weak var quantityLabel:UILabel!
    
    @IBOutlet weak var dateLabel:UILabel!
    @IBOutlet weak var timeLabel:UILabel!
    
    @IBOutlet weak var printerView:UIView!
    @IBOutlet weak var printingImg:UIImageView!
    @IBOutlet weak var productPriceTitleLabel:UILabel!
    @IBOutlet weak var quantityTitleLabel:UILabel!
    var saleAmount:Float = 0.00
    
    var productPrice:Float = 0.00
    var productName:String = ""
    var centralManager: CBCentralManager?
    var peripheral: CBPeripheral?
    var isBluetoothAllowed = Bool()
    private var manager: StarDeviceDiscoveryManager? = nil
    
    var identifier = "" {
        didSet{
            DispatchQueue.main.async {
                self.printerView.isHidden = false
            }
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
       
        checkProductPrice()
        if UserDefaults.printerIdentifier == "" {
            findPrinter()
        }
        else{
            identifier = UserDefaults.printerIdentifier
        }
    }
    
    @IBAction func backTapped(_ sender:Any){
        self.dismiss(animated: true )
    }
    @IBAction func printTapped(_ sender:Any){
       preparePrint()
    }
   

}
extension ReciptViewController{
    func checkProductPrice()
    {
        printerView.isHidden = true
        switch Constant.productType{
        case .octane:
            productName = Constant.octane
            productPrice = UserDefaults.octanePrice
        case .diesel:
            productName = Constant.diesel
            productPrice = UserDefaults.dieselPrice
        case .propane:
            productName = Constant.propane
        }
        updateReceipt()
    }
    func updateReceipt(){
        
        productNameLabel.text = productName
        productPriceLabel.text = "$\(productPrice)"
        let quantity = saleAmount / productPrice
        
        if Constant.productType == .propane{
            saleAmountLabel.text = "$" + String(format: "%.2f", saleAmount)
            productPriceTitleLabel.text = "PRICE:"
            productPriceLabel.text = "\(Constant.flatRate)"
            
            quantityLabel.isHidden = true
            quantityTitleLabel.isHidden = true
           
        }
        else{
            productPriceLabel.text = "$" + String(format: "%.3f", productPrice)
            saleAmountLabel.text = "$" + String(format: "%.2f", saleAmount)
            quantityLabel.text = "\(String(format: "%.3f", quantity)) \(Constant.gal)"
        }
       
        streetAddressLabel.text = UserDefaults.streetAddress
        cityStateLabel.text = UserDefaults.cityState
        phoneNoLabel.text = UserDefaults.contactNumber
        
        dateLabel.text = getCurrentDate()
        timeLabel.text = getCurrentTime()
        
    }
    func getCurrentDate() -> String{
        let currentDateTime = Date()

        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.dateFormat = "MM/dd/yyyy"
        let date = formatter.string(from: currentDateTime)
        return date
    }
    func getCurrentTime() -> String{
        let currentDateTime = Date()
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        let date = formatter.string(from: currentDateTime)
        return date
    }
    func showPopup(message:String){
        let popup = MessagePopupViewController(title: Constant.alert, message: message, buttonText: Constant.ok)
        self.presentFromBottom(viewController: popup)

    }
    
}

// MARK: ------ preparing for print -----
extension ReciptViewController {
    
    func preparePrint(){
        guard identifier != "" else{
            self.showAnimatedAlertView("Alert", message: "Did't find printer please try again")
            return
        }
       
        let selectedInterface: InterfaceType = InterfaceType.bluetooth
        let starConnectionSettings = StarConnectionSettings(interfaceType: selectedInterface,
            identifier: identifier)
        let printer = StarPrinter(starConnectionSettings)
       
        var receiptImage = UIImage()
        if Constant.productType == .propane {
             receiptImage = createPropaneReceiptImage()
           

        }
        else{
             receiptImage = create3inchRasterReceiptImage()
           
        }
        let builder = StarXpandCommand.StarXpandCommandBuilder()
        _ = builder.addDocument(StarXpandCommand.DocumentBuilder.init()
                                    .addPrinter(StarXpandCommand.PrinterBuilder()
                                        .actionPrintImage(StarXpandCommand.Printer.ImageParameter(image: receiptImage, width: 576))
                                        .styleInternationalCharacter(.usa)
                                        .styleCharacterSpace(0)
                                        .styleAlignment(.center)
                                        .actionCut(StarXpandCommand.Printer.CutType.partial)
                                    ))
                                        
        let command =  builder.getCommands()
       // print(command)
        if #available(iOS 13.0, *) {
            Task {
                do {
                    try await printer.open()
                    defer {
                        Task {
                            await printer.close()
                        }
                    }
                    
                    try await printer.print(command: command)
                    print("Success")
                } catch let error {
                    DispatchQueue.main.async {
                        self.showPopup(message: "Error: \(error)")
                    }
                  
                }
            }
        } else {
            DispatchQueue.main.async {
                self.showPopup(message: "LOWER version")
            }
           
        }
    }
    func getPrintingString() -> UIImage{
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: 512, height: 512))
        let img = renderer.image { ctx in
            let paragraphStyle = NSMutableParagraphStyle()
            paragraphStyle.alignment = .center

            let attrs = [NSAttributedString.Key.font: UIFont(name: "HelveticaNeue-Thin", size: 36)!, NSAttributedString.Key.paragraphStyle: paragraphStyle]

            let string = "How much wood would a woodchuck\nchuck if a woodchuck would chuck wood?"
            string.draw(with: CGRect(x: 32, y: 32, width: 448, height: 448), options: .usesLineFragmentOrigin, attributes: attrs, context: nil)
        }
        return img
    }
}

extension ReciptViewController:StarDeviceDiscoveryManagerDelegate{
    
    func managerDidFinishDiscovery(_ manager: StarIO10.StarDeviceDiscoveryManager) {
        print("Discovery finished.")
       
    }
    
    func manager(_ manager: StarIO10.StarDeviceDiscoveryManager, didFind printer: StarIO10.StarPrinter) {
        DispatchQueue.main.async {
            self.showAnimatedAlertView("Alert", message: "Printer found")
            self.identifier = printer.connectionSettings.identifier
            UserDefaults.printerIdentifier = self.identifier
        }
        
    }
    
    
    func findPrinter(){
        self.identifier = "printer.connectionSettings.identifier"
        DispatchQueue.main.async {
            self.showAnimatedAlertView("Alert", message: "Searching for Printer")
        }
        manager?.stopDiscovery()
        do {
            try manager = StarDeviceDiscoveryManagerFactory.create(interfaceTypes: [.bluetooth])
            
            manager?.discoveryTime = 15000
            
            manager?.delegate = self
            
            try manager?.startDiscovery()
            
        } catch let error {
            print("Error: \(error)")
            DispatchQueue.main.async {
                self.showPopup(message: "Error in search printer: \(error)")
            }
            
        }
    }
}

// MARK: -------- CREATING RECEIPT ----------
extension ReciptViewController{
    
     func create3inchRasterReceiptImage() -> UIImage {
    
        let textToPrint: String =
        "\n" +
        "\n" +
        "\n" +
        "\n" +
        "\n" +
        "\n" +
        "    \(UserDefaults.streetAddress)\n" +
        "          \(UserDefaults.cityState)\n" +
        "           \(UserDefaults.contactNumber)\n" +
        "\n" +
        "\n" +
        "----------------------------------\n" +
        "\n" +
        "        PURCHASE RECEIPT         \n" +
        "\n" +
        "PRODUCT:        \(productName)\n" +
        "\n" +
        "PRICE/GAL:           $\(productPrice)\n" +
        "\n" +
        "SALE AMT:            \(saleAmountLabel.text ?? "")\n" +
        "\n" +
        "QTY:                 \(quantityLabel.text ?? "")\n" +
        "\n" +
        "\n" +
        "     \(getCurrentDate())     \(getCurrentTime())\n" +
        "\n" +
        "\n" +
        "   Thank You For Your Business!\n" +
        "\n"
        
        let font: UIFont = UIFont(name: "Menlo", size: 14 * 2)!
        
        return ReciptViewController.imageWithString(textToPrint, font: font, width: 576)
    }
    func createPropaneReceiptImage() -> UIImage {
   
       let textToPrint: String =
       "\n" +
       "\n" +
       "\n" +
       "\n" +
       "\n" +
       "\n" +
       "    \(UserDefaults.streetAddress)\n" +
       "          \(UserDefaults.cityState)\n" +
       "           \(UserDefaults.contactNumber)\n" +
       "\n" +
       "\n" +
       "----------------------------------\n" +
       "\n" +
       "        PURCHASE RECEIPT         \n" +
       "\n" +
       "PRODUCT:         \(productName)\n" +
       "\n" +
       "PRICE:              FLAT RATE\n" +
       "\n" +
       "SALE AMT:            \(saleAmountLabel.text ?? "")\n" +
       "\n" +
       "\n" +
       "     \(getCurrentDate())     \(getCurrentTime())\n" +
       "\n" +
       "\n" +
       "   Thank You For Your Business!\n" +
       "\n"
       
       let font: UIFont = UIFont(name: "Menlo", size: 14 * 2)!
       
       return ReciptViewController.imageWithString(textToPrint, font: font, width: 576)
   }
    
                                
    static func imageWithString(_ string: String, font: UIFont, width: CGFloat) -> UIImage {
        let attributeDic: NSDictionary = NSDictionary(dictionary: [NSAttributedString.Key.font : font])
        
        let stringDrawingOptions: NSStringDrawingOptions = [NSStringDrawingOptions.usesLineFragmentOrigin, NSStringDrawingOptions.truncatesLastVisibleLine]
        
        let size: CGSize = (string.boundingRect(with: CGSize(width: width, height: 10000), options: stringDrawingOptions, attributes: attributeDic as? [NSAttributedString.Key : Any], context: nil)).size
        
        if UIScreen.main.responds(to: #selector(NSDecimalNumberBehaviors.scale)) {
            if UIScreen.main.scale == 2.0 {
                UIGraphicsBeginImageContextWithOptions(size, false, 1.0)
            } else {
                UIGraphicsBeginImageContext(size)
            }
        } else {
            UIGraphicsBeginImageContext(size)
        }
        
        let context: CGContext = UIGraphicsGetCurrentContext()!
        
        UIColor.white.set()
        
        let rect: CGRect = CGRect(x: 0, y: 0, width: size.width + 1, height: size.height + 1)
        
        context.fill(rect)
        
        let attributes: NSDictionary = NSDictionary(dictionary: [NSAttributedString.Key.foregroundColor : UIColor.black, NSAttributedString.Key.font : font])
        
        string.draw(in: rect, withAttributes: attributes as? [NSAttributedString.Key : Any])
        let logo = UIImage(named: "logo 2")
        //let logoX = (size.width - (logo?.size.width ?? 0.0)) / 2
        let logoX = (size.width - 360) / 2
        logo?.draw(in: CGRect(x: logoX, y: 30, width: 360, height: 100))
        //logo?.draw(at: CGPoint(x: logoX, y: 30))
        let imageToPrint: UIImage = UIGraphicsGetImageFromCurrentImageContext()!
       
         
        UIGraphicsEndImageContext()
        
        return imageToPrint
    }
    
}
