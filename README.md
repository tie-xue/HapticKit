# HapticKit

[English](README.md) | [中文](README_CN.md)

A lightweight, optimized haptic feedback manager for iOS.

## Features

- **Performance Optimized**: Generator caching and pre-warming
- **Debouncing**: Prevents excessive haptic triggers (50ms minimum interval)
- **Convenience Methods**: Pre-built patterns for common interactions
- **iOS 13+ Support**: Custom intensity levels with `soft`, `rigid`, and custom values
- **Zero Dependencies**: Pure UIKit implementation

## Requirements

- iOS 12.0+
- Swift 5.0+

## Installation

### Swift Package Manager

```swift
dependencies: [
    .package(url: "https://github.com/tie-xue/HapticKit.git", from: "1.0.0")
]
```

### CocoaPods

```ruby
pod 'HapticKit', '~> 1.0'
```

## Usage

### Basic Usage

```swift
import HapticKit

// Using the global convenience accessor
Haptic.buttonTap()      // Light impact for button taps
Haptic.switchToggle()   // Medium impact for toggles
Haptic.success()        // Success notification
Haptic.error()          // Error notification

// Or use the shared instance directly
HapticKit.shared.impact(.heavy)
HapticKit.shared.selection()
HapticKit.shared.notification(.warning)
```

### Impact Feedback

```swift
// Predefined intensities
Haptic.impact(.light)
Haptic.impact(.medium)
Haptic.impact(.heavy)

// iOS 13+ intensities
Haptic.impact(.soft)
Haptic.impact(.rigid)

// Custom intensity (0.0-1.0)
Haptic.impact(.custom(0.7))

// With delay
Haptic.impact(.medium, delay: 0.5)
```

### Selection Feedback

Perfect for pickers, sliders, and selection changes:

```swift
Haptic.selection()
Haptic.slider()
Haptic.picker()
```

### Notification Feedback

```swift
Haptic.notification(.success)
Haptic.notification(.warning)
Haptic.notification(.error)

// Convenience methods
Haptic.success()
Haptic.warning()
Haptic.error()
```

### Common Interaction Patterns

```swift
// UI Interactions
Haptic.buttonTap()       // Light - button presses
Haptic.switchToggle()    // Medium - toggle switches
Haptic.listSelect()      // Light - table/collection selection
Haptic.navigate()        // Light - navigation transitions

// Gestures
Haptic.longPress()       // Medium - long press recognized
Haptic.dragBegin()       // Light - drag gesture started
Haptic.dragEnd()         // Medium - drag gesture ended
Haptic.refresh()         // Medium - pull-to-refresh triggered

// Actions
Haptic.importantAction() // Heavy - significant actions
Haptic.delete()          // Heavy + Warning - destructive actions
Haptic.copyPaste()       // Light - clipboard operations
```

### Configuration

```swift
// Enable/disable globally
HapticKit.shared.isEnabled = false

// Set global default intensity
HapticKit.shared.globalIntensity = .light

// Pre-warm generators for reduced latency
HapticKit.shared.prepare(for: .medium)
```

## Performance Tips

1. **Pre-warm generators** before time-critical haptics:
   ```swift
   override func viewWillAppear(_ animated: Bool) {
       super.viewWillAppear(animated)
       Haptic.prepare(for: .medium)
   }
   ```

2. **Debouncing is automatic** - rapid calls within 50ms are ignored

3. **Generators are cached** - no recreation overhead on repeated use

## License

MIT License - see [LICENSE](LICENSE) for details.
