//
//  MiniGameView.swift
//  DF735
//
//  Created by IGOR on 11/11/2025.
//

import SwiftUI
import Combine

struct MiniGameView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var gameState: GameStateManager
    @StateObject private var gameEngine = GameEngine()
    
    var body: some View {
        ZStack {
            // Background based on difficulty
            backgroundGradient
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
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
                .padding(.bottom, 10)
                
                // Scrollable game area
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 0) {
                        // Game area
                        if gameEngine.gameState == .playing {
                            GamePlayArea(gameEngine: gameEngine)
                        } else if gameEngine.gameState == .gameOver {
                            GameOverView(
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
                            StartGameView(onStart: {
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
    
    var backgroundGradient: some View {
        let colors: [Color]
        let level = min(gameEngine.score / 5, 3)
        
        switch level {
        case 0:
            colors = [Color(hex: "E8F5E9"), Color(hex: "C8E6C9")]
        case 1:
            colors = [Color(hex: "FFF9C4"), Color(hex: "FFF59D")]
        case 2:
            colors = [Color(hex: "FFE0B2"), Color(hex: "FFCC80")]
        default:
            colors = [Color(hex: "F8BBD0"), Color(hex: "F48FB1")]
        }
        
        return LinearGradient(
            colors: colors,
            startPoint: .top,
            endPoint: .bottom
        )
    }
}

struct StartGameView: View {
    let onStart: () -> Void
    
    var body: some View {
        VStack(spacing: 24) {
            Text("🎯")
                .font(.system(size: 100))
            
            Text("Ready to Cross?")
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(AppTheme.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
            
            Text("Tap to move your character\nAvoid the obstacles!")
                .font(.body)
                .foregroundColor(AppTheme.textSecondary)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
                .lineLimit(nil)
            
            Button(action: onStart) {
                Text("Start Adventure")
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

struct GameOverView: View {
    let score: Int
    let onRestart: () -> Void
    let onExit: () -> Void
    
    var body: some View {
        VStack(spacing: 24) {
            Text("🎉")
                .font(.system(size: 80))
            
            Text("Crossing Complete!")
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(AppTheme.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
            
            VStack(spacing: 8) {
                Text("Score")
                    .font(.subheadline)
                    .foregroundColor(AppTheme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
                Text("\(score)")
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

struct GamePlayArea: View {
    @ObservedObject var gameEngine: GameEngine
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Path lines
                ForEach(0..<5) { index in
                    Rectangle()
                        .fill(Color.white.opacity(0.2))
                        .frame(width: 2)
                        .offset(x: CGFloat(index) * (geometry.size.width / 4) - geometry.size.width / 2 + geometry.size.width / 8)
                }
                
                // Obstacles
                ForEach(gameEngine.obstacles) { obstacle in
                    ObstacleView(obstacle: obstacle)
                        .position(
                            x: CGFloat(obstacle.lane) * (geometry.size.width / 4) + (geometry.size.width / 8),
                            y: CGFloat(obstacle.position) * geometry.size.height
                        )
                }
                
                // Player (character)
                Text("⭐")
                    .font(.system(size: 50))
                    .position(
                        x: CGFloat(gameEngine.playerLane) * (geometry.size.width / 4) + (geometry.size.width / 8),
                        y: geometry.size.height * 0.85
                    )
                    .animation(.spring(response: 0.3, dampingFraction: 0.6), value: gameEngine.playerLane)
            }
            .frame(width: geometry.size.width, height: geometry.size.height)
            .contentShape(Rectangle())
            .gesture(
                DragGesture(minimumDistance: 20)
                    .onEnded { value in
                        if abs(value.translation.width) > abs(value.translation.height) {
                            if value.translation.width > 0 {
                                gameEngine.movePlayer(direction: .right)
                            } else {
                                gameEngine.movePlayer(direction: .left)
                            }
                        }
                    }
            )
        }
        .frame(maxWidth: .infinity)
        .frame(height: 500)
        .background(Color.clear)
    }
}

struct ObstacleView: View {
    let obstacle: Obstacle
    
    var body: some View {
        Text(obstacle.emoji)
            .font(.system(size: 40))
    }
}

// MARK: - Game Engine
enum GameState {
    case idle, playing, gameOver
}

enum Direction {
    case left, right
}

struct Obstacle: Identifiable {
    let id = UUID()
    var lane: Int
    var position: Double
    let emoji: String
}

class GameEngine: ObservableObject {
    @Published var gameState: GameState = .idle
    @Published var playerLane: Int = 1
    @Published var obstacles: [Obstacle] = []
    @Published var score: Int = 0
    
    private var timer: Timer?
    private var obstacleTimer: Timer?
    private let totalLanes = 4
    
    let obstacleEmojis = ["🌳", "🪨", "🚧", "🌵", "🪵"]
    
    func setup() {
        // Initial setup if needed
    }
    
    func startGame() {
        gameState = .playing
        playerLane = 1
        obstacles = []
        score = 0
        
        // Main game loop
        timer = Timer.scheduledTimer(withTimeInterval: 0.03, repeats: true) { [weak self] _ in
            self?.updateGame()
        }
        
        // Obstacle spawner
        obstacleTimer = Timer.scheduledTimer(withTimeInterval: 1.5, repeats: true) { [weak self] _ in
            self?.spawnObstacle()
        }
    }
    
    func updateGame() {
        // Move obstacles down
        for index in obstacles.indices {
            obstacles[index].position += 0.01
        }
        
        // Remove off-screen obstacles and increase score
        let previousCount = obstacles.count
        obstacles.removeAll { $0.position > 1.1 }
        if obstacles.count < previousCount {
            score += 1
        }
        
        // Check collisions
        checkCollisions()
    }
    
    func spawnObstacle() {
        let randomLane = Int.random(in: 0..<totalLanes)
        let randomEmoji = obstacleEmojis.randomElement() ?? "🌳"
        let obstacle = Obstacle(lane: randomLane, position: -0.1, emoji: randomEmoji)
        obstacles.append(obstacle)
    }
    
    func checkCollisions() {
        let playerPosition = 0.85
        let collisionThreshold = 0.08
        
        for obstacle in obstacles {
            if obstacle.lane == playerLane {
                let distance = abs(obstacle.position - playerPosition)
                if distance < collisionThreshold {
                    endGame()
                }
            }
        }
    }
    
    func movePlayer(direction: Direction) {
        switch direction {
        case .left:
            if playerLane > 0 {
                playerLane -= 1
            }
        case .right:
            if playerLane < totalLanes - 1 {
                playerLane += 1
            }
        }
    }
    
    func endGame() {
        timer?.invalidate()
        obstacleTimer?.invalidate()
        timer = nil
        obstacleTimer = nil
        gameState = .gameOver
    }
    
    deinit {
        timer?.invalidate()
        obstacleTimer?.invalidate()
    }
}

#Preview {
    MiniGameView()
        .environmentObject(GameStateManager())
}

