//
//  ContentView.swift
//  DF735
//
//  Created by IGOR on 11/11/2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var gameState = GameStateManager()
    
    var body: some View {
        Group {
            if gameState.statistics.hasSeenOnboarding {
                MainMenuView()
            } else {
                OnboardingView(onComplete: {
                    // Onboarding completed - state will update automatically
                })
            }
        }
        .environmentObject(gameState)
    }
}

#Preview {
    ContentView()
}
