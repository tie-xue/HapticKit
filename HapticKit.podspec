Pod::Spec.new do |s|
  s.name             = 'HapticKit'
  s.version          = '1.0.0'
  s.summary          = 'A lightweight haptic feedback manager for iOS'
  s.description      = <<-DESC
    HapticKit provides a simple, optimized interface for haptic feedback on iOS.
    Features include:
    - Generator caching for better performance
    - Debouncing to prevent excessive haptics
    - Convenience methods for common interactions
    - Support for iOS 13+ custom intensities
  DESC

  s.homepage         = 'https://github.com/tie-xue/HapticKit'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'tie-xue' => 'hotbloodre@gmail.com' }
  s.source           = { :git => 'https://github.com/tie-xue/HapticKit.git', :tag => s.version.to_s }

  s.ios.deployment_target = '12.0'
  s.swift_version    = '5.0'
  s.source_files     = 'Sources/HapticKit/**/*'
  s.frameworks       = 'UIKit'
end
