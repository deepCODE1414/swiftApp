//
//  CategoryView.swift
//  WeatherApp
//
//  Created by Dipshikha Singh on 08/07/25.
//

import SwiftUI

struct Category: Identifiable {
    let id = UUID()
    let name: String
    let imageName: String
    let itemCount: Int
    let backgroundColor: Color
}

let sampleCategories = [
    Category(name: "Lipsticks", imageName: "lipsticks", itemCount: 125, backgroundColor: Color.pink.opacity(0.8)),
    Category(name: "Face Wash", imageName: "facewashes", itemCount: 48, backgroundColor: Color.purple.opacity(0.7)),
    Category(name: "Moisturizers", imageName: "moisturizers", itemCount: 89, backgroundColor: Color.orange.opacity(0.6)),
    Category(name: "Eyeliners", imageName: "eyeliners", itemCount: 67, backgroundColor: Color.pink.opacity(0.6)),
    Category(name: "Foundation", imageName: "foundations", itemCount: 92, backgroundColor: Color.purple.opacity(0.5)),
    Category(name: "Mascara", imageName: "mascaras", itemCount: 34, backgroundColor: Color.pink.opacity(0.7)),
    Category(name: "Blush", imageName: "blushes", itemCount: 45, backgroundColor: Color.orange.opacity(0.7)),
    Category(name: "Concealer", imageName: "concealers", itemCount: 56, backgroundColor: Color.purple.opacity(0.6)),
]

