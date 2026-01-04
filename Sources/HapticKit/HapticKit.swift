//
//  HapticKit.swift
//  HapticKit
//
//  A lightweight haptic feedback manager for iOS.
//  Provides optimized haptic feedback with debouncing, caching, and convenience methods.
//

import UIKit

// MARK: - HapticKit

/// Haptic feedback manager with performance optimizations.
/// Singleton access via `HapticKit.shared`.
public final class HapticKit {

    // MARK: - Singleton

    /// Shared instance
    public static let shared = HapticKit()

    // MARK: - Properties

    /// Whether haptic feedback is enabled globally
    public var isEnabled: Bool = true

    /// Global feedback intensity setting
    public var globalIntensity: HapticIntensity = .medium

    /// Cached impact generators to avoid recreation
    private var impactGenerators: [UIImpactFeedbackGenerator.FeedbackStyle: UIImpactFeedbackGenerator] = [:]

    /// Selection feedback generator
    private lazy var selectionGenerator = UISelectionFeedbackGenerator()

    /// Notification feedback generator
    private lazy var notificationGenerator = UINotificationFeedbackGenerator()

    /// Last haptic timestamp for debouncing
    private var lastHapticTimestamp: TimeInterval = 0

    /// Minimum interval between haptics (50ms)
    private let minimumHapticInterval: TimeInterval = 0.05

    // MARK: - Initialization

    private init() {
        prepareGenerators()
    }

    deinit {
        impactGenerators.removeAll()
    }

    // MARK: - Core Methods

    /// Trigger impact feedback
    /// - Parameters:
    ///   - intensity: Feedback intensity, defaults to global setting
    ///   - delay: Delay before triggering (seconds)
    public func impact(_ intensity: HapticIntensity? = nil, delay: TimeInterval = 0) {
        guard isEnabled else { return }

        let feedbackIntensity = intensity ?? globalIntensity

        if delay > 0 {
            DispatchQueue.main.asyncAfter(deadline: .now() + delay) { [weak self] in
                self?.performImpact(intensity: feedbackIntensity)
            }
        } else {
            performImpact(intensity: feedbackIntensity)
        }
    }

    /// Trigger selection feedback (for pickers, sliders)
    /// - Parameter delay: Delay before triggering (seconds)
    public func selection(delay: TimeInterval = 0) {
        guard isEnabled else { return }

        if delay > 0 {
            DispatchQueue.main.asyncAfter(deadline: .now() + delay) { [weak self] in
                self?.performSelection()
            }
        } else {
            performSelection()
        }
    }

    /// Trigger notification feedback
    /// - Parameters:
    ///   - type: Notification type (success/warning/error)
    ///   - delay: Delay before triggering (seconds)
    public func notification(_ type: UINotificationFeedbackGenerator.FeedbackType, delay: TimeInterval = 0) {
        guard isEnabled else { return }

        if delay > 0 {
            DispatchQueue.main.asyncAfter(deadline: .now() + delay) { [weak self] in
                self?.performNotification(type: type)
            }
        } else {
            performNotification(type: type)
        }
    }

    /// Prepare generators for upcoming feedback (reduces latency)
    /// - Parameter intensity: Intensity to prepare for
    public func prepare(for intensity: HapticIntensity? = nil) {
        let feedbackIntensity = intensity ?? globalIntensity
        let style = feedbackIntensity.impactStyle

        if impactGenerators[style] == nil {
            impactGenerators[style] = UIImpactFeedbackGenerator(style: style)
        }

        impactGenerators[style]?.prepare()
        selectionGenerator.prepare()
        notificationGenerator.prepare()
    }

    // MARK: - Private Methods

