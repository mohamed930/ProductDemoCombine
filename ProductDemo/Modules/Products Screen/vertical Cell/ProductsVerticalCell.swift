//
//  ProductsVerticalCell.swift
//  ProductDemo
//
//  Created by Mohamed Ali on 27/08/2025.
//

import UIKit
import SkeletonView

class ProductsVerticalCell: UICollectionViewCell {
    
    @IBOutlet weak var productImageView: UIImageView!
    @IBOutlet weak var productNameLabel: UILabel!
    @IBOutlet weak var productCategoryLable: UILabel!
    @IBOutlet weak var productPriceLabel: UILabel!
    @IBOutlet weak var rateStackView: UIStackView!
    @IBOutlet weak var rateNumberLabel: UILabel!
    @IBOutlet weak var countOfRateLabel: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
       
        isSkeletonable = true
        contentView.isSkeletonable = true
        
        productImageView.isSkeletonable = true
        productImageView.isSkeletonable = true
        productNameLabel.isSkeletonable = true
        productCategoryLable.isSkeletonable = true
        productPriceLabel.isSkeletonable = true
        rateNumberLabel.isSkeletonable = true
        countOfRateLabel.isSkeletonable = true
    }
    
    func configureData(_ model: ProductModel) {
        
        DispatchQueue.main.async { [weak self] in
            guard let self else { return }
            
            productImageView.loadImageFromServer(model.image)
        }
        
        productNameLabel.text = model.title
        productCategoryLable.text = model.category
        productPriceLabel.text = "$\(model.price)"
        
        if let rating = model.rating {
            rateStackView.isHidden = false
            rateNumberLabel.text = "\(rating.rate)"
            countOfRateLabel.text = "(\(rating.count))"
        }
        else {
            rateStackView.isHidden = true
        }
        
    }

}
