[根目录](../CLAUDE.md) > **Minesweeper macOS**

# Minesweeper macOS - macOS 应用模块

## 变更记录 (Changelog)

### 2025-11-08 09:48:02 - 初始化文档
- 创建 macOS 模块文档
- 分析 Cocoa 应用委托和视图控制器
- 识别 macOS 特定配置

## 模块职责

macOS 应用模块负责：
- 💻 macOS 平台应用生命周期管理
- 🎮 游戏视图控制器和 SpriteKit 集成
- 🖱️ macOS 特定输入处理（鼠标、键盘）
- 🪟 窗口管理和 macOS 界面规范

## 入口与启动

**应用入口:** `AppDelegate.swift`
- 主类: `AppDelegate` (标记为 `@main`)
- 继承: `NSObject, NSApplicationDelegate`
- 生命周期: 标准 macOS 应用委托生命周期

**视图入口:** `GameViewController.swift`
- 主类: `GameViewController`
- 继承: `NSViewController`
- 职责: SpriteKit 场景展示和配置

## 对外接口

### AppDelegate 主要方法
```swift
class AppDelegate: NSObject, NSApplicationDelegate {
    // 应用启动完成
    func applicationDidFinishLaunching(_ aNotification: Notification)

    // 应用即将终止
    func applicationWillTerminate(_ aNotification: Notification)

    // 窗口关闭行为
    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool
}
```

### GameViewController 主要方法
```swift
class GameViewController: NSViewController {
    // 视图加载完成
    override func viewDidLoad()
}
```

## 关键依赖与配置

### 框架依赖
- `Cocoa`: macOS 用户界面框架
- `SpriteKit`: 游戏场景渲染
- `GameplayKit`: 游戏开发工具（已引入但未使用）

### macOS 特定配置
```swift
// SpriteKit 视图配置
skView.ignoresSiblingOrder = true  // 忽略兄弟节点顺序优化性能
skView.showsFPS = true             // 显示帧率
skView.showsNodeCount = true       // 显示节点数量

// 窗口管理
applicationShouldTerminateAfterLastWindowClosed() -> Bool {
    return true  // 最后一个窗口关闭时退出应用
}
```

### 构建配置 (来自 project.pbxproj)
- **Bundle ID**: `me.urakalee.Minesweeper`
- **版本**: 1.0 (MARKETING_VERSION)
- **构建版本**: 1 (CURRENT_PROJECT_VERSION)
- **最低系统**: macOS 15.6 (MACOSX_DEPLOYMENT_TARGET)
- **沙盒**: 启用应用沙盒 (ENABLE_APP_SANDBOX = YES)
- **文件访问**: 只读用户选择文件 (ENABLE_USER_SELECTED_FILES = readonly)

### 安全配置
- **应用组**: 已注册 (REGISTER_APP_GROUPS = YES)
- **HiDPI 支持**: 启用 (COMBINE_HIDPI_IMAGES = YES)
- **主类**: NSApplication (NSPrincipalClass)

## 数据模型

### UI 组件
- **SKView**: SpriteKit 渲染视图，承载游戏场景
- **GameScene**: 从共享模块加载的游戏场景实例

### 应用状态
- **NSApplication**: macOS 应用实例
- **场景管理**: 通过 `GameScene.newGameScene()` 创建游戏场景

## 测试与质量

**当前测试状态:** ❌ 无单元测试或 UI 测试

**建议测试策略:**
```swift
// 应用启动测试
func testApplicationLaunch()

// 视图控制器测试
func testGameViewControllerSetup()

// 窗口管理测试
func testWindowManagement()

// SpriteKit 集成测试
func testSpriteKitIntegration()

// 鼠标交互测试
func testMouseInteraction()
```

**测试框架建议:**
- `XCTest`: 单元测试框架
- `XCUITest`: UI 自动化测试

## 常见问题 (FAQ)

**Q: 为什么 macOS 版本没有界面方向支持代码？**
A: macOS 应用运行在桌面环境中，不需要考虑设备旋转，所以没有界面方向管理代码。

**Q: 应用沙盒对游戏有什么影响？**
A: 沙盒限制了应用的文件系统访问权限，提高了安全性。对于扫雷游戏，主要影响可能是数据存储位置。

**Q: 为什么要设置 applicationShouldTerminateAfterLastWindowClosed？**
A: 这是 macOS 应用的常见模式，当用户关闭最后一个窗口时，游戏应用通常应该退出（不像某些工具应用可能继续在后台运行）。

## 相关文件清单

### 核心代码文件
- `AppDelegate.swift` - macOS 应用委托 (29 行)
- `GameViewController.swift` - 游戏视图控制器 (30 行)

### UI 资源文件
- `Base.lproj/Main.storyboard` - 主界面故事板

### 平台差异对比

| 特性 | iOS 版本 | macOS 版本 |
|------|----------|------------|
| 基础框架 | UIKit | Cocoa |
| 视图控制器 | UIViewController | NSViewController |
| 应用委托 | UIApplicationDelegate | NSApplicationDelegate |
| 输入方式 | 触摸 (UITouch) | 鼠标 (NSEvent) |
| 界面方向 | 支持旋转 | 固定桌面 |
| 状态栏 | 可隐藏 | 不适用 |
| 沙盒 | 默认启用 | 显式配置 |

### 开发改进建议
1. **生产优化**: 在 Release 配置中禁用 FPS 和节点数显示
2. **菜单支持**: 添加 macOS 标准菜单栏（游戏、编辑、窗口、帮助等）
3. **键盘快捷键**: 实现常用快捷键（新游戏、重启、退出等）
4. **窗口管理**: 添加窗口大小调整和全屏模式支持
5. **偏好设置**: 创建 macOS 标准的偏好设置窗口
6. **Dock 集成**: 添加 Dock 图标右键菜单和徽章支持
7. **通知支持**: 集成 macOS 通知中心（游戏完成通知等）