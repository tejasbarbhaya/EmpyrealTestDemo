//
//  ProductDetailViewModel.swift
//  EmpyrealTest
//
//  Created by Tejash Barbhaya on 21/11/25.
//

import SwiftUI
import Combine

class ProductDetailViewModel: ObservableObject {
    @Published var product: Product
    @Published var reviews: [Review]
    
    init(product: Product, reviews: [Review] = []) {
        self.product = product
        self.reviews = reviews
    }
    
    var stockText: String {
        product.inStock ? "In Stock" : "Out of Stock"
    }
    
    var averageRating: Double {
        guard !reviews.isEmpty else { return product.rating }
        let sum = reviews.reduce(0) { $0 + $1.rating }
        return sum / Double(reviews.count)
    }
}
