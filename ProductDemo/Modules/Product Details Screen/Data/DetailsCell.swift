//
//  DetailsCell.swift
//  ProductDemo
//
//  Created by Mohamed Ali on 28/08/2025.
//

import UIKit

class DetailsCell: UITableViewCell {
    
    @IBOutlet weak var productNameLabel: UILabel!
    @IBOutlet weak var productPriceLabel: UILabel!
    @IBOutlet weak var rateStackView: UIStackView!
    @IBOutlet weak var rateNumberLabel: UILabel!
    @IBOutlet weak var countOfRateLabel: UILabel!
    @IBOutlet weak var productDetailsLabel: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    func configureCell(_ model: ProductModel) {
        productNameLabel.text = model.title
        productPriceLabel.text = "$\(model.price)"
        
        if let rating = model.rating {
            rateStackView.isHidden = false
            rateNumberLabel.text = "\(rating.rate)"
            countOfRateLabel.text = "(\(rating.count))"
        }
        else {
            rateStackView.isHidden = true
        }
        
        productDetailsLabel.text = model.description
    }
    
}
