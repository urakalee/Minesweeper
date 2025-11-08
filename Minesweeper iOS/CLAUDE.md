[根目录](../CLAUDE.md) > **Minesweeper iOS**

# Minesweeper iOS - iOS 应用模块

## 变更记录 (Changelog)

### 2025-11-08 09:48:02 - 初始化文档
- 创建 iOS 模块文档
- 分析应用委托和视图控制器
- 识别 iOS 特定配置

## 模块职责

iOS 应用模块负责：
- 📱 iOS 平台应用生命周期管理
- 🎮 游戏视图控制器和 SpriteKit 集成
- 📱 iOS 特定 UI 配置和适配
- 🔄 应用状态管理（前台/后台切换）

## 入口与启动

**应用入口:** `AppDelegate.swift`
- 主类: `AppDelegate` (标记为 `@main`)
- 继承: `UIResponder, UIApplicationDelegate`
- 生命周期: 标准 iOS 应用委托生命周期

**视图入口:** `GameViewController.swift`
- 主类: `GameViewController`
- 继承: `UIViewController`
- 职责: SpriteKit 场景展示和配置

## 对外接口

### AppDelegate 主要方法
```swift
class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?

    // 应用启动完成
    func application(_ application: UIApplication,
                    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool

    // 应用状态切换
    func applicationWillResignActive(_ application: UIApplication)
    func applicationDidEnterBackground(_ application: UIApplication)
    func applicationWillEnterForeground(_ application: UIApplication)
    func applicationDidBecomeActive(_ application: UIApplication)
    func applicationWillTerminate(_ application: UIApplication)
}
```

### GameViewController 主要方法
```swift
class GameViewController: UIViewController {
    // 视图加载完成
    override func viewDidLoad()

    // 界面方向支持
    override var supportedInterfaceOrientations: UIInterfaceOrientationMask

    // 隐藏状态栏
    override var prefersStatusBarHidden: Bool
}
```

## 关键依赖与配置

### 框架依赖
- `UIKit`: iOS 用户界面框架
- `SpriteKit`: 游戏场景渲染
- `GameplayKit`: 游戏开发工具（已引入但未使用）

### iOS 特定配置
```swift
// 界面方向策略
if UIDevice.current.userInterfaceIdiom == .phone {
    return .allButUpsideDown  // iPhone: 除了倒置以外的所有方向
} else {
    return .all              // iPad: 所有方向
}

// SpriteKit 视图配置
skView.ignoresSiblingOrder = true  // 忽略兄弟节点顺序优化性能
skView.showsFPS = true             // 显示帧率
skView.showsNodeCount = true       // 显示节点数量
```

### 构建配置 (来自 project.pbxproj)
- **Bundle ID**: `me.urakalee.Minesweeper`
- **版本**: 1.0 (MARKETING_VERSION)
- **构建版本**: 1 (CURRENT_PROJECT_VERSION)
- **最低系统**: iOS 26.1 (IPHONEOS_DEPLOYMENT_TARGET)
- **设备支持**: iPhone 和 iPad (TARGETED_DEVICE_FAMILY = "1,2")

## 数据模型

### UI 组件
- **SKView**: SpriteKit 渲染视图，承载游戏场景
- **GameScene**: 从共享模块加载的游戏场景实例

### 应用状态
- **window**: 主应用窗口（可选类型）
- **场景管理**: 通过 `GameScene.newGameScene()` 创建游戏场景

## 测试与质量

**当前测试状态:** ❌ 无单元测试或 UI 测试

**建议测试策略:**
```swift
// 应用启动测试
func testApplicationLaunch()

// 视图控制器测试
func testGameViewControllerSetup()

// 界面方向测试
func testOrientationSupport()

// SpriteKit 集成测试
func testSpriteKitIntegration()
```

**测试框架建议:**
- `XCTest`: 单元测试框架
- `XCUITest`: UI 自动化测试

## 常见问题 (FAQ)

**Q: 为什么 GameViewController 中要显示 FPS 和节点数？**
A: 这是开发调试配置，帮助监控游戏性能。生产版本应该关闭这些显示。

**Q: AppDelegate 中的生命周期方法有什么用？**
A: 这些方法用于处理应用在前台/后台切换时的状态管理，比如暂停游戏、保存数据等。

**Q: 为什么要隐藏状态栏？**
A: 游戏通常需要全屏显示以获得更好的沉浸体验，隐藏状态栏可以最大化游戏显示区域。

## 相关文件清单

### 核心代码文件
- `AppDelegate.swift` - iOS 应用委托 (44 行)
- `GameViewController.swift` - 游戏视图控制器 (39 行)

### UI 资源文件
- `Base.lproj/Main.storyboard` - 主界面故事板
- `Base.lproj/LaunchScreen.storyboard` - 启动画面故事板

### 开发改进建议
1. **生产优化**: 在 Release 配置中禁用 FPS 和节点数显示
2. **状态管理**: 在应用生命周期方法中添加游戏状态保存/恢复逻辑
3. **错误处理**: 改进场景加载失败的错误处理（当前直接 abort()）
4. **性能监控**: 添加内存使用监控和性能分析代码
5. **用户体验**: 考虑添加加载指示器和过渡动画
6. **设置支持**: 添加游戏设置页面（难度选择、音效开关等）