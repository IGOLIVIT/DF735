//
//  StatisticsView.swift
//  DF735
//
//  Created by IGOR on 11/11/2025.
//

import SwiftUI

struct StatisticsView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var gameState: GameStateManager
    @State private var showingResetAlert = false
    
    var body: some View {
        ZStack {
            AppTheme.background
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header (fixed at top)
                HStack {
                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "chevron.left")
                            .font(.title2)
                            .foregroundColor(AppTheme.textPrimary)
                            .padding(12)
                            .background(AppTheme.background.opacity(0.9))
                            .clipShape(Circle())
                    }
                    
                    Spacer()
                    
                    Text("Statistics")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(AppTheme.textPrimary)
                        .fixedSize(horizontal: false, vertical: true)
                        .lineLimit(1)
                    
                    Spacer()
                    
                    // Spacer for alignment
                    Color.clear
                        .frame(width: 44)
                }
                .padding(.horizontal, 20)
                .padding(.top, 50)
                .padding(.bottom, 10)
                
                // Scrollable content
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        // Stats cards
                        VStack(spacing: 20) {
                            StatCard(
                                icon: "🪶",
                                title: "Feathers Collected",
                                value: "\(gameState.statistics.totalFeathersCollected)",
                                color: AppTheme.buttonPrimary
                            )
                            
                            StatCard(
                                icon: "🎯",
                                title: "Rounds Completed",
                                value: "\(gameState.statistics.roundsCompleted)",
                                color: AppTheme.accent
                            )
                            
                            StatCard(
                                icon: "⭐",
                                title: "Best Score",
                                value: "\(gameState.statistics.bestScore)",
                                color: Color(hex: "98D8C8")
                            )
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 10)
                        
                        // Progress section
                        VStack(spacing: 16) {
                            Text("Your Journey")
                                .font(.headline)
                                .foregroundColor(AppTheme.textPrimary)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .fixedSize(horizontal: false, vertical: true)
                            
                            VStack(spacing: 12) {
                                ProgressRow(
                                    title: "Collection Progress",
                                    current: gameState.statistics.totalFeathersCollected,
                                    total: FeatherCollection.allFeathers.count,
                                    color: AppTheme.buttonPrimary
                                )
                                
                                if gameState.statistics.totalFeathersCollected < FeatherCollection.allFeathers.count {
                                    let nextFeather = FeatherCollection.allFeathers.first { feather in
                                        !gameState.isFeatherUnlocked(feather.id)
                                    }
                                    
                                    if let nextFeather = nextFeather {
                                        VStack(spacing: 8) {
                                            Text("Next Feather")
                                                .font(.caption)
                                                .foregroundColor(AppTheme.textSecondary)
                                                .frame(maxWidth: .infinity, alignment: .leading)
                                                .fixedSize(horizontal: false, vertical: true)
                                            
                                            HStack {
                                                Text("🪶")
                                                    .font(.title3)
                                                
                                                VStack(alignment: .leading, spacing: 4) {
                                                    Text(nextFeather.name)
                                                        .font(.subheadline)
                                                        .fontWeight(.medium)
                                                        .foregroundColor(AppTheme.textPrimary)
                                                        .fixedSize(horizontal: false, vertical: true)
                                                        .lineLimit(2)
                                                    
                                                    Text("Complete \(nextFeather.unlockRequirement) rounds")
                                                        .font(.caption)
                                                        .foregroundColor(AppTheme.textSecondary)
                                                        .fixedSize(horizontal: false, vertical: true)
                                                        .lineLimit(1)
                                                }
                                                
                                                Spacer()
                                                
                                                Text("\(gameState.statistics.roundsCompleted)/\(nextFeather.unlockRequirement)")
                                                    .font(.caption)
                                                    .fontWeight(.semibold)
                                                    .foregroundColor(AppTheme.accent)
                                            }
                                            .padding(16)
                                            .background(AppTheme.buttonPrimary.opacity(0.2))
                                            .cornerRadius(12)
                                        }
                                    }
                                } else {
                                    HStack {
                                        Text("🎉")
                                            .font(.title2)
                                        Text("All feathers collected!")
                                            .font(.subheadline)
                                            .fontWeight(.medium)
                                            .foregroundColor(AppTheme.textPrimary)
                                            .fixedSize(horizontal: false, vertical: true)
                                            .lineLimit(2)
                                    }
                                    .frame(maxWidth: .infinity)
                                    .padding(16)
                                    .background(AppTheme.buttonPrimary.opacity(0.3))
                                    .cornerRadius(12)
                                }
                            }
                        }
                        .padding(.horizontal, 20)
                        
                        // Reset section
                        VStack(spacing: 12) {
                            Text("Reset Progress")
                                .font(.headline)
                                .foregroundColor(AppTheme.textPrimary)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .fixedSize(horizontal: false, vertical: true)
                            
                            Text("This will clear all your statistics and collected feathers. This action cannot be undone.")
                                .font(.caption)
                                .foregroundColor(AppTheme.textSecondary)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .fixedSize(horizontal: false, vertical: true)
                                .lineLimit(nil)
                            
                            Button(action: {
                                showingResetAlert = true
                            }) {
                                HStack {
                                    Image(systemName: "arrow.counterclockwise")
                                    Text("Reset All Progress")
                                        .fixedSize(horizontal: false, vertical: true)
                                        .lineLimit(1)
                                        .minimumScaleFactor(0.8)
                                }
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .frame(height: 56)
                                .background(AppTheme.accent)
                                .cornerRadius(16)
                                .shadow(color: AppTheme.accent.opacity(0.3), radius: 8, y: 4)
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 40)
                    }
                }
            }
        }
        .navigationBarBackButtonHidden(true)
        .alert("Reset Progress?", isPresented: $showingResetAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Reset", role: .destructive) {
                gameState.resetProgress()
            }
        } message: {
            Text("Are you sure you want to reset all your progress? This action cannot be undone.")
        }
    }
}

struct StatCard: View {
    let icon: String
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 20) {
            ZStack {
                Circle()
                    .fill(color.opacity(0.2))
                    .frame(width: 70, height: 70)
                
                Text(icon)
                    .font(.system(size: 36))
            }
            
            VStack(alignment: .leading, spacing: 6) {
                Text(title)
                    .font(.subheadline)
                    .foregroundColor(AppTheme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
                    .lineLimit(1)
                
                Text(value)
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(AppTheme.textPrimary)
                    .fixedSize(horizontal: false, vertical: true)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
            
            Spacer()
        }
        .padding(20)
        .background(color.opacity(0.1))
        .cornerRadius(20)
    }
}

struct ProgressRow: View {
    let title: String
    let current: Int
    let total: Int
    let color: Color
    
    var progress: Double {
        guard total > 0 else { return 0 }
        return Double(current) / Double(total)
    }
    
    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Text(title)
                    .font(.subheadline)
                    .foregroundColor(AppTheme.textPrimary)
                    .fixedSize(horizontal: false, vertical: true)
                    .lineLimit(1)
                
                Spacer()
                
                Text("\(Int(progress * 100))%")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(AppTheme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.gray.opacity(0.2))
                        .frame(height: 12)
                    
                    RoundedRectangle(cornerRadius: 8)
                        .fill(color)
                        .frame(width: geometry.size.width * progress, height: 12)
                        .animation(.spring(response: 0.5), value: progress)
                }
            }
            .frame(height: 12)
        }
    }
}

#Preview {
    StatisticsView()
        .environmentObject(GameStateManager())
}

