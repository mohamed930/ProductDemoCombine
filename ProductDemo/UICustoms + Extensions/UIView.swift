//
//  UIView.swift
//  ProductDemo
//
//  Created by Mohamed Ali on 27/08/2025.
//

import UIKit
import Combine

extension UIView {
    func addGeusterToView() -> AnyPublisher<UIGestureRecognizer.State,Never> {
        let tap = UITapGestureRecognizer()
        tap.numberOfTapsRequired = 1
        self.isUserInteractionEnabled = true
        
        self.addGestureRecognizer(tap)
        
        return tap.publisher(for: \.state).eraseToAnyPublisher()
    }
}
