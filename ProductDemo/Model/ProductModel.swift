//
//  ProductModel.swift
//  ProductDemo
//
//  Created by Mohamed Ali on 27/08/2025.
//

import Foundation

struct ProductModel: Codable {
    let id: Int
    let title: String
    let price: Double
    let description, category: String
    let image: String
    let rating: Rating
}

// MARK: - Rating
struct Rating: Codable {
    let rate: Double
    let count: Int
}
