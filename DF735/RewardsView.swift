//
//  RewardsView.swift
//  DF735
//
//  Created by IGOR on 11/11/2025.
//

import SwiftUI

struct RewardsView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var gameState: GameStateManager
    @State private var selectedFeather: Feather?
    @State private var showingDetail = false
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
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
                    
                    VStack(spacing: 2) {
                        Text("Feather Collection")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(AppTheme.textPrimary)
                            .fixedSize(horizontal: false, vertical: true)
                            .lineLimit(1)
                            .minimumScaleFactor(0.8)
                        Text("\(gameState.statistics.totalFeathersCollected) of \(FeatherCollection.allFeathers.count)")
                            .font(.caption)
                            .foregroundColor(AppTheme.textSecondary)
                            .fixedSize(horizontal: false, vertical: true)
                            .lineLimit(1)
                    }
                    
                    Spacer()
                    
                    // Spacer for alignment
                    Color.clear
                        .frame(width: 44)
                }
                .padding(.horizontal, 20)
                .padding(.top, 50)
                .padding(.bottom, 10)
                
                // Feather grid (scrollable)
                ScrollView(showsIndicators: false) {
                    LazyVGrid(columns: columns, spacing: 20) {
                        ForEach(FeatherCollection.allFeathers) { feather in
                            FeatherCard(
                                feather: feather,
                                isUnlocked: gameState.isFeatherUnlocked(feather.id)
                            )
                            .onTapGesture {
                                if gameState.isFeatherUnlocked(feather.id) {
                                    selectedFeather = feather
                                    withAnimation(.spring(response: 0.3)) {
                                        showingDetail = true
                                    }
                                }
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 10)
                    .padding(.bottom, 40)
                }
            }
            
            // Detail overlay
            if showingDetail, let feather = selectedFeather {
                Color.black.opacity(0.4)
                    .ignoresSafeArea()
                    .onTapGesture {
                        withAnimation(.spring(response: 0.3)) {
                            showingDetail = false
                        }
                    }
                
                FeatherDetailView(feather: feather)
                    .transition(.scale.combined(with: .opacity))
                    .onTapGesture {
                        withAnimation(.spring(response: 0.3)) {
                            showingDetail = false
                        }
                    }
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

struct FeatherCard: View {
    let feather: Feather
    let isUnlocked: Bool
    @State private var isAnimating = false
    
    var body: some View {
        VStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: isUnlocked ? 
                                [feather.featherColor.opacity(0.3), feather.featherColor.opacity(0.1)] :
                                [Color.gray.opacity(0.2), Color.gray.opacity(0.1)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 90, height: 90)
                
                if isUnlocked {
                    Text("🪶")
                        .font(.system(size: 50))
                        .foregroundColor(feather.featherColor)
                        .scaleEffect(isAnimating ? 1.1 : 1.0)
                } else {
                    Image(systemName: "lock.fill")
                        .font(.system(size: 30))
                        .foregroundColor(.gray.opacity(0.5))
                }
            }
            
            Text(feather.name)
                .font(.caption)
                .fontWeight(.medium)
                .foregroundColor(isUnlocked ? AppTheme.textPrimary : AppTheme.textSecondary)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
                .lineLimit(2)
                .minimumScaleFactor(0.85)
                .frame(height: 32)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(isUnlocked ? AppTheme.buttonPrimary.opacity(0.3) : Color.gray.opacity(0.1))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(isUnlocked ? feather.featherColor.opacity(0.5) : Color.clear, lineWidth: 2)
        )
        .onAppear {
            if isUnlocked {
                withAnimation(.easeInOut(duration: 2.0).repeatForever(autoreverses: true)) {
                    isAnimating = true
                }
            }
        }
    }
}

struct FeatherDetailView: View {
    let feather: Feather
    
    var body: some View {
        VStack(spacing: 20) {
            // Feather icon
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [feather.featherColor.opacity(0.3), feather.featherColor.opacity(0.1)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 140, height: 140)
                
                Text("🪶")
                    .font(.system(size: 80))
                    .foregroundColor(feather.featherColor)
            }
            
            // Name
            Text(feather.name)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(AppTheme.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
                .lineLimit(2)
                .multilineTextAlignment(.center)
            
            // Description
            Text(feather.description)
                .font(.body)
                .foregroundColor(AppTheme.textSecondary)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
                .lineLimit(nil)
                .padding(.horizontal, 20)
            
            // Requirement
            HStack {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(AppTheme.accent)
                Text("Unlocked!")
                    .font(.subheadline)
                    .foregroundColor(AppTheme.textPrimary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 8)
            .background(AppTheme.buttonPrimary.opacity(0.3))
            .cornerRadius(20)
        }
        .padding(40)
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(AppTheme.background)
                .shadow(color: .black.opacity(0.2), radius: 20)
        )
        .padding(40)
    }
}

#Preview {
    RewardsView()
        .environmentObject(GameStateManager())
}

