//
//  ProductGridView.swift
//  WeatherApp
//
//  Created by Dipshikha Singh on 08/07/25.
//

import SwiftUI

struct Product: Identifiable {
    let id = UUID()
    let name: String
    let imageName: String
    let price: String
}

let sampleProducts = [
    Product(name: "Lipstick", imageName: "lipsticks", price: "₹4099/-"),
    Product(name: "Face Wash", imageName: "facewashes", price: "₹399/-"),
    Product(name: "Moisturizer", imageName: "moisturizer", price: "₹399/-"),
    Product(name: "Eyeliner", imageName: "eyeliners", price: "₹4999/-"),
]

struct ProductGridView: View {
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        LazyVGrid(columns: columns, spacing: 20) {
            ForEach(sampleProducts) { product in
                VStack(alignment: .leading) {
                    Image(product.imageName)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 100)
                        .cornerRadius(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(LinearGradient(
                                    gradient: Gradient(colors: [Color.pink.opacity(0.3), Color.pink.opacity(0.1)]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ), lineWidth: 1)
                        )
                    
                    Text(product.name)
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    Text(product.price)
                        .foregroundColor(.pink)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                }
                .padding()
                .background(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color.pink.opacity(0.05),
                            Color.pink.opacity(0.15),
                            Color.pink.opacity(0.08)
                        ]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .cornerRadius(16)
                .shadow(color: Color.pink.opacity(0.2), radius: 8, x: 0, y: 4)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.white.opacity(0.2), lineWidth: 1)
                )
            }
        }
        .padding(.horizontal)
        .background(
            LinearGradient(
                gradient: Gradient(colors: [
                    Color.pink.opacity(0.02),
                    Color.white,
                    Color.pink.opacity(0.03)
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
        )
    }
}
