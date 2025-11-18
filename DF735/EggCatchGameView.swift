//
//  EggCatchGameView.swift
//  DF735
//
//  Created by IGOR on 11/11/2025.
//

import SwiftUI
import Combine

struct EggCatchGameView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var gameState: GameStateManager
    @StateObject private var gameEngine = EggCatchEngine()
    
    var body: some View {
        ZStack {
            // Background
            LinearGradient(
                colors: [Color(hex: "FFE5B4"), Color(hex: "FFD4A3")],
                startPoint: .top,
                endPoint: .bottom
            )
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
                    
                    VStack(spacing: 4) {
                        Text("Score")
                            .font(.caption)
                            .foregroundColor(AppTheme.textSecondary)
                        Text("\(gameEngine.score)")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(AppTheme.textPrimary)
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 8)
                    .background(AppTheme.background.opacity(0.9))
                    .cornerRadius(20)
                    
                    Spacer()
                    
                    VStack(spacing: 4) {
                        Text("Lives")
                            .font(.caption)
                            .foregroundColor(AppTheme.textSecondary)
                        HStack(spacing: 4) {
                            ForEach(0..<3) { index in
                                Text(index < gameEngine.lives ? "❤️" : "🖤")
                                    .font(.caption)
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(AppTheme.background.opacity(0.9))
                    .cornerRadius(20)
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
                .padding(.bottom, 10)
                
                // Scrollable game area
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 0) {
                        // Game area
                        if gameEngine.gameState == .playing {
                            EggCatchPlayArea(gameEngine: gameEngine)
                        } else if gameEngine.gameState == .gameOver {
                            EggCatchGameOverView(
                                score: gameEngine.score,
                                onRestart: {
                                    gameEngine.startGame()
                                },
                                onExit: {
                                    gameState.completeRound(score: gameEngine.score)
                                    dismiss()
                                }
                            )
                        } else {
                            EggCatchStartView(onStart: {
                                gameEngine.startGame()
                            })
                        }
                    }
                    .frame(minHeight: UIScreen.main.bounds.height - 100)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
        .onAppear {
            gameEngine.setup()
        }
    }
}

struct EggCatchStartView: View {
    let onStart: () -> Void
    
    var body: some View {
        VStack(spacing: 24) {
            Text("💎")
                .font(.system(size: 100))
            
            Text("Gem Catch!")
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(AppTheme.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
            
            Text("Catch the gems in your basket!\nAvoid the rocks!")
                .font(.body)
                .foregroundColor(AppTheme.textSecondary)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
                .lineLimit(nil)
            
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("💎")
                    Text("+10 points")
                        .font(.caption)
                        .foregroundColor(AppTheme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                HStack {
                    Text("🪨")
                    Text("-1 life")
                        .font(.caption)
                        .foregroundColor(AppTheme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .padding()
            .background(AppTheme.buttonPrimary.opacity(0.3))
            .cornerRadius(12)
            
            Button(action: onStart) {
                Text("Start Catching")
                    .font(.headline)
                    .foregroundColor(.white)
                    .fixedSize(horizontal: false, vertical: true)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
                    .frame(width: 200, height: 56)
                    .background(AppTheme.accent)
                    .cornerRadius(16)
                    .shadow(color: AppTheme.accent.opacity(0.3), radius: 8, y: 4)
            }
        }
        .padding(40)
    }
}

struct EggCatchGameOverView: View {
    let score: Int
    let onRestart: () -> Void
    let onExit: () -> Void
    
    var body: some View {
        VStack(spacing: 24) {
            Text(score > 50 ? "🎉" : "💎")
                .font(.system(size: 80))
            
            Text("Game Over!")
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(AppTheme.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
            
            VStack(spacing: 8) {
                Text("Gems Caught")
                    .font(.subheadline)
                    .foregroundColor(AppTheme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
                Text("\(score / 10)")
                    .font(.system(size: 48, weight: .bold))
                    .foregroundColor(AppTheme.accent)
            }
            .padding(20)
            .background(AppTheme.background.opacity(0.9))
            .cornerRadius(20)
            
            VStack(spacing: 16) {
                Button(action: onRestart) {
                    Text("Try Again")
                        .font(.headline)
                        .foregroundColor(.white)
                        .fixedSize(horizontal: false, vertical: true)
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)
                        .frame(width: 200, height: 56)
                        .background(AppTheme.accent)
                        .cornerRadius(16)
                        .shadow(color: AppTheme.accent.opacity(0.3), radius: 8, y: 4)
                }
                
                Button(action: onExit) {
                    Text("Exit")
                        .font(.headline)
                        .foregroundColor(AppTheme.textPrimary)
                        .fixedSize(horizontal: false, vertical: true)
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)
                        .frame(width: 200, height: 56)
                        .background(AppTheme.buttonPrimary)
                        .cornerRadius(16)
                }
            }
        }
        .padding(40)
    }
}

struct EggCatchPlayArea: View {
    @ObservedObject var gameEngine: EggCatchEngine
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Falling items
                ForEach(gameEngine.fallingItems) { item in
                    Text(item.isEgg ? "💎" : "🪨")
                        .font(.system(size: 40))
                        .position(
                            x: CGFloat(item.xPosition) * geometry.size.width,
                            y: CGFloat(item.yPosition) * geometry.size.height
                        )
                }
                
                // Basket (player)
                Text("🧺")
                    .font(.system(size: 60))
                    .position(
                        x: CGFloat(gameEngine.basketPosition) * geometry.size.width,
                        y: geometry.size.height * 0.9
                    )
                    .animation(.spring(response: 0.3, dampingFraction: 0.6), value: gameEngine.basketPosition)
            }
            .frame(width: geometry.size.width, height: geometry.size.height)
            .contentShape(Rectangle())
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { value in
                        gameEngine.moveBasket(to: value.location.x / geometry.size.width)
                    }
            )
        }
        .frame(maxWidth: .infinity)
        .frame(height: 500)
    }
}

// MARK: - Egg Catch Game Engine

struct FallingItem: Identifiable {
    let id = UUID()
    var xPosition: Double
    var yPosition: Double
    let isEgg: Bool
}

class EggCatchEngine: ObservableObject {
    @Published var gameState: GameState = .idle
    @Published var basketPosition: Double = 0.5
    @Published var fallingItems: [FallingItem] = []
    @Published var score: Int = 0
    @Published var lives: Int = 3
    
    private var timer: Timer?
    private var spawnTimer: Timer?
    
    func setup() {
        // Initial setup
    }
    
    func startGame() {
        gameState = .playing
        basketPosition = 0.5
        fallingItems = []
        score = 0
        lives = 3
        
        // Main game loop
        timer = Timer.scheduledTimer(withTimeInterval: 0.03, repeats: true) { [weak self] _ in
            self?.updateGame()
        }
        
        // Item spawner
        spawnTimer = Timer.scheduledTimer(withTimeInterval: 1.2, repeats: true) { [weak self] _ in
            self?.spawnItem()
        }
    }
    
    func updateGame() {
        // Move items down
        for index in fallingItems.indices {
            fallingItems[index].yPosition += 0.01
        }
        
        // Check for catches and misses
        checkCatches()
        
        // Remove off-screen items
        fallingItems.removeAll { item in
            if item.yPosition > 1.1 {
                if item.isEgg {
                    // Missed an egg
                    lives -= 1
                    if lives <= 0 {
                        endGame()
                    }
                }
                return true
            }
            return false
        }
    }
    
    func spawnItem() {
        let randomX = Double.random(in: 0.1...0.9)
        let isEgg = Double.random(in: 0...1) > 0.3 // 70% eggs, 30% rocks
        let item = FallingItem(xPosition: randomX, yPosition: -0.1, isEgg: isEgg)
        fallingItems.append(item)
    }
    
    func checkCatches() {
        let catchThreshold = 0.08
        let basketY = 0.9
        
        fallingItems.removeAll { item in
            let distance = abs(item.xPosition - basketPosition)
            let yDistance = abs(item.yPosition - basketY)
            
            if distance < catchThreshold && yDistance < 0.05 {
                if item.isEgg {
                    score += 10
                } else {
                    lives -= 1
                    if lives <= 0 {
                        endGame()
                    }
                }
                return true
            }
            return false
        }
    }
    
    func moveBasket(to position: Double) {
        basketPosition = max(0.1, min(0.9, position))
    }
    
    func endGame() {
        timer?.invalidate()
        spawnTimer?.invalidate()
        timer = nil
        spawnTimer = nil
        gameState = .gameOver
    }
    
    deinit {
        timer?.invalidate()
        spawnTimer?.invalidate()
    }
}

#Preview {
    EggCatchGameView()
        .environmentObject(GameStateManager())
}

