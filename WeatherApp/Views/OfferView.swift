//
//  OfferView.swift
//  WeatherApp
//
//  Created by Dipshikha Singh on 08/07/25.
//

import SwiftUI

struct Offer: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let discount: String
    let imageName: String
    let backgroundColor: Color
    let isFlashSale: Bool
}

let sampleOffers = [
    Offer(title: "Flash Sale", description: "Get up to 70% off on all lipsticks", discount: "70% OFF", imageName: "lipsticks", backgroundColor: Color.pink.opacity(0.8), isFlashSale: true),
    Offer(title: "Buy 2 Get 1", description: "On all face care products", discount: "BUY 2 GET 1", imageName: "facewashes", backgroundColor: Color.purple.opacity(0.7), isFlashSale: false),
    Offer(title: "New User Special", description: "Extra 50% off on first order", discount: "50% OFF", imageName: "moisturizer", backgroundColor: Color.pink.opacity(0.6), isFlashSale: false),
    Offer(title: "Weekend Deal", description: "Free shipping on orders above ₹999", discount: "FREE SHIPPING", imageName: "eyeliners", backgroundColor: Color.orange.opacity(0.7), isFlashSale: true),
]

struct OffersView: View {
    @State private var currentIndex = 0
    
    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                // Header
                HStack {
                    VStack(alignment: .leading) {
                        Text("Special Offers")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.pink, .purple],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                        
                        Text("Don't miss out on amazing deals!")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    
                    Spacer()
                    
                    Button(action: {}) {
                        Image(systemName: "bell.fill")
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
                .padding(.horizontal, 30)
                .padding(.top, 20)
                
                // Featured Offer Banner
                TabView(selection: $currentIndex) {
                    ForEach(0..<sampleOffers.count, id: \.self) { index in
                        let offer = sampleOffers[index]
                        
                        ZStack {
                            RoundedRectangle(cornerRadius: 20)
                                .fill(
                                    LinearGradient(
                                        colors: [offer.backgroundColor, offer.backgroundColor.opacity(0.6)],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .shadow(color: offer.backgroundColor.opacity(0.4), radius: 10, x: 0, y: 5)
                            
                            HStack {
                                VStack(alignment: .leading, spacing: 8) {
                                    if offer.isFlashSale {
                                        HStack {
                                            Image(systemName: "flame.fill")
                                                .foregroundColor(.white)
                                            Text("FLASH SALE")
                                                .font(.caption)
                                                .fontWeight(.bold)
                                                .foregroundColor(.white)
                                        }
                                        .padding(.horizontal, 8)
                                        .padding(.vertical, 4)
                                        .background(Color.red.opacity(0.8))
                                        .cornerRadius(12)
                                    }
                                    
                                    Text(offer.title)
                                        .font(.title2)
                                        .fontWeight(.bold)
                                        .foregroundColor(.white)
                                    
                                    Text(offer.description)
                                        .font(.subheadline)
                                        .foregroundColor(.white.opacity(0.9))
                                        .lineLimit(2)
                                    
                                    Text(offer.discount)
                                        .font(.title3)
                                        .fontWeight(.black)
                                        .foregroundColor(.white)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 6)
                                        .background(Color.white.opacity(0.2))
                                        .cornerRadius(8)
                                }
                                
                                Spacer()
                                
                                Image(offer.imageName)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 80, height: 80)
                                    .cornerRadius(12)
                                    .shadow(color: .black.opacity(0.2), radius: 5, x: 0, y: 2)
                            }
                            .padding(20)
                        }
                        .frame(height: 160)
                        .tag(index)
                    }
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                .frame(height: 160)
                .padding(.horizontal, 20)
                .padding(.top, 20)
                
                // Page Indicator
                HStack {
                    ForEach(0..<sampleOffers.count, id: \.self) { index in
                        Circle()
                            .fill(index == currentIndex ? Color.pink : Color.gray.opacity(0.3))
                            .frame(width: 8, height: 8)
                            .scaleEffect(index == currentIndex ? 1.2 : 1.0)
                            .animation(.easeInOut(duration: 0.3), value: currentIndex)
                    }
                }
                .padding(.top, 10)
                
                // Quick Deals Section
                VStack(alignment: .leading, spacing: 15) {
                    HStack {
                        Text("Quick Deals")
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
                        
                        Button("See All") {
                            // Action
                        }
                        .foregroundColor(.pink)
                        .font(.subheadline)
                       
                    }
                    
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 15) {
                        ForEach(sampleOffers) { offer in
                            VStack(spacing: 10) {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 15)
                                        .fill(Color.pink.opacity(0.3))
                                        .blur(radius: 8)
                                        .frame(height: 90)
                                    
                                    Image(offer.imageName)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(height: 60)
                                        .cornerRadius(12)
                                        .shadow(color: .pink, radius: 3, x: 0, y: 2)
                                }
                                
                                Text(offer.title)
                                    .font(.headline)
                                    .fontWeight(.bold)
                                    .foregroundStyle(
                                        LinearGradient(
                                            colors: [.pink, .purple],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                
                                Text(offer.discount)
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
                            .padding(15)
                            .background(
                                RoundedRectangle(cornerRadius: 20)
                                    .fill(.ultraThinMaterial)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 20)
                                            .stroke(
                                                LinearGradient(
                                                    colors: [.white.opacity(0.5), .white.opacity(0.3)],
                                                    startPoint: .topLeading,
                                                    endPoint: .bottomTrailing
                                                ),
                                                lineWidth: 2
                                            )
                                    )
                            )
                            .shadow(color: .white.opacity(0.3), radius: 10, x: 0, y: 5)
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
        .onAppear {
            // Auto-scroll timer
            Timer.scheduledTimer(withTimeInterval: 3.0, repeats: true) { _ in
                withAnimation(.easeInOut(duration: 0.5)) {
                    currentIndex = (currentIndex + 1) % sampleOffers.count
                }
            }
        }
    }
}
