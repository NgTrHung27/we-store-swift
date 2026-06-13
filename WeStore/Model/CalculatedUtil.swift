//
//  CalculatedUtil.swift
//  WeStore
//
//  Created by Nguyen Trung Hung on 4/4/25.
//

import Foundation
class  CalculatedUtil {
    class func getTotalPrice(priceOfItem price: Float, numberOfItem quanity: Int) -> Float{
        return price * Float(quanity)
    }//Class Func -> Biến func này thành 1 static func

}