    private func performImpact(intensity: HapticIntensity) {
        let currentTime = CACurrentMediaTime()

        // Debounce check
        guard currentTime - lastHapticTimestamp >= minimumHapticInterval else { return }

        let style = intensity.impactStyle

        if impactGenerators[style] == nil {
            impactGenerators[style] = UIImpactFeedbackGenerator(style: style)
        }

        guard let generator = impactGenerators[style] else { return }

        lastHapticTimestamp = currentTime

        if #available(iOS 13.0, *), let customIntensity = intensity.customIntensity {
            generator.impactOccurred(intensity: customIntensity)
        } else {
            generator.impactOccurred()
        }
    }

    private func performSelection() {
        let currentTime = CACurrentMediaTime()
        guard currentTime - lastHapticTimestamp >= minimumHapticInterval else { return }

        lastHapticTimestamp = currentTime
        selectionGenerator.selectionChanged()
    }

    private func performNotification(type: UINotificationFeedbackGenerator.FeedbackType) {
        let currentTime = CACurrentMediaTime()
        guard currentTime - lastHapticTimestamp >= minimumHapticInterval else { return }

        lastHapticTimestamp = currentTime
        notificationGenerator.notificationOccurred(type)
    }

    private func prepareGenerators() {
        let commonStyles: [UIImpactFeedbackGenerator.FeedbackStyle] = [.light, .medium, .heavy]

        for style in commonStyles {
            impactGenerators[style] = UIImpactFeedbackGenerator(style: style)
        }

        if #available(iOS 13.0, *) {
            impactGenerators[.soft] = UIImpactFeedbackGenerator(style: .soft)
            impactGenerators[.rigid] = UIImpactFeedbackGenerator(style: .rigid)
        }
    }
}

// MARK: - Convenience Methods

extension HapticKit {

    // MARK: - Common Interactions

    /// Button tap feedback (light impact)
    public func buttonTap() {
        impact(.light)
    }

    /// Switch toggle feedback (medium impact)
    public func switchToggle() {
        impact(.medium)
    }

    /// Navigation feedback (light impact)
    public func navigate() {
        impact(.light)
    }

    /// List selection feedback (light impact)
    public func listSelect() {
        impact(.light)
    }

    /// Important action feedback (heavy impact)
    public func importantAction() {
        impact(.heavy)
    }

    /// Slider/picker feedback (selection)
    public func slider() {
        selection()
    }

    /// Picker wheel feedback (selection)
    public func picker() {
        selection()
    }

    // MARK: - Result Feedback

    /// Success feedback
    public func success() {
        notification(.success)
    }

    /// Warning feedback
    public func warning() {
        notification(.warning)
    }

    /// Error feedback
    public func error() {
        notification(.error)
    }

    // MARK: - Gesture Feedback

    /// Pull-to-refresh feedback
    public func refresh() {
        impact(.medium)
    }

    /// Long press feedback
    public func longPress() {
        impact(.medium)
    }

    /// Drag begin feedback
    public func dragBegin() {
        impact(.light)
    }

    /// Drag end feedback
    public func dragEnd() {
        impact(.medium)
    }

    /// Delete action feedback (heavy + warning)
    public func delete() {
        impact(.heavy)
        notification(.warning, delay: 0.1)
    }

    /// Copy/paste feedback
    public func copyPaste() {
        impact(.light)
    }
}

// MARK: - HapticIntensity

/// Haptic feedback intensity levels
public enum HapticIntensity {
    /// Light impact
    case light
    /// Medium impact
    case medium
    /// Heavy impact
    case heavy
    /// Soft impact (iOS 13+)
    case soft
    /// Rigid impact (iOS 13+)
    case rigid
    /// Custom intensity (0.0-1.0, iOS 13+)
    case custom(Double)

    /// Corresponding UIImpactFeedbackGenerator.FeedbackStyle
    public var impactStyle: UIImpactFeedbackGenerator.FeedbackStyle {
        switch self {
        case .light:
            return .light
        case .medium:
            return .medium
        case .heavy:
            return .heavy
        case .soft:
            if #available(iOS 13.0, *) {
                return .soft
            }
            return .light
        case .rigid:
            if #available(iOS 13.0, *) {
                return .rigid
            }
            return .heavy
        case .custom:
            return .medium
        }
    }

    /// Custom intensity value (iOS 13+ only)
    public var customIntensity: CGFloat? {
        if case .custom(let value) = self {
            return CGFloat(max(0.0, min(1.0, value)))
        }
        return nil
    }
}

// MARK: - HapticConfiguration

/// Configuration for haptic feedback behavior
public struct HapticConfiguration {
    /// Whether haptic feedback is enabled
    public var isEnabled: Bool
    /// Default intensity
    public var intensity: HapticIntensity
    /// Delay before feedback (seconds)
    public var delay: TimeInterval

    /// Default configuration
    public static let `default` = HapticConfiguration(
        isEnabled: true,
        intensity: .medium,
        delay: 0
    )

    public init(isEnabled: Bool = true, intensity: HapticIntensity = .medium, delay: TimeInterval = 0) {
        self.isEnabled = isEnabled
        self.intensity = intensity
        self.delay = delay
    }
}

// MARK: - Global Convenience

/// Quick access to shared HapticKit instance
public let Haptic = HapticKit.shared
