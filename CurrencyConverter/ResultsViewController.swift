//
//  ResultsViewController.swift
//  CurrencyConverter
//
//  Created by Britt.Reid on 2026-02-12.
//

import UIKit

class ResultsViewController: UIViewController {
    
    @IBOutlet weak var eurLabel: UILabel!
    @IBOutlet weak var gbpLabel: UILabel!
    @IBOutlet weak var jpyLabel: UILabel!
    @IBOutlet weak var cadLabel: UILabel!
    
    var usdAmount: Int = 0
    var showEUR = false
    var showGBP = false
    var showJPY = false
    var showCAD = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        displayResults()
    }
    
    func displayResults() {
        
        if showEUR {
            let value = Currency.convert(amount: usdAmount, rate: Currency.eurRate)
            eurLabel.text = "EUR: \(value)"
        } else {
            eurLabel.text = ""
        }
        
        if showGBP {
            let value = Currency.convert(amount: usdAmount, rate: Currency.gbpRate)
            gbpLabel.text = "GBP: \(value)"
        } else {
            gbpLabel.text = ""
        }
        
        if showJPY {
            let value = Currency.convert(amount: usdAmount, rate: Currency.jpyRate)
            jpyLabel.text = "JPY: \(value)"
        } else {
            jpyLabel.text = ""
        }
        
        if showCAD {
            let value = Currency.convert(amount: usdAmount, rate: Currency.cadRate)
            cadLabel.text = "CAD: \(value)"
        } else {
            cadLabel.text = ""
        }
    }
}
