//
//  ProductsCoordinator.swift
//  ProductDemo
//
//  Created by Mohamed Ali on 27/08/2025.
//

import UIKit

class ProductsCoordinator: BaseCoordinator {
    let navigationController: UINavigationController
            
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    
    override func start() {
        let viewmodel = ProductsViewModel()
        viewmodel.coordinator = self
        let viewController = ProductsViewController()
        viewController.viewmodel = viewmodel
        navigationController.setViewControllers([viewController], animated: true)
    }
}
