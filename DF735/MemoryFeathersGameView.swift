//
//  MemoryFeathersGameView.swift
//  DF735
//
//  Created by IGOR on 11/11/2025.
//

import SwiftUI
import Combine

struct MemoryFeathersGameView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var gameState: GameStateManager
    @StateObject private var gameEngine = MemoryGameEngine()
    @State private var selectedDifficulty: GameDifficulty = .medium
    
    var body: some View {
        ZStack {
            // Background
            LinearGradient(
                colors: [Color(hex: "E8F5E9"), Color(hex: "C8E6C9")],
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
                        Text("Matches")
                            .font(.caption)
                            .foregroundColor(AppTheme.textSecondary)
                        Text("\(gameEngine.matches)/\(gameEngine.totalPairs)")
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
                        Text("Moves")
                            .font(.caption)
                            .foregroundColor(AppTheme.textSecondary)
                        Text("\(gameEngine.moves)")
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
                            MemoryGameGrid(gameEngine: gameEngine)
                        } else if gameEngine.gameState == .gameOver {
                            MemoryGameOverView(
                                matches: gameEngine.matches,
                                moves: gameEngine.moves,
                                onRestart: {
                                    gameEngine.difficulty = selectedDifficulty
                                    gameEngine.startGame()
                                },
                                onExit: {
                                    let score = max(0, gameEngine.matches * 10 - gameEngine.moves)
                                    gameState.completeRound(score: score)
                                    dismiss()
                                }
                            )
                        } else {
                            MemoryGameStartView(
                                selectedDifficulty: $selectedDifficulty,
                                onStart: {
                                    gameEngine.difficulty = selectedDifficulty
                                    gameEngine.startGame()
                                }
                            )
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

struct MemoryGameStartView: View {
    @Binding var selectedDifficulty: GameDifficulty
    let onStart: () -> Void
    
    var body: some View {
        VStack(spacing: 24) {
            Text("🔮")
                .font(.system(size: 100))
            
            Text("Crystal Match")
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(AppTheme.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
            
            Text("Find matching pairs of crystals!\nRemember their positions")
                .font(.body)
                .foregroundColor(AppTheme.textSecondary)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
                .lineLimit(nil)
            
            // Difficulty Selection
            VStack(spacing: 12) {
                Text("Select Difficulty:")
                    .font(.headline)
                    .foregroundColor(AppTheme.textPrimary)
                    .fixedSize(horizontal: false, vertical: true)
                
                HStack(spacing: 12) {
                    DifficultyButton(
                        title: "Easy",
                        subtitle: "2s preview",
                        emoji: "😊",
                        isSelected: selectedDifficulty == .easy
                    ) {
                        selectedDifficulty = .easy
                    }
                    
                    DifficultyButton(
                        title: "Medium",
                        subtitle: "1.5s preview",
                        emoji: "🤔",
                        isSelected: selectedDifficulty == .medium
                    ) {
                        selectedDifficulty = .medium
                    }
                    
                    DifficultyButton(
                        title: "Hard",
                        subtitle: "1s preview",
                        emoji: "🔥",
                        isSelected: selectedDifficulty == .hard
                    ) {
                        selectedDifficulty = .hard
                    }
                }
            }
            .padding()
            .background(AppTheme.buttonPrimary.opacity(0.3))
            .cornerRadius(12)
            
            VStack(alignment: .leading, spacing: 12) {
                Text("How to play:")
                    .font(.headline)
                    .foregroundColor(AppTheme.textPrimary)
                    .fixedSize(horizontal: false, vertical: true)
                
                HStack(alignment: .top, spacing: 12) {
                    Text("1️⃣")
                    Text("Tap a card to reveal a crystal")
                        .font(.caption)
                        .foregroundColor(AppTheme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                        .lineLimit(nil)
                }
                
                HStack(alignment: .top, spacing: 12) {
                    Text("2️⃣")
                    Text("Tap another card to find its match")
                        .font(.caption)
                        .foregroundColor(AppTheme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                        .lineLimit(nil)
                }
                
                HStack(alignment: .top, spacing: 12) {
                    Text("3️⃣")
                    Text("Match all pairs in fewest moves!")
                        .font(.caption)
                        .foregroundColor(AppTheme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                        .lineLimit(nil)
                }
            }
            .padding()
            .background(AppTheme.buttonPrimary.opacity(0.3))
            .cornerRadius(12)
            
            Button(action: {
                onStart()
            }) {
                Text("Start Playing")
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

struct DifficultyButton: View {
    let title: String
    let subtitle: String
    let emoji: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Text(emoji)
                    .font(.title2)
                Text(title)
                    .font(.caption)
                    .fontWeight(.bold)
                    .fixedSize(horizontal: false, vertical: true)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
                Text(subtitle)
                    .font(.system(size: 9))
                    .foregroundColor(AppTheme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .padding(.horizontal, 4)
            .background(isSelected ? AppTheme.accent : AppTheme.background.opacity(0.9))
            .foregroundColor(isSelected ? .white : AppTheme.textPrimary)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isSelected ? AppTheme.accent : Color.clear, lineWidth: 2)
            )
        }
    }
}

struct MemoryGameOverView: View {
    let matches: Int
    let moves: Int
    let onRestart: () -> Void
    let onExit: () -> Void
    
    var performance: String {
        if moves <= matches * 2 {
            return "Perfect! 🌟"
        } else if moves <= matches * 3 {
            return "Great! 🎉"
        } else {
            return "Good try! 👍"
        }
    }
    
    var body: some View {
        VStack(spacing: 24) {
            Text("🔮")
                .font(.system(size: 80))
            
            Text("Complete!")
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(AppTheme.textPrimary)
            
            Text(performance)
                .font(.title3)
                .foregroundColor(AppTheme.accent)
            
            VStack(spacing: 12) {
                HStack {
                    Text("Matches:")
                        .foregroundColor(AppTheme.textSecondary)
                    Spacer()
                    Text("\(matches)")
                        .fontWeight(.bold)
                        .foregroundColor(AppTheme.textPrimary)
                }
                
                HStack {
                    Text("Total Moves:")
                        .foregroundColor(AppTheme.textSecondary)
                    Spacer()
                    Text("\(moves)")
                        .fontWeight(.bold)
                        .foregroundColor(AppTheme.textPrimary)
                }
            }
            .padding(20)
            .background(AppTheme.background.opacity(0.9))
            .cornerRadius(20)
            
            VStack(spacing: 16) {
                Button(action: onRestart) {
                    Text("Play Again")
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

struct MemoryGameGrid: View {
    @ObservedObject var gameEngine: MemoryGameEngine
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(gameEngine.cards) { card in
                    MemoryCardView(card: card)
                        .onTapGesture {
                            gameEngine.selectCard(card)
                        }
                }
            }
            .padding(20)
        }
    }
}

struct MemoryCardView: View {
    let card: MemoryCard
    
    var body: some View {
        ZStack {
            if card.isFaceUp || card.isMatched {
                // Front of card
                RoundedRectangle(cornerRadius: 12)
                    .fill(
                        LinearGradient(
                            colors: [Color(hex: card.color).opacity(0.4), Color(hex: card.color).opacity(0.2)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color(hex: card.color).opacity(0.9), lineWidth: 4)
                    )
                    .shadow(color: Color(hex: card.color).opacity(0.5), radius: 8, y: 2)
                
                Text("🔮")
                    .font(.system(size: 40))
                    .foregroundColor(Color(hex: card.color))
            } else {
                // Back of card
                RoundedRectangle(cornerRadius: 12)
                    .fill(
                        LinearGradient(
                            colors: [AppTheme.buttonPrimary.opacity(0.8), AppTheme.buttonPrimary.opacity(0.6)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .overlay(
                        Text("✨")
                            .font(.system(size: 30))
                    )
            }
        }
        .aspectRatio(0.7, contentMode: .fit)
        .opacity(card.isMatched ? 0.3 : 1.0)
        .animation(.spring(response: 0.3), value: card.isFaceUp)
        .animation(.spring(response: 0.3), value: card.isMatched)
    }
}

// MARK: - Memory Game Engine

enum GameDifficulty {
    case easy, medium, hard
    
    var previewTime: Double {
        switch self {
        case .easy: return 2.0
        case .medium: return 1.5
        case .hard: return 1.0
        }
    }
}

// Environment key for difficulty
private struct GameDifficultyKey: EnvironmentKey {
    static let defaultValue: GameDifficulty = .medium
}

extension EnvironmentValues {
    var gameDifficulty: GameDifficulty {
        get { self[GameDifficultyKey.self] }
        set { self[GameDifficultyKey.self] = newValue }
    }
}

struct MemoryCard: Identifiable {
    let id = UUID()
    let pairId: Int
    let color: String
    var isFaceUp: Bool = false
    var isMatched: Bool = false
}

class MemoryGameEngine: ObservableObject {
    @Published var gameState: GameState = .idle
    @Published var cards: [MemoryCard] = []
    @Published var matches: Int = 0
    @Published var moves: Int = 0
    
    let totalPairs = 8
    private var selectedCards: [MemoryCard] = []
    private var isProcessing = false
    var difficulty: GameDifficulty = .medium
    
    let colors = [
        "FF1493", "00CED1", "FF4500", "9370DB",
        "FFD700", "00BFFF", "FF69B4", "32CD32"
    ]
    
    func setup() {
        // Initial setup
    }
    
    func startGame() {
        gameState = .playing
        matches = 0
        moves = 0
        selectedCards = []
        isProcessing = false
        
        // Create pairs
        var newCards: [MemoryCard] = []
        for i in 0..<totalPairs {
            let color = colors[i % colors.count]
            newCards.append(MemoryCard(pairId: i, color: color))
            newCards.append(MemoryCard(pairId: i, color: color))
        }
        
        // Shuffle
        cards = newCards.shuffled()
    }
    
    func selectCard(_ card: MemoryCard) {
        guard !isProcessing else { return }
        guard !card.isFaceUp && !card.isMatched else { return }
        guard let index = cards.firstIndex(where: { $0.id == card.id }) else { return }
        
        // Flip card
        cards[index].isFaceUp = true
        selectedCards.append(cards[index])
        
        if selectedCards.count == 2 {
            moves += 1
            isProcessing = true
            
            // Check for match
            if selectedCards[0].pairId == selectedCards[1].pairId {
                // Match found!
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak self] in
                    self?.markAsMatched()
                }
            } else {
                // No match - flip back based on difficulty
                let flipBackTime = difficulty.previewTime
                DispatchQueue.main.asyncAfter(deadline: .now() + flipBackTime) { [weak self] in
                    self?.flipBackCards()
                }
            }
        }
    }
    
    private func markAsMatched() {
        for selectedCard in selectedCards {
            if let index = cards.firstIndex(where: { $0.id == selectedCard.id }) {
                cards[index].isMatched = true
            }
        }
        matches += 1
        selectedCards = []
        isProcessing = false
        
        // Check if game is complete
        if matches == totalPairs {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak self] in
                self?.gameState = .gameOver
            }
        }
    }
    
    private func flipBackCards() {
        for selectedCard in selectedCards {
            if let index = cards.firstIndex(where: { $0.id == selectedCard.id }) {
                cards[index].isFaceUp = false
            }
        }
        selectedCards = []
        isProcessing = false
    }
}

#Preview {
    MemoryFeathersGameView()
        .environmentObject(GameStateManager())
}

