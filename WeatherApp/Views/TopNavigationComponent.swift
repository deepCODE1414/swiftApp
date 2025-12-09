//
//  CommonNavigationIcons.swift
//  WeatherApp
//
//  Created by Dipshikha Singh on 28/07/25.
//

import SwiftUI


struct CommonNavigationIcons: View {
    @State private var cartCount: Int = 0
    @State private var wishlistCount: Int = 0
    @State private var notificationCount: Int = 0
    
    var body: some View {
        HStack(spacing: 15) {
            // Notification Icon
            NavigationIconButton(
                systemName: "bell",
                count: notificationCount,
                action: {
                    // Handle notification tap
                    print("Notification tapped")
                }
            )
            
            // Wishlist Icon
            NavigationIconButton(
                systemName: "heart",
                count: wishlistCount,
                action: {
                    // Handle wishlist tap
                    print("Wishlist tapped")
                }
            )
            
            // Cart Icon
            NavigationIconButton(
                systemName: "bag",
                count: cartCount,
                action: {
                    // Handle cart tap
                    print("Cart tapped")
                }
            )
        }
    }
}

// MARK: - Individual Navigation Icon Button
struct NavigationIconButton: View {
    let systemName: String
    let count: Int
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            ZStack {
                Image(systemName: systemName)
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(.primary)
                
                // Badge for count
                if count > 0 {
                    Text("\(count)")
                        .font(.system(size: 10, weight: .bold))
                        .foregroundColor(.white)
                        .frame(minWidth: 16, minHeight: 16)
                        .background(Color.red)
                        .clipShape(Circle())
                        .offset(x: 12, y: -12)
                }
            }
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Observable Object for Managing Counts
class NavigationIconsViewModel: ObservableObject {
    @Published var cartCount: Int = 0
    @Published var wishlistCount: Int = 0
    @Published var notificationCount: Int = 0
    
    static let shared = NavigationIconsViewModel()
    
    private init() {}
    
    func updateCartCount(_ count: Int) {
        cartCount = count
    }
    
    func updateWishlistCount(_ count: Int) {
        wishlistCount = count
    }
    
    func updateNotificationCount(_ count: Int) {
        notificationCount = count
    }
    
    func addToCart() {
        cartCount += 1
    }
    
    func removeFromCart() {
        if cartCount > 0 {
            cartCount -= 1
        }
    }
    
    func addToWishlist() {
        wishlistCount += 1
    }
    
    func removeFromWishlist() {
        if wishlistCount > 0 {
            wishlistCount -= 1
        }
    }
    
    func markNotificationAsRead() {
        if notificationCount > 0 {
            notificationCount -= 1
        }
    }
}

// MARK: - Enhanced Navigation Icons with ViewModel
struct SmartNavigationIcons: View {
    @StateObject private var viewModel = NavigationIconsViewModel.shared
    
    var body: some View {
        HStack(spacing: 15) {
            // Notification Icon
            NavigationIconButton(
                systemName: "bell",
                count: viewModel.notificationCount,
                action: {
                    // Navigate to notifications
                    print("Navigate to notifications")
                }
            )
            
            // Wishlist Icon
            NavigationIconButton(
                systemName: "heart",
                count: viewModel.wishlistCount,
                action: {
                    // Navigate to wishlist
                    print("Navigate to wishlist")
                }
            )
            
            // Cart Icon
            NavigationIconButton(
                systemName: "bag",
                count: viewModel.cartCount,
                action: {
                    // Navigate to cart
                    print("Navigate to cart")
                }
            )
        }
    }
}

// MARK: - Animated Navigation Icons
struct AnimatedNavigationIcons: View {
    @StateObject private var viewModel = NavigationIconsViewModel.shared
    @State private var bounceCart = false
    @State private var bounceWishlist = false
    @State private var bounceNotification = false
    
    var body: some View {
        HStack(spacing: 15) {
            // Notification Icon with Animation
            Button(action: {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                    bounceNotification.toggle()
                }
                print("Navigate to notifications")
            }) {
                ZStack {
                    Image(systemName: bounceNotification ? "bell.fill" : "bell")
                        .font(.system(size: 20, weight: .medium))
                        .foregroundColor(.primary)
                        .scaleEffect(bounceNotification ? 1.2 : 1.0)
                    
                    if viewModel.notificationCount > 0 {
                        Text("\(viewModel.notificationCount)")
                            .font(.system(size: 10, weight: .bold))
                            .foregroundColor(.white)
                            .frame(minWidth: 16, minHeight: 16)
                            .background(Color.red)
                            .clipShape(Circle())
                            .offset(x: 12, y: -12)
                    }
                }
            }
            .buttonStyle(PlainButtonStyle())
            
            // Wishlist Icon with Animation
            Button(action: {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                    bounceWishlist.toggle()
                }
                print("Navigate to wishlist")
            }) {
                ZStack {
                    Image(systemName: bounceWishlist ? "heart.fill" : "heart")
                        .font(.system(size: 20, weight: .medium))
                        .foregroundColor(bounceWishlist ? .red : .primary)
                        .scaleEffect(bounceWishlist ? 1.2 : 1.0)
                    
                    if viewModel.wishlistCount > 0 {
                        Text("\(viewModel.wishlistCount)")
                            .font(.system(size: 10, weight: .bold))
                            .foregroundColor(.white)
                            .frame(minWidth: 16, minHeight: 16)
                            .background(Color.red)
                            .clipShape(Circle())
                            .offset(x: 12, y: -12)
                    }
                }
            }
            .buttonStyle(PlainButtonStyle())
            
            // Cart Icon with Animation
            Button(action: {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                    bounceCart.toggle()
                }
                print("Navigate to cart")
            }) {
                ZStack {
                    Image(systemName: bounceCart ? "bag.fill" : "bag")
                        .font(.system(size: 20, weight: .medium))
                        .foregroundColor(.primary)
                        .scaleEffect(bounceCart ? 1.2 : 1.0)
                    
                    if viewModel.cartCount > 0 {
                        Text("\(viewModel.cartCount)")
                            .font(.system(size: 10, weight: .bold))
                            .foregroundColor(.white)
                            .frame(minWidth: 16, minHeight: 16)
                            .background(Color.red)
                            .clipShape(Circle())
                            .offset(x: 12, y: -12)
                    }
                }
            }
            .buttonStyle(PlainButtonStyle())
        }
    }
}//
//  TopNavigationComponent.swift
//  WeatherApp
//
//  Created by Dipshikha Singh on 28/07/25.
//

