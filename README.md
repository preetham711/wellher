# 🌸 Wellness App - Women's Health & Mental Wellbeing

A comprehensive Flutter mobile application designed specifically for women's health and mental wellness tracking, featuring community support, educational resources, and interactive wellness tools.

## 📱 App Overview

The Wellness App is a holistic platform that empowers women to take control of their health journey through:
- **Health Tracking**: Menstrual cycle, fitness, and wellness metrics
- **Mental Wellness**: Mood tracking, breathing exercises, and mindfulness activities
- **Educational Resources**: Expert articles on women's health and wellbeing
- **Community Support**: Safe space for discussions and peer support
- **Personal Profile**: Customizable settings and accessibility options

## 🎨 Design Philosophy

The app follows a calming, wellness-focused design with:
- **Soft Color Palette**: Pastel blues, lavender, soft pink, and success green
- **Intuitive Navigation**: Bottom tab navigation with smooth transitions
- **Accessibility First**: High contrast options, text scaling, and voice assistance
- **Mobile Optimized**: Responsive design for various screen sizes

## 🏗️ App Architecture

### Project Structure
```
wellness_app/
├── lib/
│   ├── constants/
│   │   └── colors.dart              # App colors, spacing, typography
│   ├── screens/
│   │   ├── main_navigation.dart     # Bottom tab navigation
│   │   ├── home_screen.dart         # Dashboard with quick access
│   │   ├── wellness_screen.dart     # Mental wellness & mood tracking
│   │   ├── learn_screen.dart        # Educational articles
│   │   ├── community_screen.dart    # Discussion forum
│   │   ├── profile_screen.dart      # User settings & preferences
│   │   ├── health_screen.dart       # Health & cycle tracking
│   │   ├── breathing_exercise_screen.dart  # 4-7-8 breathing technique
│   │   ├── article_detail_screen.dart      # Full article view
│   │   └── discussion_detail_screen.dart   # Discussion thread view
│   ├── widgets/
│   │   ├── quick_access_card.dart   # Home screen feature cards
│   │   ├── mood_selector.dart       # Interactive mood selection
│   │   ├── activity_card.dart       # Mindfulness activity cards
│   │   ├── support_card.dart        # Stress support tools
│   │   ├── article_card.dart        # Article preview cards
│   │   ├── discussion_card.dart     # Community post cards
│   │   ├── progress_bar.dart        # Health progress indicators
│   │   ├── category_chip.dart       # Content category filters
│   │   └── topic_chip.dart          # Community topic tags
│   └── main.dart                    # App entry point
├── pubspec.yaml                     # Dependencies & assets
└── README.md                        # This documentation
```

## 🚀 Features & User Flow

### 1. 🏠 Home Screen (Dashboard)
**Purpose**: Central hub providing overview and quick access to all features

**Features**:
- **Personalized Greeting**: Dynamic welcome message with current date
- **Today's Wellness Card**: Overview of mood (0%), sleep (8h), and goals (3/5)
- **Quick Access Grid**: 4 main feature cards with navigation
  - Health Tracking → Health Screen
  - Mental Wellness → Wellness Screen  
  - Learn & Grow → Learn Screen
  - Community → Community Screen
- **Upcoming Section**: Placeholder for future appointments/reminders

**User Flow**:
```
Home Screen → Tap Quick Access Card → Navigate to Feature Screen
```

### 2. 🧠 Mental Wellness Screen
**Purpose**: Mood tracking and mental health support tools

**Features**:
- **Mood Check-in**: Interactive emoji selector (Great, Good, Okay, Low)
- **Stress & Anxiety Support**:
  - Quick Calm Technique → 4-7-8 Breathing Exercise
  - Self-Compassion Guide → Educational content
- **Mindfulness Activities Grid**:
  - Guided Breathing (5 min) → Interactive breathing exercise
  - Meditation (10 min) → Placeholder for future feature
  - Calming Music (15 min) → Placeholder for future feature
  - Gratitude Journal → Placeholder for future feature

**User Flow**:
```
Wellness Screen → Select Mood → Tap Support Card → Access Tool
Wellness Screen → Tap Activity Card → Launch Interactive Feature
```

### 3. 📚 Learn & Grow Screen
**Purpose**: Educational content and resources for women's health

**Features**:
- **Search Functionality**: Find articles by keywords
- **Category Filtering**: Women's Health, Mental Well-being
- **Featured Article**: Highlighted content with full detail view
- **Recent Articles**: List of latest educational content
- **Article Detail View**: Full content with interaction options (like, save, share)

