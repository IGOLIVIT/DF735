//
//  GameData.swift
//  DF735
//
//  Created by IGOR on 11/11/2025.
//

import SwiftUI
import Combine

// MARK: - Color Theme
struct AppTheme {
    static let background = Color(hex: "FFF7E6")
    static let buttonPrimary = Color(hex: "F5C542")
    static let accent = Color(hex: "E15341")
    static let textPrimary = Color.black.opacity(0.85)
    static let textSecondary = Color.black.opacity(0.6)
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

// MARK: - Feather Model
struct Feather: Identifiable, Codable {
    let id: String
    let name: String
    let description: String
    let color: String
    let unlockRequirement: Int
    var isUnlocked: Bool
    
    var featherColor: Color {
        Color(hex: color)
    }
}

// MARK: - Game Statistics
struct GameStatistics: Codable {
    var totalFeathersCollected: Int = 0
    var roundsCompleted: Int = 0
    var bestScore: Int = 0
    var hasSeenOnboarding: Bool = false
    
    mutating func completeRound(score: Int) {
        roundsCompleted += 1
        if score > bestScore {
            bestScore = score
        }
    }
}

// MARK: - Game State Manager
class GameStateManager: ObservableObject {
    @Published var statistics: GameStatistics
    @Published var unlockedFeathers: [String: Bool] = [:]
    
    private let statisticsKey = "gameStatistics"
    private let feathersKey = "unlockedFeathers"
    
    init() {
        // Load statistics
        if let data = UserDefaults.standard.data(forKey: statisticsKey),
           let decoded = try? JSONDecoder().decode(GameStatistics.self, from: data) {
            self.statistics = decoded
        } else {
            self.statistics = GameStatistics()
        }
        
        // Load feathers
        if let data = UserDefaults.standard.data(forKey: feathersKey),
           let decoded = try? JSONDecoder().decode([String: Bool].self, from: data) {
            self.unlockedFeathers = decoded
        }
    }
    
    func save() {
        if let encoded = try? JSONEncoder().encode(statistics) {
            UserDefaults.standard.set(encoded, forKey: statisticsKey)
        }
        if let encoded = try? JSONEncoder().encode(unlockedFeathers) {
            UserDefaults.standard.set(encoded, forKey: feathersKey)
        }
    }
    
    func completeOnboarding() {
        statistics.hasSeenOnboarding = true
        save()
    }
    
    func completeRound(score: Int) {
        statistics.completeRound(score: score)
        
        // Unlock feathers based on rounds completed
        for feather in FeatherCollection.allFeathers {
            if statistics.roundsCompleted >= feather.unlockRequirement {
                if unlockedFeathers[feather.id] != true {
                    unlockedFeathers[feather.id] = true
                    statistics.totalFeathersCollected += 1
                }
            }
        }
        
        save()
    }
    
    func resetProgress() {
        statistics = GameStatistics(hasSeenOnboarding: true)
        unlockedFeathers = [:]
        save()
    }
    
    func isFeatherUnlocked(_ featherId: String) -> Bool {
        return unlockedFeathers[featherId] == true
    }
}

// MARK: - Feather Collection
struct FeatherCollection {
    static let allFeathers: [Feather] = [
        Feather(id: "field1", name: "Dawn Feather", description: "Earned on your first crossing", color: "FFE4B5", unlockRequirement: 1, isUnlocked: false),
        Feather(id: "field2", name: "Meadow Feather", description: "Collected after 3 safe crossings", color: "98D8C8", unlockRequirement: 3, isUnlocked: false),
        Feather(id: "village1", name: "Village Feather", description: "Found after 5 adventures", color: "F7CAC9", unlockRequirement: 5, isUnlocked: false),
        Feather(id: "garden1", name: "Garden Feather", description: "Discovered after 8 journeys", color: "C9A0DC", unlockRequirement: 8, isUnlocked: false),
        Feather(id: "rainbow1", name: "Rainbow Feather", description: "Unlocked after 10 crossings", color: "FFB6D9", unlockRequirement: 10, isUnlocked: false),
        Feather(id: "golden1", name: "Golden Feather", description: "Earned after 15 victories", color: "F5C542", unlockRequirement: 15, isUnlocked: false),
        Feather(id: "sunset1", name: "Sunset Feather", description: "Collected after 20 adventures", color: "FF8C94", unlockRequirement: 20, isUnlocked: false),
        Feather(id: "forest1", name: "Forest Feather", description: "Found after 25 crossings", color: "88D498", unlockRequirement: 25, isUnlocked: false),
        Feather(id: "sky1", name: "Sky Feather", description: "Discovered after 30 journeys", color: "87CEEB", unlockRequirement: 30, isUnlocked: false),
        Feather(id: "mystic1", name: "Mystic Feather", description: "Unlocked after 40 adventures", color: "DDA0DD", unlockRequirement: 40, isUnlocked: false),
        Feather(id: "fire1", name: "Fire Feather", description: "Earned after 50 crossings", color: "E15341", unlockRequirement: 50, isUnlocked: false),
        Feather(id: "frost1", name: "Frost Feather", description: "Collected after 60 victories", color: "B0E0E6", unlockRequirement: 60, isUnlocked: false),
    ]
}

