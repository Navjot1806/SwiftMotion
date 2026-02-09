# SwiftMotion

A comprehensive SwiftUI animation & component library — **33 ready-to-use components** for iOS 16+.

[![Swift](https://img.shields.io/badge/Swift-5.9+-orange.svg)]()
[![Platform](https://img.shields.io/badge/Platform-iOS%2016+-blue.svg)]()
[![SPM](https://img.shields.io/badge/SPM-Compatible-green.svg)]()
[![License](https://img.shields.io/badge/License-MIT-lightgray.svg)]()

## Installation

### Swift Package Manager

**Xcode:** File > Add Package Dependencies > paste:

```
https://github.com/Navjot1806/SwiftMotion.git
```

**Package.swift:**

```swift
dependencies: [
    .package(url: "https://github.com/Navjot1806/SwiftMotion.git", from: "1.0.0")
]
```

## Quick Start

```swift
import SwiftMotion

// Pulse any view
Image(systemName: "heart.fill")
    .pulseEffect()

// Shake on error
TextField("Email", text: $email)
    .shakeEffect(trigger: $hasError)

// Shimmer loading placeholder
Text("Loading...")
    .shimmer()

// Confetti celebration
Button("Win!") { showConfetti = true }
    .confetti(trigger: $showConfetti)

// Floating clouds
Image(systemName: "cloud.fill")
    .floatingEffect()
```

## Components

### Animations (10)

| Component | Usage | Description |
|-----------|-------|-------------|
| **PulseEffect** | `.pulseEffect()` | Continuous pulsing scale & opacity |
| **ShakeEffect** | `.shakeEffect(trigger:)` | Horizontal shake for error feedback |
| **BounceEffect** | `.bounceEffect(trigger:)` | Vertical bounce with spring physics |
| **ContinuousRotation** | `.continuousRotation()` | Infinite rotation animation |
| **ShimmerEffect** | `.shimmer()` | Gradient light sweep |
| **TypewriterText** | `TypewriterText("Hello")` | Character-by-character text reveal |
| **WaveText** | `WaveText("Hello")` | Per-character sine wave animation |
| **FloatingEffect** | `.floatingEffect()` | Gentle levitation animation |
| **SpringEffect** | `.springEffect(trigger:)` | Configurable spring bounce |
| **MorphingShape** | `MorphingShape()` | Shape morphing between paths |

### Transitions (6)

| Component | Usage | Description |
|-----------|-------|-------------|
| **SlideTransition** | `.transition(.motionSlide(edge: .leading))` | Directional slide with fade |
| **FlipTransition** | `.transition(.flip())` | 3D card flip |
| **ScaleTransition** | `.transition(.motionScale(anchor: .center))` | Scale from anchor point |
| **BlurTransition** | `.transition(.motionBlur())` | Blur in/out |
| **RotateTransition** | `.transition(.motionRotate(degrees: 90))` | Rotation with fade |
| **CurtainTransition** | `.transition(.curtain())` | Split-screen curtain reveal |

### Loading Indicators (5)

| Component | Usage | Description |
|-----------|-------|-------------|
| **CircularSpinner** | `CircularSpinner()` | Rotating arc spinner |
| **BouncingDots** | `BouncingDots()` | Sequentially bouncing dots |
| **AnimatedBars** | `AnimatedBars()` | Audio-visualizer style bars |
| **PulseLoader** | `PulseLoader()` | Expanding concentric rings |
| **SkeletonView** | `.skeleton(isLoading: true)` | Shimmer skeleton placeholder |

### Buttons (4)

| Component | Usage | Description |
|-----------|-------|-------------|
| **AnimatedPressButton** | `.buttonStyle(AnimatedPressButton())` | Tactile press-down effect |
| **MorphingProgressButton** | `MorphingProgressButton(state:)` | Button to progress to checkmark |
| **LiquidButton** | `LiquidButton("Tap")` | Organic blob-shaped button |
| **NeumorphicButton** | `.buttonStyle(NeumorphicButton())` | Soft UI dual-shadow button |

### Cards (4)

| Component | Usage | Description |
|-----------|-------|-------------|
| **FlipCard** | `FlipCard(isFlipped:)` | 3D flip with front/back |
| **ParallaxCard** | `ParallaxCard { ... }` | Drag-based tilt with shadow & glare |
| **ExpandableCard** | `ExpandableCard(isExpanded:)` | Tap to expand with matched geometry |
| **GlassmorphismCard** | `GlassmorphismCard { ... }` | Frosted glass material card |

### Gestures (4)

| Component | Usage | Description |
|-----------|-------|-------------|
| **SwipeActions** | `.motionSwipeActions(trailing:)` | Swipe-to-reveal action buttons |
| **DraggableSnapBack** | `.draggableSnapBack()` | Drag with spring return |
| **PinchZoomView** | `PinchZoomView { ... }` | Pinch-to-zoom container |
| **LongPressRing** | `LongPressRing(onComplete:)` | Circular progress on hold |

### Particles (3)

| Component | Usage | Description |
|-----------|-------|-------------|
| **ConfettiView** | `.confetti(trigger:)` | Celebration confetti burst |
| **SnowfallView** | `.snowfall()` | Continuous falling snowflakes |
| **FireworksView** | `.fireworks(trigger:)` | Firework explosion particles |

## Detailed Usage

### Animations

```swift
// Pulse effect
Image(systemName: "heart.fill")
    .pulseEffect(minScale: 0.9, maxScale: 1.1, duration: 0.8)

// Shake on error
@State private var hasError = false

TextField("Email", text: $email)
    .shakeEffect(trigger: $hasError, shakes: 4, amplitude: 12)

Button("Submit") {
    if email.isEmpty { hasError = true }
}

// Typewriter text
TypewriterText("Welcome to SwiftMotion!", speed: 0.06) {
    print("Done typing")
}

// Wave text
WaveText("Hello World", amplitude: 8, speed: 1.5, font: .title.bold())
```

### Custom Transitions

```swift
@State private var showCard = false

if showCard {
    CardView()
        .transition(.flip(axis: .horizontal))
}

Button("Show") {
    withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
        showCard.toggle()
    }
}
```

### Morphing Progress Button

```swift
@State private var buttonState: MorphingButtonState = .idle

MorphingProgressButton(state: $buttonState, title: "Upload") {
    buttonState = .loading(progress: 0)
    // Simulate progress...
    buttonState = .success
}
```

### Parallax Card

```swift
ParallaxCard(maxRotation: 20) {
    ZStack {
        LinearGradient(colors: [.blue, .purple], startPoint: .topLeading, endPoint: .bottomTrailing)
        Text("Tilt Me").foregroundStyle(.white)
    }
}
.frame(width: 280, height: 180)
```

### Particle Effects

```swift
@State private var celebrate = false

VStack {
    Button("Celebrate!") { celebrate = true }
}
.confetti(trigger: $celebrate)

// Snowfall background
ZStack {
    Color.blue
    SnowfallView(flakeCount: 100, color: .white)
}
```

## Pre-built Animations

```swift
// Use pre-built animation curves
withAnimation(.motionBouncy) { ... }
withAnimation(.motionSmooth) { ... }
withAnimation(.motionSnappy) { ... }
withAnimation(.motionGentle) { ... }
withAnimation(.motionQuick) { ... }
withAnimation(.motionSpring(response: 0.4, damping: 0.6)) { ... }
```

## Requirements

- iOS 16.0+
- Swift 5.9+
- Xcode 15.0+
- No external dependencies

## License

MIT License - see [LICENSE](LICENSE) file.

## Author

**Navjot Singh** ([@Navjot1806](https://github.com/Navjot1806))
