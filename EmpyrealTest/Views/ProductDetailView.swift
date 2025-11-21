//
//  ProductDetailView.swift
//  EmpyrealTest
//
//  Created by Tejash Barbhaya on 21/11/25.
//

import SwiftUI

struct ProductDetailView: View {
    @EnvironmentObject var cartManager: CartManager   // assuming you already have CartManager
    @StateObject var viewModel: ProductDetailViewModel
    
    @State private var selectedImageIndex = 0
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                TabView(selection: $selectedImageIndex) {
                    ForEach(Array(viewModel.product.images.enumerated()), id: \.offset) { index, url in
                        AsyncImage(url: url) { phase in
                            switch phase {
                            case .empty:
                                Color.gray.opacity(0.3)
                            case .success(let image):
                                image
                                  .resizable()
                                  .scaledToFit()
                            case .failure:
                                Color.red.opacity(0.3)
                            @unknown default:
                                EmptyView()
                            }
                        }
                        .tag(index)
                        .frame(height: 300)
                        .clipped()
                    }
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .automatic))
                .indexViewStyle(PageIndexViewStyle(backgroundDisplayMode: .always))
                .frame(height: 300)
                
                
                VStack(alignment: .leading, spacing: 8) {
                    Text(viewModel.product.name)
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text(String(format: "$%.2f", viewModel.product.price))
                        .font(.title2)
                        .foregroundColor(.green)
                    
                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                        Text(String(format: "%.1f", viewModel.product.rating))
                        Text("(\(viewModel.product.reviewCount) reviews)")
                            .foregroundColor(.secondary)
                    }
                }
                .padding(.horizontal)
                
                
                Text(viewModel.stockText)
                    .font(.caption)
                    .foregroundColor(viewModel.product.inStock ? .green : .red)
                    .padding(.horizontal)
                
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("Description")
                        .font(.headline)
                    Text(viewModel.product.description)
                        .font(.body)
                }
                .padding(.horizontal)
                
                
                VStack(alignment: .leading, spacing: 12) {
                    Text("Reviews")
                        .font(.headline)
                    
                    if viewModel.reviews.isEmpty {
                        Text("No reviews yet.")
                            .foregroundColor(.secondary)
                            .font(.subheadline)
                    } else {
                        ForEach(viewModel.reviews) { review in
                            ReviewRow(review: review)
                                .padding(.vertical, 4)
                        }
                    }
                }
                .padding(.horizontal)
                
                Spacer(minLength: 24)
                
                HStack(spacing: 16) {
                    Button(action: {
                        cartManager.addToCart(Product(
                            productId: viewModel.product.productId,
                            name: viewModel.product.name,
                            price: viewModel.product.price,
                            rating: viewModel.product.rating,
                            category: viewModel.product.category,
                            imageUrl: viewModel.product.imageUrl,
                            images: viewModel.product.images,
                            reviewCount: viewModel.product.reviewCount,
                            inStock: viewModel.product.inStock,
                            description: viewModel.product.category,
                        ))
                    }) {
                        Text("Add to Cart")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(viewModel.product.inStock ? Color.blue : Color.gray)
                            .cornerRadius(8)
                    }
                    .disabled(!viewModel.product.inStock)
                    
                    Button(action: {
                        print("Buy Now tapped for \(viewModel.product.name)")
                    }) {
                        Text("Buy Now")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(viewModel.product.inStock ? Color.orange : Color.gray)
                            .cornerRadius(8)
                    }
                    .disabled(!viewModel.product.inStock)
                }
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
        .navigationTitle("Product Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct ReviewRow: View {
    let review: Review
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(review.author)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                Spacer()
                Text(review.date, style: .date)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            HStack(spacing: 4) {
                ForEach(0..<5) { star in
                    Image(systemName: star < Int(review.rating.rounded()) ? "star.fill" : "star")
                        .foregroundColor(.yellow)
                        .font(.caption)
                }
                Text(String(format: "%.1f", review.rating))
                    .font(.caption)
            }
            Text(review.text)
                .font(.body)
        }
    }
}
