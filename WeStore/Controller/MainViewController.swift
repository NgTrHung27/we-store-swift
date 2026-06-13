//
//  ViewController.swift
//  WeStore
//
//  Created by Nguyen Trung Hung on 31/3/25.
//

import UIKit

class MainViewController: UIViewController {

    @IBOutlet weak var txtField1: NumberTextField!
    @IBOutlet weak var txtField2: NumberTextField!
    
    @IBOutlet weak var labelResult: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
       
        let showResultBt = UIButton(frame: CGRect(x: 0, y: 0, width: view.frame.size.width, height: 50))
        showResultBt.backgroundColor = UIColor.orange
        showResultBt.setTitle("Result", for: .normal)
        showResultBt.setTitleColor(UIColor.white, for: .normal)
        showResultBt.addTarget(self, action: #selector(MainViewController.showResult), for: .touchUpInside)
        
        txtField1.inputAccessoryView = showResultBt
        txtField2.inputAccessoryView = showResultBt
        
        labelResult.isHidden = true
        
    }

    @IBAction func clearResult(_ sender: Any) {
        labelResult.isHidden = true
    }
    @objc func showResult() {
        if let txtField1 = txtField1.text, let txtField2 = txtField2.text{
            if let price = Float(txtField1), let num = Int(txtField2){
                view.endEditing(true)
                labelResult.isHidden = false
                labelResult.text = "\(Int(CalculatedUtil.getTotalPrice(priceOfItem: price, numberOfItem: num)))"
            }
        }
        print ("You pressed the Rs button")
    }
}

