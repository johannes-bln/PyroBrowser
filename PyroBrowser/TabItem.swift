//
//  TabItem.swift
//  PyroBrowser
//
//  Created by Johannes Glückler on 05.08.26.
//

import UIKit

enum TabItem: Int, CaseIterable {
    case roeder
    case pyroland
    case pyrolager
    case pyroweb
    case pyrolux
    case feuwerwerksvitrine
    
    
    var name: String {
        switch self {
        case .roeder:
            return "Röder"
        case .pyroland:
            return "Pyroland"
        case .pyrolager:
            return "Pyrolager"
        case .pyroweb:
            return "Pyroweb"
        case .pyrolux:
            return "Pyrolux"
        case .feuwerwerksvitrine:
            return "Vitrine"
        }
    }
    
    var urlString: String {
        switch self {
        case .roeder:
            return "https://shop.roeder-feuerwerk.de/"
        case .pyroland:
            return "https://www.pyroland.de/"
        case .pyrolager:
            return "https://www.pyrolager.de/"
        case .pyroweb:
            return "https://www.pyroweb.de/"
        case .pyrolux:
            return "https://pyrolux.de/"
        case .feuwerwerksvitrine:
            return "https://www.feuerwerksvitrine.de/"
        }
    }
    
    var cookieString: String {
        switch self {
        case .roeder:
            return "roeder-feuerwerk"
        case .pyroland:
            return "pyroland"
        case .pyrolager:
            return "pyrolager"
        case .pyroweb:
            return "pyroweb.de"
        case .pyrolux:
            return "pyrolux.de"
        case .feuwerwerksvitrine:
            return "feuerwerksvitrine"
        }
    }
    
    var symbol: String {
        return "flame.fill"
    }
    
    
    func makeViewController(cookieStorrage: HTTPCookieStorage) -> UIViewController {
        guard let url = URL(string: self.urlString) else {
            return UIViewController()
        }
        
        
        return WebViewController(
            targetURL: url,
            cookieDomain: self.cookieString,
            cookieStorage: cookieStorrage
           )
        
    }
    
}
