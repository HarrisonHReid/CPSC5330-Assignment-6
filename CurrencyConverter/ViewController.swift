//
//  ViewController.swift
//  CurrencyConverter
//
//  Created by Britt.Reid on 2026-02-12.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var usdTextField: UITextField!
    @IBOutlet weak var errorLabel: UILabel!
    
    @IBOutlet weak var eurSwitch: UISwitch!
    @IBOutlet weak var gbpSwitch: UISwitch!
    @IBOutlet weak var jpySwitch: UISwitch!
    @IBOutlet weak var cadSwitch: UISwitch!
    
    var usdAmount: Int = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        errorLabel.text = ""
    }

    @IBAction func convertTapped(_ sender: UIButton) {
        
        errorLabel.text = ""
        
        guard let text = usdTextField.text,
              let amount = Int(text) else {
            errorLabel.text = "Please enter a valid whole number."
            return
        }
        
        if !eurSwitch.isOn &&
           !gbpSwitch.isOn &&
           !jpySwitch.isOn &&
           !cadSwitch.isOn {
            errorLabel.text = "Please select at least one currency."
            return
        }
        
        usdAmount = amount
        performSegue(withIdentifier: "showResults", sender: self)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showResults" {
            let destination = segue.destination as! ResultsViewController
            destination.usdAmount = usdAmount
            destination.showEUR = eurSwitch.isOn
            destination.showGBP = gbpSwitch.isOn
            destination.showJPY = jpySwitch.isOn
            destination.showCAD = cadSwitch.isOn
        }
    }
}
