//
//  EmpyrealTestApp.swift
//  EmpyrealTest
//
//  Created by Tejash Barbhaya on 21/11/25.
//

import SwiftUI

let sampleProducts = [
    Product(productId: 1, name: "Product A", price: 19.99, rating: 4.2, category: "Electronics", imageUrl: URL(string: "https://picsum.photos/id/1/200/300")!,images: [URL(string: "https://picsum.photos/id/1/200/300")!,URL(string: "https://picsum.photos/id/1/200/300")!], reviewCount: 3, inStock: true, description: "Product A Description"),
    Product(productId: 2,name: "Product B", price: 9.49, rating: 3.8, category: "Books", imageUrl: URL(string: "https://picsum.photos/200/300")!,images: [URL(string: "https://picsum.photos/200/300")!,URL(string: "https://picsum.photos/200/300")!], reviewCount: 5, inStock: true, description: "Product B Description"),
    Product(productId: 3,name: "Product C", price: 29.99, rating: 4.9, category: "Home", imageUrl: URL(string: "https://picsum.photos/seed/picsum/200/300")!,images: [URL(string: "https://picsum.photos/seed/picsum/200/300")!,URL(string: "https://picsum.photos/seed/picsum/200/300")!], reviewCount: 7, inStock: true, description: "Product C Description"),
    Product(productId: 4,name: "Product D", price: 5.99, rating: 4.0, category: "Toys", imageUrl: URL(string: "https://picsum.photos/200/300?grayscale")!,images: [URL(string: "https://picsum.photos/200/300?grayscale")!,URL(string: "https://picsum.photos/200/300?grayscale")!], reviewCount: 9, inStock: true, description: "Product D Description"),
    Product(productId: 5,name: "Product E", price: 49.99, rating: 4.7, category: "Fashion", imageUrl: URL(string: "https://picsum.photos/200/300/?blur")!,images: [URL(string: "https://picsum.photos/200/300/?blur")!,URL(string: "https://picsum.photos/200/300/?blur")!], reviewCount: 11, inStock: true, description: "Product E Description"),
]

@main
struct EmpyrealTestApp: App {
    @StateObject private var cartManager = CartManager()
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                ProductGridView(allProducts: sampleProducts)
                    .environmentObject(cartManager)
                    .navigationDestination(for: Product.self) { product in
                        // For detail view, create a new ViewModel
                        ProductDetailView(
                            viewModel: ProductDetailViewModel(product: product,
                                                              reviews: [
                                                                // sample reviews
                                                                Review(id: UUID(), author: "Alice", rating: 5, text: "Great product!", date: Date()),
                                                                Review(id: UUID(), author: "Bob", rating: 4, text: "Good value.", date: Date().addingTimeInterval(0))
                                                              ])
                        )
                        .environmentObject(cartManager)
                    }
                    .toolbar {
                        ToolbarItem(placement: .navigationBarTrailing) {
                            NavigationLink {
                                CartView()
                                    .environmentObject(cartManager)
                            } label: {
                                Image(systemName: "cart")
                            }
                        }
                    }
                    .navigationTitle("Shop")
            }
        }
    }
}
