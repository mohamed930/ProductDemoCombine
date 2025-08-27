//
//  ProductsViewModel.swift
//  ProductDemo
//
//  Created by Mohamed Ali on 27/08/2025.
//

import Foundation
import Combine

class ProductsViewModel {
    var coordinator: ProductsCoordinator?
    private let api = ProdudctsAPI()
    var limit: Int = 0
    var maximumCalled: Bool = false
    
    var data: [ProductModel] {
        return productsPublisher.value
    }
    
    var isloadingPublisher = PassthroughSubject<Bool,Never>()
    var errorPublisher = PassthroughSubject<String,Never>()
    var pagaignLoadingBehaviour = CurrentValueSubject<Bool,Never>(false)
    private var productsPublisher = CurrentValueSubject<[ProductModel],Never>([])
    var productsObservable: AnyPublisher<[ProductModel],Never> {
        return productsPublisher.eraseToAnyPublisher()
    }
    
    
    func moveToProductDetailsScreen(index: Int) {
        let model = productsPublisher.value[index]
        
        coordinator?.moveToProductDetailsScreen(product: model)
    }
    
    func handlePagaingLogic(arr: [ProductModel]) {
        if arr.count < limit {
            maximumCalled = true
        }
    }
    
    func fetchData() {
        
        limit += 7
        
        if !maximumCalled {
            
            if limit > 7 {
                pagaignLoadingBehaviour.send(true)
            }
            else {
                isloadingPublisher.send(true)
            }
            
            api.fetchAllProducts(limit: limit) { [weak self] response in
                guard let self = self else { return }
                
                isloadingPublisher.send(false)
                pagaignLoadingBehaviour.send(false)
                
                switch response {
                    
                case .success(let model):
                    productsPublisher.send(model)
                    cacheTheProductsOffline()
                    
                case .failure(let error):
                    print(error.message)
                }
            }
        }
       
    }
    
    private func cacheTheProductsOffline() {
        let local = LocalStorage()
        local.writeStoreable(key: LocalStorageKeys.products, value: data)
    }
    
    
    func fetchLocalStorageOffline() {
        let local = LocalStorage()
        guard let data: [ProductModel] = local.valueStoreable(key: LocalStorageKeys.products) else { return }
        productsPublisher.send(data)
    }
    
}
