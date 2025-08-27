//
//  ProductsNetworking.swift
//  Kaber
//
//  Created by Mohamed Ali on 16/08/2023.
//

import Foundation
import Alamofire

enum ProductsNetworking {
    case allProducts(limit: Int)
}

extension ProductsNetworking: TargetType {
    var baseURL: Api {
        return .baseURL
    }
    
    var path: Api {
        return .allProducts
    }
    
    var method: HTTPMethod {
        return .get
    }
    
    var task: Task {
        switch self {
            case .allProducts(let limit):
                return .requestParameters(parameters: ["limit": limit], encoding: URLEncoding.queryString)
        }
    }
    
    var headers: [String : String]? {
        return [:]
    }
    
    
}
