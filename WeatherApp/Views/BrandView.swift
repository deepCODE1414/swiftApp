//
//  BrandView.swift
//  WeatherApp
//
//  Created by Dipshikha Singh on 08/07/25.
//

import SwiftUI

struct Brand: Identifiable {
    let id = UUID()
    let name: String
    let logo: String // SF Symbol name for now
    let gradientColors: [Color]
    let tagline: String
}

let sampleBrands = [
    Brand(name: "Cetaphil", logo: "facewashes", gradientColors: [.blue, .cyan], tagline: "Gentle Skincare"),
    Brand(name: "Minimalist", logo: "minimalist", gradientColors: [.green, .mint], tagline: "Simple Beauty"),
    Brand(name: "The Ordinary", logo: "ordinary", gradientColors: [.orange, .yellow], tagline: "Clinical Beauty"),
    Brand(name: "Maybelline", logo: "maybelline", gradientColors: [.red, .pink], tagline: "Make it Happen"),
    Brand(name: "Clinique", logo: "moisturizers", gradientColors: [.purple, .indigo], tagline: "Allergy Tested"),
    Brand(name: "Dot & Key", logo: "dotandkey", gradientColors: [.pink, .purple], tagline: "Korean Beauty"),
    Brand(name: "Aqualogica", logo: "aqualogica", gradientColors: [.blue, .teal], tagline: "Hydrating Care"),
    Brand(name: "Nykaa", logo: "nykaa", gradientColors: [.pink, .purple], tagline: "Beauty Simplified")
]

struct BrandCard: View {
    let brand: Brand
    @State private var isPressed = false
    
    var body: some View {
        VStack(spacing: 6) {
            // Logo with gradient background
            Image(brand.logo)
                .resizable()
                .scaledToFit()
                .frame(height: 100)
                .cornerRadius(8)
//            .shadow(color: brand.gradientColors.first?.opacity(0.3) ?? .clear, radius: 8, x: 0, y: 4)
            
            // Brand name
            Text(brand.name)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.primary)
                .multilineTextAlignment(.center)
                .lineLimit(2)
            
            // Tagline
            Text(brand.tagline)
                .font(.system(size: 10, weight: .regular))
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .lineLimit(1)
        }
        .frame(width: 100, height: 120)
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(
                    LinearGradient(
                        gradient: Gradient(colors: [.pink.opacity(0.3), .purple.opacity(0.3)]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1
                )
        )
        .scaleEffect(isPressed ? 0.95 : 1.0)
        .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isPressed)
        .onTapGesture {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                isPressed = true
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                    isPressed = false
                }
            }
        }
    }
}

struct BrandGridView: View {
    let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Section Header
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Shop by Brands")
                        .font(.system(size: 22, weight: .bold))
                        .foregroundStyle(
                            LinearGradient(
                                gradient: Gradient(colors: [.pink, .purple]),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                    
                    Text("Discover your favorite beauty brands")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                Button(action: {
                    // View all brands action
                }) {
                    HStack(spacing: 4) {
                        Text("View All")
                            .font(.system(size: 14, weight: .medium))
                        Image(systemName: "chevron.right")
                            .font(.system(size: 12, weight: .medium))
                    }
                    .foregroundStyle(
                        LinearGradient(
                            gradient: Gradient(colors: [.pink, .purple]),
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                }
            }
            .padding(.horizontal)
            
            // Brands Grid
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(sampleBrands) { brand in
                    BrandCard(brand: brand)
                }
            }
            .padding(.horizontal)
        }
        .padding(.vertical, 8)
        .background(
            LinearGradient(
                gradient: Gradient(colors: [
                    .pink.opacity(0.02),
                    .purple.opacity(0.02),
                    .white.opacity(0.5)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
    }
}

// Horizontal Scroll Version with Cards
struct BrandScrollView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Section Header
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Shop by Brands")
                        .font(.system(size: 22, weight: .bold))
                        .foregroundStyle(
                            LinearGradient(
                                gradient: Gradient(colors: [.pink, .purple]),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                    
                    Text("Discover your favorite beauty brands")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                Button(action: {
                    // View all brands action
                }) {
                    HStack(spacing: 4) {
                        Text("View All")
                            .font(.system(size: 14, weight: .medium))
                        Image(systemName: "chevron.right")
                            .font(.system(size: 12, weight: .medium))
                    }
                    .foregroundStyle(
                        LinearGradient(
                            gradient: Gradient(colors: [.pink, .purple]),
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                }
            }
            .padding(.horizontal)
            
            // Horizontal Scroll with Cards
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(sampleBrands) { brand in
                        BrandCard(brand: brand)
                    }
                }
                .padding(.horizontal)
            }
        }
        .padding(.vertical, 8)
        .background(
            LinearGradient(
                gradient: Gradient(colors: [
                    .pink.opacity(0.02),
                    .purple.opacity(0.02),
                    .white.opacity(0.5)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
    }
}

// Updated HomeView with Horizontal Brand Section
struct UpdatedHomeView: View {
    @State private var showConfetti = false
    
    var body: some View {
        NavigationView {
            ZStack {
                ScrollView {
                    VStack(spacing: 20) {
                        SearchBarView()
                        
                        Image("banner")
                            .resizable()
                            .scaledToFit()
                            .cornerRadius(10)
                            .padding(.horizontal)
                        
                        // 📚 Categories Scroll
                        CategoriesScrollView()
                        
                        // 🏷️ Brands Section - Horizontal Scrollable
                        BrandScrollView()
                        
                        // 🛍️ Product Grid
                        ProductGridView()
                    }
                }
                .navigationTitle("dEMURE")
                
                // Party Popper Overlay
                if showConfetti {
                    PartyPopperView()
                        .allowsHitTesting(false)
                }
            }
        }
        .onAppear {
            showConfetti = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 4.0) {
                showConfetti = false
            }
        }
    }
}

// Preview
struct BrandGridView_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            BrandGridView()
            Spacer()
        }
        .background(Color(.systemGroupedBackground))
    }
}
