//
//  GenericAppActivity.swift
//  TestWallet
//
//  Created by Ron Jones on 9/22/25.
//

import UIKit
import PassKit
class GenericAppActivity: UIViewController {
    
    var base64Strings: [Data]? = nil
    private var wallet: Wallet!

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }


    @IBAction func wallet(_ sender: Any) {
        wallet = Wallet()
        wallet.getPassesFromView(url: "https://uidev21.travelincapps.com/wapi/wallet/v1/ios/getCard/?device=ios&type=eitin&recordLocator=NU27PN&returnUnbundled=true", view: self)
     }
    
    @IBAction func passBtn(_ sender: Any) {
        wallet = Wallet()
        wallet.getPassesWithButton(url: "https://uidev21.travelincapps.com/wapi/wallet/v1/ios/getCard/?device=ios&type=eitin&recordLocator=NU27PN&returnUnbundled=true", view: self.view)
    }
}
