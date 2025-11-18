//
//  MainMenuView.swift
//  DF735
//
//  Created by IGOR on 11/11/2025.
//

import SwiftUI

struct MainMenuView: View {
    @State private var scaleEffect: CGFloat = 1.0
    
    var body: some View {
        NavigationView {
            ZStack {
                AppTheme.background
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 0) {
                        // Header illustration
                        VStack(spacing: 16) {
                            ZStack {
                                Circle()
                                    .fill(
                                        LinearGradient(
                                            colors: [AppTheme.buttonPrimary.opacity(0.3), AppTheme.accent.opacity(0.2)],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 180, height: 180)
                                
                                Text("✨")
                                    .font(.system(size: 90))
                                    .scaleEffect(scaleEffect)
                            }
                        }
                        .padding(.top, 60)
                        .padding(.bottom, 50)
                        
                        // Menu buttons
                        VStack(spacing: 20) {
                            // Games Section
                            Text("Mini Games")
                                .font(.headline)
                                .foregroundColor(AppTheme.textSecondary)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal, 40)
                                .padding(.top, 10)
                            
                            NavigationLink(destination: MiniGameView()) {
                                MenuButton(title: "Crossing Path", icon: "🎯", subtitle: "Avoid obstacles")
                            }
                            
                            NavigationLink(destination: EggCatchGameView()) {
                                MenuButton(title: "Gem Catch", icon: "💎", subtitle: "Catch falling gems")
                            }
                            
                            NavigationLink(destination: MemoryFeathersGameView()) {
                                MenuButton(title: "Crystal Match", icon: "🔮", subtitle: "Match the pairs")
                            }
                            
                            // Other Section
                            Text("Progress")
                                .font(.headline)
                                .foregroundColor(AppTheme.textSecondary)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal, 40)
                                .padding(.top, 20)
                            
                            NavigationLink(destination: RewardsView()) {
                                MenuButton(title: "Rewards", icon: "🎁", subtitle: "View collection")
                            }
                            
                            NavigationLink(destination: StatisticsView()) {
                                MenuButton(title: "Statistics", icon: "📊", subtitle: "Track progress")
                            }
                        }
                        .padding(.horizontal, 40)
                        .padding(.bottom, 40)
                    }
                    .frame(maxWidth: .infinity)
                }
            }
        }
        .navigationViewStyle(.stack)
        .navigationBarHidden(true)
        .onAppear {
            withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
                scaleEffect = 1.1
            }
        }
    }
}

struct MenuButton: View {
    let title: String
    let icon: String
    var subtitle: String? = nil
    @State private var isPressed = false
    
    var body: some View {
        HStack(spacing: 16) {
            Text(icon)
                .font(.system(size: 32))
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.title3)
                    .fontWeight(.semibold)
                    .foregroundColor(AppTheme.textPrimary)
                    .fixedSize(horizontal: false, vertical: true)
                    .lineLimit(2)
                    .minimumScaleFactor(0.9)
                
                if let subtitle = subtitle {
                    Text(subtitle)
                        .font(.caption)
                        .foregroundColor(AppTheme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                        .lineLimit(1)
                }
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.title3)
                .foregroundColor(AppTheme.textSecondary)
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 16)
        .frame(maxWidth: .infinity)
        .background(AppTheme.buttonPrimary)
        .cornerRadius(20)
        .shadow(color: AppTheme.buttonPrimary.opacity(0.4), radius: 8, y: 4)
        .scaleEffect(isPressed ? 0.95 : 1.0)
        .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isPressed)
    }
}

#Preview {
    MainMenuView()
        .environmentObject(GameStateManager())
}

