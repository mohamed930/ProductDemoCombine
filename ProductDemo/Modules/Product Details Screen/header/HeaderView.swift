//
//  HeaderView.swift
//  ProductDemo
//
//  Created by Mohamed Ali on 28/08/2025.
//

import UIKit

class HeaderView: UITableViewHeaderFooterView {
    @IBOutlet weak var productImageView: UIImageView!
    
    @IBOutlet weak var imageTopConstraint: NSLayoutConstraint!
    @IBOutlet weak var imageHeightConstraint: NSLayoutConstraint!
    
    func configureHeader(_ img: String) {
        
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            
            productImageView.loadImageFromServer(img)
        }
    }
}
