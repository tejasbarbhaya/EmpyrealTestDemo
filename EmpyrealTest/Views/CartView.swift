//
//  CartView.swift
//  EmpyrealTest
//
//  Created by Tejash Barbhaya on 21/11/25.
//

import SwiftUI

struct CartView: View {
    @EnvironmentObject var cartManager: CartManager

    var body: some View {
        VStack {
            if cartManager.items.isEmpty {
                Text("Your cart is empty")
                    .font(.title2)
                    .foregroundColor(.gray)
                    .padding()
                Spacer()
            } else {
                List {
                    ForEach(cartManager.items) { cartItem in
                        CartItemRow(cartItem: cartItem)
                            .environmentObject(cartManager)
                    }
                    .onDelete(perform: deleteItems)
                }


                HStack {
                    Text("Total:")
                        .font(.headline)
                    Spacer()
                    Text(String(format: "$%.2f", cartManager.total))
                        .font(.headline)
                }
                .padding()

                Button(action: {
                    print("Checkout tapped, total = \(cartManager.total)")
                }) {
                    Text("Checkout")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.blue)
                        .cornerRadius(8)
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
        }
        .navigationTitle("Cart")
    }

    private func deleteItems(at offsets: IndexSet) {
        for index in offsets {
            let item = cartManager.items[index]
            cartManager.removeItem(item)
        }
    }
}

struct CartItemRow: View {
    @EnvironmentObject var cartManager: CartManager
    let cartItem: CartItem

    var body: some View {
        HStack(spacing: 16) {
            Text(cartItem.product.name)
                .font(.body)

            Spacer()
            
//            Button(action: {
//                cartManager.decreaseQuantity(for: cartItem)
//            }) {
//                Image(systemName: "minus.circle")
//                    .font(.title3)
//            }
            
            HStack(spacing: 8) {
                Text("\(cartItem.quantity)")
                    .font(.body)
                    .frame(minWidth: 30)
            }
            
//            Button(action: {
//                cartManager.addToCart(cartItem.product)
//            }) {
//                Image(systemName: "plus.circle")
//                    .font(.title3)
//            }

            Text(String(format: "$%.2f", cartItem.product.price * Double(cartItem.quantity)))
                .font(.body)
        }
        .padding(.vertical, 8)
    }
}
