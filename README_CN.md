# HapticKit

[English](README.md) | [中文](README_CN.md)

轻量级、高性能的 iOS 振动反馈管理器。

## 功能特性

- **性能优化**：Generator 缓存和预热机制
- **防抖保护**：防止过度触发（最小间隔 50ms）
- **便捷方法**：预置常见交互模式
- **iOS 13+ 支持**：支持 `soft`、`rigid` 和自定义强度
- **零依赖**：纯 UIKit 实现

## 系统要求

- iOS 12.0+
- Swift 5.0+

## 安装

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

## 使用方法

### 基本用法

```swift
import HapticKit

// 使用全局便捷访问器
Haptic.buttonTap()      // 轻触 - 按钮点击
Haptic.switchToggle()   // 中等 - 开关切换
Haptic.success()        // 成功通知
Haptic.error()          // 错误通知

// 或直接使用共享实例
HapticKit.shared.impact(.heavy)
HapticKit.shared.selection()
HapticKit.shared.notification(.warning)
```

### Impact 反馈

```swift
// 预定义强度
Haptic.impact(.light)
Haptic.impact(.medium)
Haptic.impact(.heavy)

// iOS 13+ 强度
Haptic.impact(.soft)
Haptic.impact(.rigid)

// 自定义强度 (0.0-1.0)
Haptic.impact(.custom(0.7))

// 带延迟
Haptic.impact(.medium, delay: 0.5)
```

### Selection 反馈

适用于选择器、滑块和选择变更：

```swift
Haptic.selection()
Haptic.slider()
Haptic.picker()
```

### Notification 反馈

```swift
Haptic.notification(.success)
Haptic.notification(.warning)
Haptic.notification(.error)

// 便捷方法
Haptic.success()
Haptic.warning()
Haptic.error()
```

### 常见交互模式

```swift
// UI 交互
Haptic.buttonTap()       // 轻触 - 按钮点击
Haptic.switchToggle()    // 中等 - 开关切换
Haptic.listSelect()      // 轻触 - 列表选择
Haptic.navigate()        // 轻触 - 导航跳转

// 手势
Haptic.longPress()       // 中等 - 长按识别
Haptic.dragBegin()       // 轻触 - 拖拽开始
Haptic.dragEnd()         // 中等 - 拖拽结束
Haptic.refresh()         // 中等 - 下拉刷新

// 操作
Haptic.importantAction() // 重触 - 重要操作
Haptic.delete()          // 重触 + 警告 - 删除操作
Haptic.copyPaste()       // 轻触 - 复制粘贴
```

### 配置

```swift
// 全局开关
HapticKit.shared.isEnabled = false

// 设置全局默认强度
HapticKit.shared.globalIntensity = .light

// 预热 Generator 减少延迟
HapticKit.shared.prepare(for: .medium)
```

## 性能建议

1. **预热 Generator** - 在时间敏感的场景前调用：
   ```swift
   override func viewWillAppear(_ animated: Bool) {
       super.viewWillAppear(animated)
       Haptic.prepare(for: .medium)
   }
   ```

2. **自动防抖** - 50ms 内的重复调用会被忽略

3. **Generator 缓存** - 重复使用无创建开销

## 许可证

MIT License - 详见 [LICENSE](LICENSE)
