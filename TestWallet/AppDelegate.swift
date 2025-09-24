//
//  AppDelegate.swift
//  TestWallet
//
//  Created by Ron Jones on 9/22/25.
//

import UIKit
import CoreData

@main
class AppDelegate: UIResponder, UIApplicationDelegate, UINavigationControllerDelegate {

    var window: UIWindow?
    let navigationController = UINavigationController()

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        
        
        navigationController.delegate = self
        
        let homePage = GenericAppActivity(nibName: "GenericAppActivity", bundle: nil)
        //let homePage = MainViewController(nibName: "MainViewController", bundle: nil)
        
        self.window = UIWindow(frame: UIScreen.main.bounds)
        
        navigationController.viewControllers = [homePage]
        
        self.window?.rootViewController = UINavigationController(rootViewController: homePage)
        self.window?.makeKeyAndVisible()
        // Override point for customization after application launch.
        return true
    }

}

