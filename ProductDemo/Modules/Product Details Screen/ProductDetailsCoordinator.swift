//
//  ProductDetailsCoordinator.swift
//  ProductDemo
//
//  Created by Mohamed Ali on 28/08/2025.
//

import UIKit

class ProductDetailsCoordinator: BaseCoordinator {
    let navigationController: UINavigationController
    let product: ProductModel
            
    init(navigationController: UINavigationController,product: ProductModel) {
        self.navigationController = navigationController
        self.product = product
    }
    
    override func start() {
        let viewController = ProductDetailsViewController()
        viewController.coordinator = self
        viewController.product = product
        navigationController.pushViewController(viewController, animated: true)
    }
}
