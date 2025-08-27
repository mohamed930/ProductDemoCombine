//
//  ProductModel.swift
//  ProductDemo
//
//  Created by Mohamed Ali on 27/08/2025.
//

import Foundation

// MARK: - Product
struct ProductModel: Codable, Storeable {
    let id: Int
    let title: String
    let price: Double
    let description, category: String
    let image: String
    let rating: Rating?
}

// MARK: - Rating
struct Rating: Codable, Storeable {
    let rate: Double
    let count: Int
}

// MARK: - Default implementation for Storeable when Codable
extension Storeable where Self: Codable {
    var storeData: Data? {
        try? JSONEncoder().encode(self)
    }

    init?(storeData: Data?) {
        guard let storeData else { return nil }
        self = try! JSONDecoder().decode(Self.self, from: storeData)
    }
}

extension Array: Storeable where Element: Codable & Storeable {
    var storeData: Data? {
        try? JSONEncoder().encode(self)
    }

    init?(storeData: Data?) {
        guard let storeData else { return nil }
        self = try! JSONDecoder().decode([Element].self, from: storeData)
    }
}