struct CategoriesView: View {
    @State private var selectedCategory: Category?
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                // Header
                HStack {
                    VStack(alignment: .leading) {
                        Text("Categories")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.pink, .purple],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                        
                        Text("Find your perfect beauty products")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    
                    Spacer()
                    
                    Button(action: {}) {
                        Image(systemName: "magnifyingglass")
                            .font(.title2)
                            .foregroundColor(.white)
                            .frame(width: 40, height: 40)
                            .background(
                                Circle()
                                    .fill(
                                        LinearGradient(
                                            colors: [.pink, .purple],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                            )
                            .shadow(color: .pink.opacity(0.3), radius: 5, x: 0, y: 2)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 20)
                
                // Featured Category Banner
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 15) {
                        ForEach(sampleCategories.prefix(3)) { category in
                            ZStack {
                                RoundedRectangle(cornerRadius: 40)
                                    .fill(
                                        LinearGradient(
                                            colors: [category.backgroundColor, category.backgroundColor.opacity(0.6)],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .shadow(color: category.backgroundColor.opacity(0.4), radius: 10, x: 0, y: 5)
                                
                                HStack {
                                    VStack(alignment: .leading, spacing: 8) {
                                        Text("TRENDING")
                                            .font(.caption)
                                            .fontWeight(.bold)
                                            .foregroundColor(.white)
                                            .padding(.horizontal, 8)
                                            .padding(.vertical, 4)
                                            .background(Color.white.opacity(0.2))
                                            .cornerRadius(8)
                                        
                                        Text(category.name)
                                            .font(.title3)
                                            .fontWeight(.bold)
                                            .foregroundColor(.white)
                                        
                                        Text("\(category.itemCount) items")
                                            .font(.subheadline)
                                            .foregroundColor(.white.opacity(0.9))
                                        
                                        Button("Shop Now") {
                                            selectedCategory = category
                                        }
                                        .font(.caption)
                                     
                                        .foregroundColor(.white)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 6)
                                        .background(Color.white.opacity(0.2))
                                        .cornerRadius(15)
                                    }
                                    
                                    Spacer()
                                    
                                    Image(category.imageName)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 60, height: 60)
                                        .cornerRadius(12)
                                        .shadow(color: .black.opacity(0.2), radius: 5, x: 0, y: 2)
                                }
                                .padding(15)
                            }
                            .frame(width: 250, height: 120)
                        }
                    }
                    .padding(.horizontal, 20)
                }
                .padding(.top, 20)
                
                // All Categories Grid
                VStack(alignment: .leading, spacing: 15) {
                    HStack {
                        Text("All Categories")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.pink, .purple],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                        
                        Spacer()
                        
                        Button("View All") {
                            // Action
                        }
                        .foregroundColor(.pink)
                        .font(.subheadline)
                       
                    }
                    
                    LazyVGrid(columns: columns, spacing: 15) {
                        ForEach(sampleCategories) { category in
                            Button(action: {
                                selectedCategory = category
                            }) {
                                VStack(spacing: 12) {
                                    ZStack {
                                        // Neon glow effect
                                        RoundedRectangle(cornerRadius: 15)
                                            .fill(Color.pink.opacity(0.3))
                                            .blur(radius: 8)
                                            .frame(height: 90)
                                        
                                        Image(category.imageName)
                                            .resizable()
                                            .scaledToFit()
                                            .frame(height: 60)
                                            .cornerRadius(12)
                                            .shadow(color: .pink, radius: 3, x: 0, y: 2)
                                    }
                                    
                                    VStack(spacing: 4) {
                                        Text(category.name)
                                            .font(.headline)
                                            .fontWeight(.bold)
                                            .foregroundStyle(
                                                LinearGradient(
                                                    colors: [.pink, .purple],
                                                    startPoint: .leading,
                                                    endPoint: .trailing
                                                )
                                            )
                                        
                                        Text("\(category.itemCount) items")
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                    }
                                    
                                    // Quick action button
                                    HStack {
                                        Image(systemName: "heart")
                                            .font(.caption)
                                            .foregroundColor(.pink)
                                        
                                        Spacer()
                                        
                                        Text("Explore")
                                            .font(.caption)
                                            .fontWeight(.bold)
                                            .foregroundColor(.white)
                                            .padding(.horizontal, 8)
                                            .padding(.vertical, 4)
                                            .background(
                                                Capsule()
                                                    .fill(
                                                        LinearGradient(
                                                            colors: [.pink, .purple],
                                                            startPoint: .leading,
                                                            endPoint: .trailing
                                                        )
                                                    )
                                            )
                                    }
                                }
                                .padding(15)
                                .background(
                                    RoundedRectangle(cornerRadius: 20)
                                        .fill(.ultraThinMaterial)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 20)
                                                .stroke(
                                                    LinearGradient(
                                                        colors: [.pink.opacity(0.5), .purple.opacity(0.3)],
                                                        startPoint: .topLeading,
                                                        endPoint: .bottomTrailing
                                                    ),
                                                    lineWidth: 2
                                                )
                                        )
                                )
                                .shadow(color: .pink.opacity(0.3), radius: 10, x: 0, y: 5)
                                .scaleEffect(selectedCategory?.id == category.id ? 0.95 : 1.0)
                                .animation(.easeInOut(duration: 0.1), value: selectedCategory?.id)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 30)
            }
        }
        .background(
            RadialGradient(
                gradient: Gradient(colors: [
                    Color.pink.opacity(0.1),
                    Color.purple.opacity(0.05),
                    Color.pink.opacity(0.02)
                ]),
                center: .topLeading,
                startRadius: 100,
                endRadius: 800
            )
            .ignoresSafeArea()
        )
        .sheet(item: $selectedCategory) { category in
            CategoryDetailView(category: category)
        }
    }
}

struct CategoryDetailView: View {
    let category: Category
    
    var body: some View {
        VStack(spacing: 20) {
            Text(category.name)
                .font(.title)
                .fontWeight(.bold)
                .foregroundStyle(
                    LinearGradient(
                        colors: [.pink, .purple],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
            
            Image(category.imageName)
                .resizable()
                .scaledToFit()
                .frame(height: 200)
                .cornerRadius(20)
                .shadow(color: .pink.opacity(0.3), radius: 10, x: 0, y: 5)
            
            Text("\(category.itemCount) items available")
                .font(.title3)
                .foregroundColor(.secondary)
            
            Button("Start Shopping") {
                // Action
            }
            .font(.headline)
            .foregroundColor(.white)
            .padding()
            .frame(maxWidth: .infinity)
            .background(
                LinearGradient(
                    colors: [.pink, .purple],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .cornerRadius(15)
            .shadow(color: .pink.opacity(0.3), radius: 10, x: 0, y: 5)
            .padding(.horizontal, 20)
            
            Spacer()
        }
        .padding()
    }
}
