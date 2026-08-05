//
//  ViewController.swift
//  PyroBrowser
//
//  Created by Johannes Glückler on 05.08.26.
//

import UIKit

class ViewController: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()
        setApperance()
        setupTabController()
    }
    
    private func setupTabController() {
        let sharedCookieStorrage = HTTPCookieStorage.shared
    
        let viewControllers = TabItem.allCases.map { item in
            
            let viewController = item.makeViewController(cookieStorrage: sharedCookieStorrage)
            
            let navigationController = UINavigationController(rootViewController: viewController)
            
            navigationController.tabBarItem = UITabBarItem(title: item.name, image: UIImage(systemName: item.symbol), tag: item.rawValue)
            
           
            
            return navigationController
            
            
            
        }
     
        self.setViewControllers(viewControllers, animated: false)
    }
    
    
    private func setApperance() {
        let apperance = UITabBarAppearance()
        apperance.configureWithOpaqueBackground()
        apperance.backgroundColor = .systemBackground
        
        self.tabBar.standardAppearance = apperance
        self.tabBar.scrollEdgeAppearance = apperance
        
    }
    
    
}


