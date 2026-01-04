import XCTest
@testable import HapticKit

final class HapticKitTests: XCTestCase {

    func testSharedInstance() {
        let instance1 = HapticKit.shared
        let instance2 = HapticKit.shared
        XCTAssertTrue(instance1 === instance2, "Should return same instance")
    }

    func testGlobalConvenience() {
        XCTAssertTrue(Haptic === HapticKit.shared, "Global accessor should return shared instance")
    }

    func testEnabledDefault() {
        XCTAssertTrue(HapticKit.shared.isEnabled, "Should be enabled by default")
    }

    func testDefaultIntensity() {
        XCTAssertTrue(HapticKit.shared.globalIntensity.impactStyle == .medium, "Default intensity should be medium")
    }

    func testIntensityStyles() {
        XCTAssertEqual(HapticIntensity.light.impactStyle, .light)
        XCTAssertEqual(HapticIntensity.medium.impactStyle, .medium)
        XCTAssertEqual(HapticIntensity.heavy.impactStyle, .heavy)
        XCTAssertEqual(HapticIntensity.custom(0.5).impactStyle, .medium)
    }

    func testCustomIntensityValue() {
        XCTAssertNil(HapticIntensity.light.customIntensity)
        XCTAssertNil(HapticIntensity.medium.customIntensity)
        XCTAssertEqual(HapticIntensity.custom(0.7).customIntensity, 0.7)
    }

    func testCustomIntensityClamping() {
        XCTAssertEqual(HapticIntensity.custom(1.5).customIntensity, 1.0, "Should clamp to 1.0")
        XCTAssertEqual(HapticIntensity.custom(-0.5).customIntensity, 0.0, "Should clamp to 0.0")
    }

    func testDefaultConfiguration() {
        let config = HapticConfiguration.default
        XCTAssertTrue(config.isEnabled)
        XCTAssertEqual(config.intensity.impactStyle, .medium)
        XCTAssertEqual(config.delay, 0)
    }

    func testDisableHaptics() {
        let haptic = HapticKit.shared
        haptic.isEnabled = false
        // When disabled, haptic methods should return without crashing
        haptic.buttonTap()
        haptic.success()
        haptic.selection()
        haptic.isEnabled = true // Reset for other tests
    }
}
