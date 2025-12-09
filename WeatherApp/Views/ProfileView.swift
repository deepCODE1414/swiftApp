//
//  ProfileView.swift
//  WeatherApp
//
//  Created by Dipshikha Singh on 08/07/25.
//

import SwiftUI

struct ProfileMenuItem: Identifiable {
    let id = UUID()
    let title: String
    let icon: String
    let color: Color
    let hasNotification: Bool
}

let profileMenuItems = [
    ProfileMenuItem(title: "My Orders", icon: "bag.fill", color: .pink, hasNotification: true),
    ProfileMenuItem(title: "Wishlist", icon: "heart.fill", color: .purple, hasNotification: false),
    ProfileMenuItem(title: "Beauty Profile", icon: "person.fill", color: .orange, hasNotification: false),
    ProfileMenuItem(title: "Payment Methods", icon: "creditcard.fill", color: .pink, hasNotification: false),
    ProfileMenuItem(title: "Addresses", icon: "location.fill", color: .purple, hasNotification: false),
    ProfileMenuItem(title: "Notifications", icon: "bell.fill", color: .orange, hasNotification: true),
    ProfileMenuItem(title: "Help & Support", icon: "questionmark.circle.fill", color: .pink, hasNotification: false),
    ProfileMenuItem(title: "Settings", icon: "gear.fill", color: .purple, hasNotification: false),
]

struct ProfileView: View {
    @State private var showEditProfile = false
    @State private var userName = "Dipshikha Singh"
    @State private var userEmail = "disphikha.singh@email.com"
    @State private var membershipLevel = "Beauty Expert"
    @State private var loyaltyPoints = "2,450"
    
    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                // Header Background
                ZStack {
                    if #available(iOS 16.0, *) {
                        LinearGradient(
                            colors: [.pink.opacity(0.8), .purple.opacity(0.6)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                        .frame(height: 280)
                        .clipShape(
                            .rect(
                                topLeadingRadius: 0,
                                bottomLeadingRadius: 30,
                                bottomTrailingRadius: 30,
                                topTrailingRadius: 0
                            )
                        )
                    } else {
                        // Fallback on earlier versions
                    };if #available(iOS 16.0, *) {
                        LinearGradient(
                            colors: [.pink.opacity(0.8), .purple.opacity(0.6)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                        .frame(height: 280)
                        .clipShape(
                            .rect(
                                topLeadingRadius: 0,
                                bottomLeadingRadius: 30,
                                bottomTrailingRadius: 30,
                                topTrailingRadius: 0
                            )
                        )
                    } else {
                        // Fallback on earlier versions
                    }
                    
                    VStack(spacing: 20) {
                        // Profile Picture
                        ZStack {
                            Circle()
                                .fill(Color.white.opacity(0.2))
                                .frame(width: 120, height: 120)
                                .overlay(
                                    Circle()
                                        .stroke(Color.white.opacity(0.3), lineWidth: 3)
                                )
                            
                            Image(systemName: "person.fill")
                                .font(.system(size: 50))
                                .foregroundColor(.white)
                            
                            // Camera button
                            Button(action: {}) {
                                Image(systemName: "camera.fill")
                                    .font(.caption)
                                    .foregroundColor(.white)
                                    .frame(width: 30, height: 30)
                                    .background(
                                        Circle()
                                            .fill(Color.pink)
                                            .shadow(color: .pink.opacity(0.3), radius: 3, x: 0, y: 2)
                                    )
                            }
                            .offset(x: 40, y: 40)
                        }
                        
                        // User Info
                        VStack(spacing: 8) {
                            Text(userName)
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                            
                            Text(userEmail)
                                .font(.subheadline)
                                .foregroundColor(.white.opacity(0.9))
                            
                            // Membership Badge
                            HStack {
                                Image(systemName: "crown.fill")
                                    .font(.caption)
                                    .foregroundColor(.white)
                                Text(membershipLevel)
                                    .font(.caption)
                                    .fontWeight(.bold)
                                    .foregroundColor(.white)
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 4)
                            .background(Color.white.opacity(0.2))
                            .cornerRadius(12)
                        }
                        
                        // Edit Profile Button
                        Button(action: {
                            showEditProfile = true
                        }) {
                            HStack {
                                Image(systemName: "pencil")
                                    .font(.caption)
                                Text("Edit Profile")
                                    .font(.subheadline)
                                    .fontWeight(.semibold)
                            }
                            .foregroundColor(.white)
                            .padding(.horizontal, 20)
                            .padding(.vertical, 8)
                            .background(Color.white.opacity(0.2))
                            .cornerRadius(20)
                        }
                    }
                    .padding(.top, 40)
                }
                
                // Stats Section
                HStack(spacing: 0) {
                    VStack {
                        Text("\(loyaltyPoints)")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.pink, .purple],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                        Text("Points")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity)
                    
                    Rectangle()
                        .fill(Color.gray.opacity(0.3))
                        .frame(width: 1, height: 40)
                    
                    VStack {
                        Text("24")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.pink, .purple],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                        Text("Orders")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity)
                    
                    Rectangle()
                        .fill(Color.gray.opacity(0.3))
                        .frame(width: 1, height: 40)
                    
                    VStack {
                        Text("12")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.pink, .purple],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                        Text("Reviews")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 20)
                .background(
                    RoundedRectangle(cornerRadius: 15)
                        .fill(.ultraThinMaterial)
                        .overlay(
                            RoundedRectangle(cornerRadius: 15)
                                .stroke(
                                    LinearGradient(
                                        colors: [.pink.opacity(0.3), .purple.opacity(0.2)],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    ),
                                    lineWidth: 1
                                )
                        )
                )
                .shadow(color: .pink.opacity(0.2), radius: 10, x: 0, y: 5)
                .padding(.horizontal, 20)
                .offset(y: -20)
                
