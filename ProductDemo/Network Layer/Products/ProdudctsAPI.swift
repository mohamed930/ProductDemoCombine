//
//  ProdudctsAPI.swift
//  Kaber
//
//  Created by Mohamed Ali on 16/08/2023.
//

import Foundation

protocol ProductsProtocol {
    func fetchAllProducts(limit: Int,completion: @escaping (Result<[ProductModel],errorResponse>) -> Void)
}

class ProdudctsAPI: BaseAPI<ProductsNetworking>, ProductsProtocol {
    
    func fetchAllProducts(limit: Int, completion: @escaping (Result<[ProductModel], errorResponse>) -> Void) {
        fetchData(Target: .allProducts(limit: limit), ClassName: [ProductModel].self) { response in
            switch response {
            case .success(let products):
                // unwrap optional, return [] if nil
                completion(.success(products ?? []))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
}
