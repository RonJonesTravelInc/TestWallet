//
//  Helper.swift
//  TestWallet
//
//  Created by Ron Jones on 9/26/25.
//
import Foundation
import UIKit
import PassKit

struct PKPasses {
    let passes: [PKPass]
}

struct testResponse: Decodable {
    let Message: String
    let Data: [String]
    let Error: Bool
}

extension UIView {
    var parentViewController: UIViewController? {
        // Starts from next (As we know self is not a UIViewController).
        var parentResponder: UIResponder? = self.next
        while parentResponder != nil {
            if let viewController = parentResponder as? UIViewController {
                return viewController
            }
            parentResponder = parentResponder?.next
        }
        return nil
    }
}

class CustomPKButton: PKAddPassButton {

    var url: String?
    var parentView: UIView?
    
    override init(addPassButtonStyle style: PKAddPassButtonStyle) {
        super.init(addPassButtonStyle: style)
    }

    required init(coder aDecoder: NSCoder) {
        fatalError("This class does not support NSCoding")
    }
}

extension Wallet {
    func convertBase64(base64String: String) -> Data? {
        
        if let binaryData = Data(base64Encoded: base64String) {
            return(binaryData) // This is your binary data
        }
        else {
            return nil
        }
    }
}