                // Menu Items
                VStack(spacing: 15) {
                    ForEach(profileMenuItems) { item in
                        Button(action: {
                            // Handle menu item tap
                        }) {
                            HStack(spacing: 15) {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(
                                            LinearGradient(
                                                colors: [item.color.opacity(0.8), item.color.opacity(0.6)],
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing
                                            )
                                        )
                                        .frame(width: 45, height: 45)
                                        .shadow(color: item.color.opacity(0.3), radius: 5, x: 0, y: 2)
                                    
                                    Image(systemName: item.icon)
                                        .font(.system(size: 20))
                                        .foregroundColor(.white)
                                }
                                
                                Text(item.title)
                                    .font(.headline)
                                    .foregroundColor(.primary)
                                
                                Spacer()
                                
                                if item.hasNotification {
                                    Circle()
                                        .fill(Color.red)
                                        .frame(width: 8, height: 8)
                                }
                                
                                Image(systemName: "chevron.right")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            .padding(.horizontal, 20)
                            .padding(.vertical, 15)
                            .background(
                                RoundedRectangle(cornerRadius: 15)
                                    .fill(.ultraThinMaterial)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 15)
                                            .stroke(
                                                LinearGradient(
                                                    colors: [item.color.opacity(0.3), item.color.opacity(0.1)],
                                                    startPoint: .topLeading,
                                                    endPoint: .bottomTrailing
                                                ),
                                                lineWidth: 1
                                            )
                                    )
                            )
                            .shadow(color: item.color.opacity(0.2), radius: 5, x: 0, y: 2)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 10)
                
                // Logout Button
                Button(action: {
                    // Handle logout
                }) {
                    HStack {
                        Image(systemName: "rectangle.portrait.and.arrow.right")
                            .font(.headline)
                        Text("Log Out")
                            .font(.headline)
                            .fontWeight(.semibold)
                    }
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(
                        LinearGradient(
                            colors: [.red.opacity(0.8), .red.opacity(0.6)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(15)
                    .shadow(color: .red.opacity(0.3), radius: 10, x: 0, y: 5)
                }
                .padding(.horizontal, 20)
                .padding(.top, 30)
                .padding(.bottom, 20)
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
        .sheet(isPresented: $showEditProfile) {
            EditProfileView(userName: $userName, userEmail: $userEmail)
        }
    }
}

struct EditProfileView: View {
    @Binding var userName: String
    @Binding var userEmail: String
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                // Profile Picture
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [.pink.opacity(0.8), .purple.opacity(0.6)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 100, height: 100)
                        .shadow(color: .pink.opacity(0.3), radius: 10, x: 0, y: 5)
                    
                    Image(systemName: "person.fill")
                        .font(.system(size: 40))
                        .foregroundColor(.white)
                    
                    Button(action: {}) {
                        Image(systemName: "camera.fill")
                            .font(.caption)
                            .foregroundColor(.white)
                            .frame(width: 25, height: 25)
                            .background(
                                Circle()
                                    .fill(Color.pink)
                                    .shadow(color: .pink.opacity(0.3), radius: 3, x: 0, y: 2)
                            )
                    }
                    .offset(x: 35, y: 35)
                }
                .padding(.top, 20)
                
                // Form Fields
                VStack(spacing: 15) {
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Name")
                            .font(.headline)
                            .foregroundColor(.primary)
                        
                        TextField("Enter your name", text: $userName)
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(.ultraThinMaterial)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(Color.pink.opacity(0.3), lineWidth: 1)
                                    )
                            )
                    }
                    
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Email")
                            .font(.headline)
                            .foregroundColor(.primary)
                        
                        TextField("Enter your email", text: $userEmail)
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(.ultraThinMaterial)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(Color.pink.opacity(0.3), lineWidth: 1)
                                    )
                            )
                    }
                }
                .padding(.horizontal, 20)
                
                Spacer()
                
                // Save Button
                Button(action: {
                    dismiss()
                }) {
                    Text("Save Changes")
                        .font(.headline)
                        .fontWeight(.bold)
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
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 20)
            }
            .navigationTitle("Edit Profile")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(
                leading: Button("Cancel") {
                    dismiss()
                }
                .foregroundColor(.pink)
            )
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
        }
    }
}
