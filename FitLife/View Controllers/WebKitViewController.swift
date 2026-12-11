//
//  WebKitViewController.swift
//  FitLife
//
//  Created by Ryan Franco on 2026-12-11.
//

import UIKit
import WebKit
class WebKitViewController: UIViewController, WKNavigationDelegate {
    
    
    
    // displays the website
    @IBOutlet var webView: WKWebView!

    // displays the activity indicator
    @IBOutlet var activityIndcator: UIActivityIndicatorView!
    
    
    

    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        
        //loads the indicator
        webView.navigationDelegate = self
        
        //loads the site
        let urlAddress = URL(string: "https://www.canada.ca/en/health-canada/services/food-guide.html")
        let url = URLRequest(url: urlAddress!)
           
        webView.load(url)
        
        // Do any additional setup after loading the view.
    }
    
    
    //starts the indicator when the site loading
    func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
        activityIndcator.isHidden = false
        activityIndcator.startAnimating()
        
    }
    
    //finishes the indicator when the site is done loading in
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        activityIndcator.isHidden = true
        activityIndcator.stopAnimating()
    }
    


}
