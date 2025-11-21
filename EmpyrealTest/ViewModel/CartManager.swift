//
//  CartManager.swift
//  EmpyrealTest
//
//  Created by Tejash Barbhaya on 21/11/25.
//
import SwiftUI
import Combine

class CartManager: ObservableObject {
    @Published var items: [CartItem] = []

    func addToCart(_ product: Product) {
        if let index = items.firstIndex(where: { $0.product.productId == product.productId }) {
            items[index].quantity += 1
        } else {
            let newItem = CartItem(product: product, quantity: 1)
            items.append(newItem)
        }
    }

    func decreaseQuantity(for cartItem: CartItem) {
        guard let index = items.firstIndex(where: { $0.product.productId == cartItem.product.productId }) else { return }
        if items[index].quantity > 1 {
            items[index].quantity -= 1
        } else {
            items.remove(at: index)
        }
    }

    func removeItem(_ cartItem: CartItem) {
        items.removeAll { $0.id == cartItem.id }
    }

    var total: Double {
        items.reduce(0) { partial, cartItem in
            partial + (cartItem.product.price * Double(cartItem.quantity))
        }
    }
}