**Content Examples**:
- "Complete Guide to Hormonal Health" (Featured)
- "Understanding Your Menstrual Cycle" (5 min read)
- "Managing Stress in the Workplace" (7 min read)

**User Flow**:
```
Learn Screen → Search/Filter → Select Article → Read Full Content
Learn Screen → Tap Featured Article → Article Detail → Interact (Like/Save)
```

### 4. 👥 Community Screen
**Purpose**: Safe space for discussions and peer support

**Features**:
- **Search Discussions**: Find relevant conversations
- **Popular Topics**: Mental Health, Pregnancy, Career, Relationships
- **Safe Space Information**: Community guidelines and support
- **Discussion Posts**: Real conversations with engagement metrics
- **Create Post**: Floating action button to start new discussions
- **Discussion Detail**: Full thread with replies and interactions

**Sample Discussions**:
- "Managing work-life balance as a new mom" (24 replies, 45 likes)
- "Anyone else struggling with anxiety lately?" (18 replies, 32 likes)
- "Best self-care practices that helped you" (56 replies, 89 likes)

**User Flow**:
```
Community Screen → Browse/Search → Tap Discussion → Read Thread → Reply
Community Screen → Tap + Button → Create Post → Select Category → Publish
```

### 5. 💊 Health & Wellness Screen
**Purpose**: Physical health tracking and wellness metrics

**Features**:
- **Cycle Tracking**:
  - Current day (Day 12 of 28)
  - Progress visualization
  - Phase information (Follicular phase)
  - Days until next period (16 days)
  - Symptom logging with tags
- **Activity & Fitness**:
  - Daily metrics (6,234 steps, 24 active min, 320 calories)
  - Progress tracking
- **Weekly Goals**:
  - Water intake (7/8 glasses) - 87% complete
  - Exercise days (4/5 days) - 80% complete
  - Sleep quality (6/7 nights) - 86% complete

**User Flow**:
```
Health Screen → View Cycle Progress → Add Symptoms → Track Goals
Health Screen → Monitor Fitness → Update Progress → Set New Goals
```

### 6. 👤 Profile Screen
**Purpose**: User settings, preferences, and account management

**Features**:
- **User Profile**: Name, role, avatar
- **Settings**:
  - Notifications toggle
  - Privacy & Data access
- **Accessibility Options**:
  - Language selection (English)
  - Text size adjustment (Medium)
  - High contrast mode toggle
  - Voice assistance toggle
- **Support Section**:
  - Help & Support access
  - About information
- **Account Management**: Logout functionality

**User Flow**:
```
Profile Screen → Adjust Settings → Save Preferences
Profile Screen → Access Support → Get Help
```

## 🛠️ Technical Implementation

### Dependencies
```yaml
dependencies:
  flutter: sdk: flutter
  cupertino_icons: ^1.0.6
  google_fonts: ^6.1.0        # Custom typography
  flutter_svg: ^2.0.9         # SVG icon support
  provider: ^6.1.1            # State management
  shared_preferences: ^2.2.2  # Local data storage
  intl: ^0.19.0               # Date formatting
  smooth_page_indicator: ^1.1.0  # Page indicators
```

### Key Components

#### 1. Navigation System
- **PageView Navigation**: Smooth transitions between main screens
- **Bottom Navigation Bar**: 5 tabs with active/inactive states
- **Screen Navigation**: Push/pop navigation for detail screens

#### 2. State Management
- **StatefulWidget**: Local state for interactive components
- **Provider Pattern**: Ready for global state management
- **Form Controllers**: Text input and form handling

#### 3. Interactive Features
- **4-7-8 Breathing Exercise**: 
  - Timer-based phases (Inhale 4s, Hold 7s, Exhale 8s, Hold 1s)
  - Animated breathing circle with color transitions
  - Cycle counting (8 total cycles)
  - Completion celebration
- **Mood Tracking**: Visual emoji selection with state persistence
- **Progress Bars**: Animated progress indicators for health goals

#### 4. UI Components
- **Custom Cards**: Reusable card components with consistent styling
- **Color System**: Centralized color palette with opacity variants
- **Typography**: Consistent text styles throughout the app
- **Responsive Design**: Adaptive layouts for different screen sizes

## 🎯 User Experience Flow

