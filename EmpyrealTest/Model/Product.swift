//
//  Product.swift
//  EmpyrealTest
//
//  Created by Tejash Barbhaya on 21/11/25.
//

import SwiftUI

struct Product: Identifiable, Equatable, Hashable {
    let id: UUID = UUID()
    let productId: Int
    let name: String
    let price: Double
    let rating: Double
    let category: String
    let imageUrl: URL
    let images: [URL]
    let reviewCount: Int
    let inStock: Bool
    let description: String
    
    static func == (lhs: Product, rhs: Product) -> Bool {
        return lhs.id == rhs.id
    }
}

struct CartItem: Identifiable {
    let id = UUID()
    let product: Product
    var quantity: Int
}


struct Review: Identifiable {
    let id: UUID
    let author: String
    let rating: Double
    let text: String
    let date: Date
}
