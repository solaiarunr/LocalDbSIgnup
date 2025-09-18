//
//  AppDelegate.swift
//  LocalDbSignUp
//
//  Created by HTS-PRO-2018 on 01/08/25.
//

import UIKit

@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate {
    var window : UIWindow?


    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        self.SetIntialVc(Vc: SignUpVc())
        return true
    }

    func SetIntialVc(Vc:UIViewController){
         let navigationController = UINavigationController(rootViewController: Vc)
         self.window = UIWindow(frame: UIScreen.main.bounds)
         self.window?.rootViewController = navigationController
         self.window?.makeKeyAndVisible()
    }
  

}

