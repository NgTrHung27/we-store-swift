//
//  NumberTextField.swift
//  WeStore
//
//  Created by Nguyen Trung Hung on 31/3/25.
//

import UIKit

@IBDesignable
class NumberTextField: UITextField {
    
    // MARK: - Interface Builder
    override func prepareForInterfaceBuilder() {
        super.prepareForInterfaceBuilder() // Bắt buộc phải có
        print("Debug: Prepare for interface builder")
        buildView()
    }
    
    // MARK: - Runtime
    override func awakeFromNib() {
        super.awakeFromNib()
        buildView()
    }
    
    private func buildView() {
        backgroundColor = UIColor.white.withAlphaComponent(0.2)
        layer.cornerRadius = 5
        textAlignment = .center
        textColor = UIColor.white
        
        // Cập nhật placeholder
        if let placeholderText = placeholder {
            attributedPlaceholder = NSAttributedString(
                string: placeholderText,
                attributes: [.foregroundColor: UIColor.white]
            )
        }
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        let size: CGFloat = 30
        let currencyLb = UILabel(frame: CGRect(x: 20, y:(frame.size.height/2) - size/2, width: size, height: size))
        currencyLb.backgroundColor = UIColor.gray.withAlphaComponent(0.5)
        currencyLb.textAlignment = .center
        currencyLb.textColor = UIColor.white
        
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.locale = .current
        currencyLb.text = formatter.currencySymbol
        currencyLb.layer.cornerRadius = 10
        currencyLb.clipsToBounds = true
        addSubview(currencyLb)
    }
}
