# Whispers of Crossing Feathers

A charming, playful mini-game app featuring a small, adventurous chicken crossing whimsical environments. The app provides light entertainment through short, fun gameplay sessions.

## 🎮 Game Concept

Help a curious chicken travel through various playful "crossing challenges." Each mini-game session tests your reflexes as you guide the chicken across different environments while avoiding obstacles.

**Theme:** "Small steps lead to fun worlds"

## 🎨 Design

### Color Palette
- **Background:** Light warm beige (`#FFF7E6`)
- **Primary Buttons:** Golden yellow (`#F5C542`)
- **Accents:** Friendly warm red (`#E15341`)

### Visual Style
- Clean, slightly cartoonish but refined
- Soft shadows and rounded corners
- Consistent padding (16-20pt minimum)
- Smooth micro-animations
- Professional, balanced layout

## 📱 Features

### Onboarding (3 Screens)
- Welcoming introduction with motivational messages
- Smooth fade + slide animations
- Charming illustrations
- No app name display (visual-first approach)

### Main Menu
- Clean, accessible layout
- Three main options:
  - **Play** - Start the mini-game
  - **Rewards** - View feather collection
  - **Statistics** - See your progress

### Mini-Game: "Cross the Path"
- Swipe left/right to move the chicken
- Avoid moving obstacles (trees, rocks, cacti, etc.)
- Dynamic backgrounds that change with score
- Increasing difficulty
- Real-time score tracking

**Environments:**
1. Green Meadow (Score 0-4)
2. Village Road (Score 5-9)
3. Garden Path (Score 10-14)
4. Rainbow Crossing (Score 15+)

### Rewards System
- Collect decorative feathers instead of coins
- 12 unique feathers to unlock
- Each feather has a special name and description
- Unlock feathers by completing rounds
- Beautiful collection grid display
- Interactive detail view for each feather

**Feather Collection:**
- Dawn Feather (1 round)
- Meadow Feather (3 rounds)
- Village Feather (5 rounds)
- Garden Feather (8 rounds)
- Rainbow Feather (10 rounds)
- Golden Feather (15 rounds)
- Sunset Feather (20 rounds)
- Forest Feather (25 rounds)
- Sky Feather (30 rounds)
- Mystic Feather (40 rounds)
- Fire Feather (50 rounds)
- Frost Feather (60 rounds)

### Statistics Screen
- Total feathers collected
- Rounds completed
- Best score achieved
- Next feather to unlock preview
- Progress indicators
- Reset progress option (with confirmation)

## 🎯 Gameplay

1. **Start:** Tap "Play" from the main menu
2. **Move:** Swipe left or right to change lanes
3. **Avoid:** Don't hit the obstacles coming toward you
4. **Score:** Each avoided obstacle increases your score
5. **Progress:** Complete rounds to unlock new feathers

## 💾 Data Storage

- All progress saved locally using UserDefaults
- No login required
- No external permissions needed
- No cloud sync
- Privacy-focused

## 🏗️ Technical Details

### Built With
- **SwiftUI** - Modern declarative UI framework
- **Combine** - State management
- **UserDefaults** - Local data persistence

### Architecture
- **GameStateManager:** Centralized game state and persistence
- **GameEngine:** Core game loop and physics
- **FeatherCollection:** Static feather definitions
- **AppTheme:** Consistent color scheme

### Files Structure
```
DF735/
├── DF735App.swift          # App entry point
├── ContentView.swift        # Root view with onboarding logic
├── GameData.swift          # Data models and state management
├── OnboardingView.swift    # 3-screen onboarding flow
├── MainMenuView.swift      # Main navigation hub
├── MiniGameView.swift      # Core gameplay
├── RewardsView.swift       # Feather collection display
└── StatisticsView.swift    # Progress and stats
```

## 🎮 Controls

- **Swipe Left:** Move chicken to the left
- **Swipe Right:** Move chicken to the right
- **Tap Buttons:** Navigate between screens

## ✨ Animations

- Button press scaling
- Smooth lane transitions
- Fade transitions between screens
- Feather unlock celebrations
- Gentle breathing animations for collectibles
- Floating chicken animation on menu

## 🔄 Progress Reset

Users can reset all progress through the Statistics screen. This will:
- Clear all collected feathers
- Reset statistics to zero
- Keep onboarding completed status
- Require confirmation dialog

## 📊 Score System

- +1 point for each obstacle that passes
- Score increases game difficulty
- Best score tracked and displayed
- No penalties for collisions (game ends)

## 🎨 Design Principles

1. **Warm & Welcoming:** Soft colors and friendly UI
2. **Clear Hierarchy:** Obvious navigation and actions
3. **Responsive Feedback:** Every interaction has visual response
4. **Consistent Spacing:** 16-20pt padding throughout
5. **Accessibility:** Large touch targets, clear text
6. **Performance:** Smooth 60fps gameplay

## 🚀 Getting Started

1. Open project in Xcode
2. Select a simulator or device
3. Build and run (⌘+R)
4. Enjoy the game!

## 📝 Notes

- Designed for iPhone (works on iPad)
- iOS 17.0+ required
- Portrait orientation
- No ads or in-app purchases
- Completely offline
- Family-friendly content

## 🎉 Have Fun!

Enjoy guiding the adventurous chicken through its crossing challenges. Every feather tells a story of your journey!

---

*Created with ❤️ using SwiftUI*


