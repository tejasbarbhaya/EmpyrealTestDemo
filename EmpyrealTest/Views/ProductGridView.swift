//
//  ContentView.swift
//  EmpyrealTest
//
//  Created by Tejash Barbhaya on 21/11/25.
//

import SwiftUI

struct ProductGridView: View {
    @StateObject private var searchVM = SearchViewModel()
    @EnvironmentObject var cartManager: CartManager
    
    let allProducts: [Product]
    
    var filteredProducts: [Product] {
        guard !searchVM.debouncedQuery.isEmpty else {
            return allProducts
        }
        let lower = searchVM.debouncedQuery.lowercased()
        return allProducts.filter { product in
            product.name.lowercased().contains(lower)
            || product.category.lowercased().contains(lower)
        }
    }
    
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    @State private var showCart = false
    
    
    var body: some View {
        VStack {
            TextField("Search products...", text: $searchVM.query)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal)
                .padding(.top)
            
            ScrollView {
                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(filteredProducts, id: \.id) { product in
                        NavigationLink(value: product) {
                            ProductCardView(product: product)
                                .environmentObject(cartManager)
                        }
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Products")
        .onChange(of: searchVM.debouncedQuery) { newQuery in
            //print("Search now with: \(newQuery)")
        }
    }
}

struct ProductCardView: View {
    @EnvironmentObject var cartManager: CartManager
    let product: Product
    
    var body: some View {
        VStack(alignment: .leading) {
            AsyncImage(url: product.imageUrl) { phase in
                switch phase {
                case .empty:
                    Color.gray.opacity(0.3)
                        .frame(height: 120)
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(height: 120)
                        .clipped()
                case .failure:
                    Color.red.opacity(0.3)
                        .frame(height: 120)
                @unknown default:
                    EmptyView()
                }
            }
            .cornerRadius(8)
            
            
            VStack(alignment: .leading, spacing: 4) {
                Text(product.name)
                    .font(.headline)
                    .lineLimit(2)
                
                Text(String(format: "$%.2f", product.price))
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .foregroundColor(.yellow)
                        .font(.caption)
                    Text(String(format: "%.1f", product.rating))
                        .font(.caption)
                }
                
                Text(product.category)
                    .font(.caption)
                    .padding(.vertical, 2)
                    .padding(.horizontal, 4)
                    .background(Color.blue.opacity(0.1))
                    .cornerRadius(4)
                
                Button(action: {
                    cartManager.addToCart(product)
                }) {
                    Text("Add to Cart")
                        .font(.subheadline)
                        .foregroundColor(.white)
                        .padding(.vertical, 6)
                        .padding(.horizontal, 12)
                        .background(Color.green)
                        .cornerRadius(6)
                }
                .padding(.top, 8)
            }
            .padding([.leading, .bottom, .trailing], 8)
        }
        .background(Color.white)
        .cornerRadius(10)
        .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
    }
}

struct ProductGridView_Previews: PreviewProvider {
    static var previews: some View {
        ProductGridView(allProducts: sampleProducts)
            .previewDevice("iPhone 14")
    }
}
