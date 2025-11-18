//
//  OnboardingView.swift
//  DF735
//
//  Created by IGOR on 11/11/2025.
//

import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var gameState: GameStateManager
    @State private var currentPage = 0
    @State private var opacity: Double = 0
    
    let onComplete: () -> Void
    
    let pages: [(text: String, emoji: String)] = [
        ("Every journey begins with a single step", "🌟"),
        ("Explore whimsical worlds with courage", "🌻"),
        ("Small steps lead to fun adventures", "✨")
    ]
    
    var body: some View {
        ZStack {
            AppTheme.background
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                Spacer()
                
                // Illustration area
                ZStack {
                    Circle()
                        .fill(AppTheme.buttonPrimary.opacity(0.2))
                        .frame(width: 200, height: 200)
                    
                    Text(pages[currentPage].emoji)
                        .font(.system(size: 100))
                        .id(currentPage)
                        .transition(.scale.combined(with: .opacity))
                }
                .padding(.bottom, 60)
                
                // Text content
                Text(pages[currentPage].text)
                    .font(.title2)
                    .fontWeight(.medium)
                    .foregroundColor(AppTheme.textPrimary)
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
                    .lineLimit(nil)
                    .padding(.horizontal, 40)
                    .frame(minHeight: 80)
                    .id("text\(currentPage)")
                    .transition(.opacity.combined(with: .move(edge: .trailing)))
                
                Spacer()
                
                // Page indicators
                HStack(spacing: 12) {
                    ForEach(0..<pages.count, id: \.self) { index in
                        Circle()
                            .fill(currentPage == index ? AppTheme.accent : AppTheme.accent.opacity(0.3))
                            .frame(width: 8, height: 8)
                            .animation(.easeInOut, value: currentPage)
                    }
                }
                .padding(.bottom, 40)
                
                // Action button
                Button(action: {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        if currentPage < pages.count - 1 {
                            currentPage += 1
                        } else {
                            gameState.completeOnboarding()
                            onComplete()
                        }
                    }
                }) {
                    Text(currentPage == pages.count - 1 ? "Let's Begin" : "Continue")
                        .font(.headline)
                        .foregroundColor(.white)
                        .fixedSize(horizontal: false, vertical: true)
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(AppTheme.accent)
                        .cornerRadius(16)
                        .shadow(color: AppTheme.accent.opacity(0.3), radius: 8, y: 4)
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 50)
            }
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 0.5)) {
                opacity = 1
            }
        }
    }
}

#Preview {
    OnboardingView(onComplete: {})
        .environmentObject(GameStateManager())
}