### Primary User Journey
```
1. App Launch → Home Screen (Dashboard)
2. Quick Access → Choose Feature Area
3. Feature Interaction → Complete Task/View Content
4. Navigation → Return to Home or Explore Other Features
5. Profile → Customize Settings and Preferences
```

### Secondary Flows
```
Wellness Flow:
Home → Mental Wellness → Mood Check-in → Breathing Exercise → Completion

Learning Flow:
Home → Learn & Grow → Search/Browse → Article Detail → Read/Interact

Community Flow:
Home → Community → Browse Discussions → Discussion Detail → Reply/Create

Health Flow:
Home → Health Tracking → View Metrics → Update Progress → Set Goals
```

## 🔧 Setup & Installation

### Prerequisites
- Flutter SDK (3.35.3 or higher)
- Dart SDK
- Android Studio / VS Code
- Android device or emulator

### Installation Steps
1. **Clone Repository**
   ```bash
   git clone <repository-url>
   cd wellness_app
   ```

2. **Install Dependencies**
   ```bash
   flutter pub get
   ```

3. **Run Application**
   ```bash
   flutter run
   ```

4. **Build for Release**
   ```bash
   flutter build apk --release
   ```

### Device Requirements
- **Android**: API level 21+ (Android 5.0+)
- **iOS**: iOS 12.0+ (if iOS support added)
- **RAM**: Minimum 2GB recommended
- **Storage**: 100MB for app installation

## 🎨 Design System

### Color Palette
```dart
// Primary Colors
pastelBlue: #A8D8EA    // Calm, trustworthy
lavender: #D4BBDD      // Soothing, feminine
softPink: #FFD6DD      // Gentle, caring
orange: #FFB366        // Energetic, warm
success: #86EFAC       // Positive, growth

// Neutral Colors
white: #FFFFFF         // Clean, pure
background: #F9FAFB    // Subtle, comfortable
textPrimary: #1F2937   // Clear, readable
textSecondary: #6B7280 // Supportive information
textLight: #9CA3AF     // Subtle details
```

### Typography Scale
```dart
heading1: 32px, Bold    // Main titles
heading2: 24px, SemiBold // Section headers
heading3: 20px, SemiBold // Card titles
body: 16px, Regular     // Main content
bodySmall: 14px, Regular // Supporting text
caption: 12px, Regular  // Labels, metadata
```

### Spacing System
```dart
xs: 4px    // Tight spacing
sm: 8px    // Small gaps
md: 16px   // Standard spacing
lg: 24px   // Section spacing
xl: 32px   // Large sections
xxl: 48px  // Major separations
```

## 🔮 Future Enhancements

### Phase 2 Features
- **Backend Integration**: User authentication, data synchronization
- **Push Notifications**: Reminders, community updates
- **Advanced Analytics**: Health trends, mood patterns
- **Wearable Integration**: Fitness tracker data sync
- **Telemedicine**: Healthcare provider connections

### Phase 3 Features
- **AI Recommendations**: Personalized wellness suggestions
- **Social Features**: Friend connections, shared goals
- **Premium Content**: Expert-led courses, advanced tracking
- **Multi-language Support**: Localization for global users
- **Offline Mode**: Core features without internet

## 📊 Performance Metrics

### App Performance
- **Launch Time**: < 3 seconds cold start
- **Navigation**: < 300ms screen transitions
- **Memory Usage**: < 150MB typical usage
- **Battery Impact**: Minimal background processing

### User Engagement Goals
- **Daily Active Users**: Track mood check-ins
- **Session Duration**: 5-10 minutes average
- **Feature Adoption**: 80% use multiple features
- **Community Participation**: 30% create/reply to posts

## 🤝 Contributing

### Development Guidelines
1. **Code Style**: Follow Flutter/Dart conventions
2. **Testing**: Write unit tests for business logic
3. **Documentation**: Update README for new features
4. **Accessibility**: Ensure WCAG compliance
5. **Performance**: Profile and optimize critical paths

### Contribution Process
1. Fork repository
2. Create feature branch
3. Implement changes with tests
4. Submit pull request with description
5. Code review and merge

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 📞 Support

For support, feature requests, or bug reports:
- **Email**: support@wellnessapp.com
- **Documentation**: [App Documentation](docs/)
- **Community**: [Discussion Forum](community/)

---

**Built with ❤️ for women's health and wellbeing**

*Version 1.0.0 - Initial Release*
*Last Updated: February 2026*