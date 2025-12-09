//
//  HomeView.swift
//  WeatherApp
//
//  Created by Dipshikha Singh on 08/07/25.
//

import SwiftUI

struct ConfettiPiece: Identifiable {
    let id = UUID()
    var x: CGFloat
    var y: CGFloat
    var rotation: Double
    var color: Color
    var scale: CGFloat
    var velocity: CGVector
    var rotationSpeed: Double
}

struct PartyPopperView: View {
    @State private var confetti: [ConfettiPiece] = []
    @State private var animationTimer: Timer?
    
    let colors: [Color] = [.red, .blue, .green, .yellow, .orange, .purple, .pink, .cyan]
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                ForEach(confetti) { piece in
                    Rectangle()
                        .fill(piece.color)
                        .frame(width: 8, height: 8)
                        .rotationEffect(.degrees(piece.rotation))
                        .scaleEffect(piece.scale)
                        .position(x: piece.x, y: piece.y)
                }
            }
        }
        .onAppear {
            startConfetti()
        }
        .onDisappear {
            stopConfetti()
        }
    }
    
    private func startConfetti() {
        // Create initial burst
        createConfettiBurst()
        
        // Start animation timer
        animationTimer = Timer.scheduledTimer(withTimeInterval: 0.05, repeats: true) { _ in
            updateConfetti()
        }
        
        // Stop after 3 seconds
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
            stopConfetti()
        }
    }
    
    private func stopConfetti() {
        animationTimer?.invalidate()
        animationTimer = nil
        withAnimation(.easeOut(duration: 1.0)) {
            confetti.removeAll()
        }
    }
    
    private func createConfettiBurst() {
        let screenWidth = UIScreen.main.bounds.width
        let screenHeight = UIScreen.main.bounds.height
        
        for _ in 0..<50 {
            let piece = ConfettiPiece(
                x: CGFloat.random(in: 0...screenWidth),
                y: -50,
                rotation: Double.random(in: 0...360),
                color: colors.randomElement() ?? .blue,
                scale: CGFloat.random(in: 0.5...1.5),
                velocity: CGVector(
                    dx: CGFloat.random(in: -200...200),
                    dy: CGFloat.random(in: 100...300)
                ),
                rotationSpeed: Double.random(in: -10...10)
            )
            confetti.append(piece)
        }
    }
    
    private func updateConfetti() {
        for i in confetti.indices {
            confetti[i].x += confetti[i].velocity.dx * 0.05
            confetti[i].y += confetti[i].velocity.dy * 0.05
            confetti[i].rotation += confetti[i].rotationSpeed
            confetti[i].velocity.dy += 10 // gravity
            confetti[i].velocity.dx *= 0.99 // air resistance
        }
        
        // Remove confetti that's off screen
        confetti.removeAll { piece in
            piece.y > UIScreen.main.bounds.height + 100
        }
    }
}

struct HomeView: View {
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
                        
                        // 🛍️ Product Grid
                        ProductGridView()
                        
                        BrandScrollView()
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
            // Trigger confetti when home page appears
            showConfetti = true
            
            // Hide confetti after animation
            DispatchQueue.main.asyncAfter(deadline: .now() + 4.0) {
                showConfetti = false
            }
        }
    }
}

// Preview
struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}
