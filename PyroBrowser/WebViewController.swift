//
//  WebViewController.swift
//  PyroBrowser
//
//  Created by Johannes Glückler on 05.08.26.
//

import UIKit
import WebKit

class WebViewController: UIViewController, WKNavigationDelegate {
    
    private let targetURL: URL
    private let cookieDomain: String
    private let cookieStorage: HTTPCookieStorage
    
    private var webView: WKWebView!
    
    init(targetURL: URL, cookieDomain: String, cookieStorage: HTTPCookieStorage) {
        self.targetURL = targetURL
        self.cookieDomain = cookieDomain
        self.cookieStorage = cookieStorage
        
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("coder not found! \(#function) \(#fileID)")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemBackground
        
        let webConfiguration = WKWebViewConfiguration()
        webView = WKWebView(frame: .zero, configuration: webConfiguration)
        webView.navigationDelegate = self
        
        webView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(webView)
        
        NSLayoutConstraint.activate([
            webView.topAnchor.constraint(equalTo: view.topAnchor),
            webView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            webView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            webView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
        
        let request = URLRequest(url: targetURL)
        webView.load(request)
    }


    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        let wkCookieStore = webView.configuration.websiteDataStore.httpCookieStore
        
        wkCookieStore.getAllCookies { [weak self] cookies in
            guard let self = self else { return }
            let shopCookies = cookies.filter {
                $0.domain.contains(self.cookieDomain)
            }
            
            print("\(#function) - Cookies \(self.cookieDomain): \(shopCookies)")
            
            for cookie in shopCookies {
                self.cookieStorage.setCookie(cookie)
            }
        }
    }
}
